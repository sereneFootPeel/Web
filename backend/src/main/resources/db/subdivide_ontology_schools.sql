-- 在概念/本体论下继续拆子流派，并把内容卡片挂到对应立场。
-- 本次：自由（自由意志三大立场）、因果（主要因果理论）。
-- Run: mysql --default-character-set=utf8mb4 -u root -p philosophy_db < subdivide_ontology_schools.sql

SET NAMES utf8mb4;
START TRANSACTION;

SET @philosophy := (SELECT id FROM schools WHERE name = '哲学' AND parent_id IS NULL);

SET @freedom := (
  SELECT id FROM schools
  WHERE name = '自由' AND parent_id = @philosophy
);
SET @freedom_onto := (
  SELECT id FROM schools
  WHERE name = '本体论' AND parent_id = @freedom
);

SET @causation := (
  SELECT id FROM schools
  WHERE name = '因果' AND parent_id = @philosophy
);
SET @causation_onto := (
  SELECT id FROM schools
  WHERE name = '本体论' AND parent_id = @causation
);

-- =====================================================================
-- A. 自由 / 本体论 → 相容论 · 自由意志论 · 强硬决定论
-- =====================================================================

UPDATE schools
SET description = '围绕意志是否自由、自由与因果决定能否并存的概念。本体论下按自由意志立场继续细分：相容论、自由意志论与强硬决定论。',
    description_en = 'The concept of whether the will is free, and whether freedom can coexist with causal determination. Under ontology it is further divided by free-will positions: compatibilism, libertarianism, and hard determinism.',
    updated_at = NOW(6)
WHERE id = @freedom;

UPDATE schools
SET description = '自由是什么？自由意志作为实在有哪些基本立场？其下按对“自由是否存在、是否与决定论相容”的不同回答继续分类。',
    description_en = 'What is freedom? What basic ontological positions are there on free will? Further schools answer whether freedom exists and whether it is compatible with determinism.',
    updated_at = NOW(6)
WHERE id = @freedom_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('相容论', 'Compatibilism',
 '认为自由意志与决定论可以同时成立。自由通常被理解为“按自己的意志行动而不受外在强制”，而不要求行为在形而上学上没有充分原因。',
 'Holds that free will is compatible with determinism. Freedom is usually read as acting according to one’s will without external constraint, not as requiring uncaused action.',
 @freedom_onto, 1, 0, NOW(6), NOW(6));
SET @compat := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('自由意志论', 'Libertarianism',
 '一种不相容论立场：真正的自由意志存在，因而决定论为假。行动者须能做出不同选择，或作为动因直接引发行为；常见形态包括事件因果自由意志论与动因因果论。',
 'An incompatibilist view: genuine free will exists, so determinism is false. Agents must be able to do otherwise, or cause actions as agents; forms include event-causal and agent-causal libertarianism.',
 @freedom_onto, 1, 0, NOW(6), NOW(6));
SET @libert := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('强硬决定论', 'Hard Determinism',
 '一种不相容论立场：决定论为真，因而自由意志不存在。所谓自由选择只是对必然因果链条的误解或对必然性的认识。',
 'An incompatibilist view: determinism is true, so free will does not exist. Apparent free choice is a misunderstanding of the causal chain, or at best insight into necessity.',
 @freedom_onto, 1, 0, NOW(6), NOW(6));
SET @hard_det := LAST_INSERT_ID();

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT id, 'en', name_en, description_en, NOW(6), NOW(6)
FROM schools WHERE id IN (@compat, @libert, @hard_det);

-- 卡片分配（自由）
UPDATE contents SET school_id = @compat,  updated_at = NOW(6) WHERE id = 329;           -- Hume
UPDATE contents SET school_id = @libert,  updated_at = NOW(6) WHERE id IN (17, 70, 71, 74); -- Kane, van Inwagen, Bergson, O'Connor
UPDATE contents SET school_id = @hard_det, updated_at = NOW(6) WHERE id = 16;            -- Spinoza

-- =====================================================================
-- B. 因果 / 本体论 → 主要因果理论
-- =====================================================================

