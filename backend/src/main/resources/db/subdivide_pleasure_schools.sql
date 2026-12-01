-- 快乐概念下继续按立场拆分：把明确讨论快乐之价值与种类的卡片（边沁、密尔）
-- 从道德/功利主义迁入快乐/价值论，并保留布兰特在功利主义下。
-- Run: mysql --default-character-set=utf8mb4 -u root -p philosophy_db < subdivide_pleasure_schools.sql

SET NAMES utf8mb4;
START TRANSACTION;

SET @philosophy := (SELECT id FROM schools WHERE name = '哲学' AND parent_id IS NULL);
SET @pleasure := (SELECT id FROM schools WHERE name = '快乐' AND parent_id = @philosophy);
SET @pleasure_axio := (SELECT id FROM schools WHERE name = '价值论' AND parent_id = @pleasure);
SET @pleasure_onto := (SELECT id FROM schools WHERE name = '本体论' AND parent_id = @pleasure);
SET @pleasure_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @pleasure);
SET @pleasure_epi  := (SELECT id FROM schools WHERE name = '认识论' AND parent_id = @pleasure);

SET @morality := (SELECT id FROM schools WHERE name = '道德' AND parent_id = @philosophy);
SET @moral_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @morality);
SET @util := (SELECT id FROM schools WHERE name = '功利主义' AND parent_id = @moral_meta);

-- 更新维度说明
UPDATE schools SET
  description = '快乐本身是否具有价值？它是否具有内在价值？其下按伊壁鸠鲁主义、定量享乐主义、质量享乐主义等对快乐之价值的不同回答继续分类。',
  description_en = 'Does pleasure itself have value? Does it have intrinsic value? Further schools include Epicureanism, quantitative hedonism and qualitative hedonism.',
  updated_at = NOW(6)
WHERE id = @pleasure_axio;

UPDATE schools SET
  description = '快乐是什么？快乐有哪些基本类型？其下按完善论快乐观等对快乐之存在方式的不同回答继续分类。',
  description_en = 'What is pleasure? What basic kinds of it are there? Further schools include the perfectionist view of pleasure and related accounts of its mode of being.',
  updated_at = NOW(6)
WHERE id = @pleasure_onto;

UPDATE schools SET
  description = '围绕快乐与幸福的概念。价值论下按快乐是否为善、如何衡量继续细分；形而上学下有消极快乐论与权力快乐论；本体论与认识论分别处理快乐的存在方式与可知性。',
  description_en = 'The concept of pleasure and happiness. Axiology subdivides by whether and how pleasure is good; metaphysics includes the negative and power theories of pleasure; ontology and epistemology treat its mode of being and knowability.',
  updated_at = NOW(6)
WHERE id = @pleasure;

-- 定量享乐主义（边沁）：快乐可按强度、时长等维度通约计算
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES (
  '定量享乐主义',
  'Quantitative Hedonism',
  '幸福等于快乐减去痛苦；诸快乐在强度、持续时间、确定性等维度上可以通约计算，道德或价值判断取决于净快乐量。',
  'Happiness is pleasure minus pain; pleasures are commensurable along dimensions such as intensity, duration and certainty, and value turns on the net quantity of pleasure.',
  @pleasure_axio, 1, 0, NOW(6), NOW(6)
);
SET @quant := LAST_INSERT_ID();

-- 质量享乐主义（密尔）：高级快乐与低级快乐不可仅按数量通约
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES (
  '质量享乐主义',
  'Qualitative Hedonism',
  '幸福仍以快乐与免除痛苦来界定，但快乐有质量之别：智性、道德、审美等高级快乐优于单纯感官快乐，不能只按数量加总。',
  'Happiness is still defined by pleasure and freedom from pain, but pleasures differ in quality: higher pleasures of intellect, morality and aesthetics outrank merely sensual ones and cannot be summed by quantity alone.',
  @pleasure_axio, 1, 0, NOW(6), NOW(6)
);
SET @qual := LAST_INSERT_ID();

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
VALUES
(@quant, 'en', 'Quantitative Hedonism',
 'Happiness is pleasure minus pain; pleasures are commensurable along dimensions such as intensity, duration and certainty, and value turns on the net quantity of pleasure.',
 NOW(6), NOW(6)),
(@qual, 'en', 'Qualitative Hedonism',
 'Happiness is still defined by pleasure and freedom from pain, but pleasures differ in quality: higher pleasures of intellect, morality and aesthetics outrank merely sensual ones and cannot be summed by quantity alone.',
 NOW(6), NOW(6));

UPDATE schools_translation st
JOIN schools s ON s.id = st.school_id
SET st.description_en = s.description_en, st.updated_at = NOW(6)
WHERE s.id IN (@pleasure, @pleasure_axio, @pleasure_onto);

-- 迁入快乐/价值论
UPDATE contents SET school_id = @quant, updated_at = NOW(6) WHERE id = 22;  -- Bentham
UPDATE contents SET school_id = @qual,  updated_at = NOW(6) WHERE id = 97;  -- Mill

-- 功利主义仅留规则功利等道德理论卡片；更新说明
UPDATE schools SET
  description = '行为或规则的对错取决于其促进总体效用的程度。古典享乐主义对快乐之量与质的讨论见「快乐」概念下的定量/质量享乐主义；此处侧重规则功利等规范结构。',
  description_en = 'The rightness of acts or rules depends on the extent to which they promote overall utility. Classical hedonist accounts of the quantity and quality of pleasure sit under Pleasure; here the focus is normative structure such as rule utilitarianism.',
  updated_at = NOW(6)
WHERE id = @util;

UPDATE schools_translation
SET description_en = 'The rightness of acts or rules depends on the extent to which they promote overall utility. Classical hedonist accounts of the quantity and quality of pleasure sit under Pleasure; here the focus is normative structure such as rule utilitarianism.',
    updated_at = NOW(6)
WHERE school_id = @util AND language_code = 'en';

-- 哲学家关联
INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id
FROM contents c
WHERE c.school_id IN (@quant, @qual) AND c.philosopher_id IS NOT NULL
AND NOT EXISTS (
  SELECT 1 FROM philosopher_school x
  WHERE x.philosopher_id = c.philosopher_id AND x.school_id = c.school_id
);

DELETE ps FROM philosopher_school ps
WHERE ps.school_id = @util
AND NOT EXISTS (
  SELECT 1 FROM contents c
  WHERE c.philosopher_id = ps.philosopher_id AND c.school_id = ps.school_id
);

COMMIT;