UPDATE schools
SET description = '因果是什么？因果有哪些基本类型？其下按对因果关系之本质的不同理论继续分类。',
    description_en = 'What is causation? What basic kinds of it are there? Further schools classify theories of what causation essentially is.',
    updated_at = NOW(6)
WHERE id = @causation_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('规律性理论', 'Regularity Theory',
 '用事件类型之间的恒常相继、无条件规律或 INUS 条件来刻画因果关系，而不诉诸隐藏的必然力量。',
 'Analyses causation in terms of constant succession, unconditional regularities, or INUS conditions among event-types, without hidden necessary powers.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @reg := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('反事实理论', 'Counterfactual Theory',
 '用反事实依赖来定义因果：若原因不发生，则结果也不会发生；常借助可能世界语义来比较“最近”情形。',
 'Defines causation by counterfactual dependence: had the cause not occurred, the effect would not have; often uses possible-worlds talk of nearby cases.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @cf := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('过程理论', 'Process Theory',
 '把因果理解为物理过程中的传递或持续：守恒量的转移、因果过程与伪过程的区分等。',
 'Treats causation as transmission or persistence in physical processes: transfer of conserved quantities, causal versus pseudo-processes, and the like.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @proc := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('干预主义', 'Interventionism',
 '用理想干预下变量之间的不变关系刻画因果：对原因作干预应能改变结果，且不经由结果本身起作用的路径。',
 'Characterises causation by invariant relations under ideal interventions: intervening on the cause should change the effect other than through paths that go via the effect itself.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @interv := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('对比因果论', 'Contrastive Causation',
 '主张完整的因果陈述至少是对比性的：是 c 而非 c* 导致了 e 而非 e*，对比项划定相关的因果空间。',
 'Holds that a full causal claim is at least contrastive: c rather than c* caused e rather than e*; the contrasts fix the relevant causal space.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @contr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('因果多元论', 'Causal Pluralism',
 '否认存在单一可涵盖一切的因果本质，主张生产与依赖等多种因果概念并存，或因果理解本身是“马赛克”式的。',
 'Denies a single essence of causation covering all cases; holds that notions such as production and dependence coexist, or that causal understanding is mosaic-like.',
 @causation_onto, 1, 0, NOW(6), NOW(6));
SET @plural := LAST_INSERT_ID();

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT id, 'en', name_en, description_en, NOW(6), NOW(6)
FROM schools WHERE id IN (@reg, @cf, @proc, @interv, @contr, @plural);

-- 卡片分配（因果）
UPDATE contents SET school_id = @reg,    updated_at = NOW(6) WHERE id IN (214, 216); -- Mill, Mackie
UPDATE contents SET school_id = @cf,     updated_at = NOW(6) WHERE id IN (217, 219); -- Lewis, Paul
UPDATE contents SET school_id = @proc,   updated_at = NOW(6) WHERE id IN (221, 222); -- Salmon, Dowe
UPDATE contents SET school_id = @interv, updated_at = NOW(6) WHERE id = 223;         -- Woodward
UPDATE contents SET school_id = @contr,  updated_at = NOW(6) WHERE id = 218;         -- Schaffer
UPDATE contents SET school_id = @plural, updated_at = NOW(6) WHERE id IN (220, 256); -- Hall, Illari

-- =====================================================================
-- C. 哲学家—流派关联：按卡片补齐，并清掉已无直接卡片的旧挂靠
-- =====================================================================

INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id
FROM contents c
WHERE c.philosopher_id IS NOT NULL
  AND c.school_id IN (@compat, @libert, @hard_det, @reg, @cf, @proc, @interv, @contr, @plural)
  AND NOT EXISTS (
    SELECT 1 FROM philosopher_school x
    WHERE x.philosopher_id = c.philosopher_id AND x.school_id = c.school_id
  );

-- 若某哲学家在旧的「自由/本体论」「自由/形而上学」「因果/本体论」上已无任何直接内容，则去掉空关联
DELETE ps FROM philosopher_school ps
WHERE ps.school_id IN (@freedom_onto, @causation_onto,
  (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @freedom))
AND NOT EXISTS (
  SELECT 1 FROM contents c
  WHERE c.philosopher_id = ps.philosopher_id AND c.school_id = ps.school_id
);

COMMIT;
