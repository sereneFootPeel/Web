-- 流派按概念重排：哲学 → 概念（存在、快乐等）→ 本体论之类的具体流派。
-- 只调整 parent_id，不改流派 id，哲学家与内容的关联保持不变。

START TRANSACTION;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('哲学', 'Philosophy',
 '哲学在这里按所讨论的概念编排。下一层是存在、快乐、知识等概念，每个概念下面再收录本体论、认识论这类具体流派。',
 'Philosophy is organized here by the concepts under discussion. The next level lists concepts such as being, pleasure, and knowledge; each concept then contains particular schools such as ontology and epistemology.',
 NULL, 1, 0, NOW(6), NOW(6));

SET @philosophy := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES
('存在', 'Being',
 '围绕“什么存在、存在是什么”的概念。其下收录本体论、形而上学，以及本质与实存方面的流派。',
 'The concept of what exists and what it is to exist. It gathers ontology, metaphysics, and schools concerned with essence and existence.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('快乐', 'Pleasure',
 '围绕快乐与幸福的概念。其下收录幸福理论，以及伊壁鸠鲁主义等以快乐为中心的流派。',
 'The concept of pleasure and happiness. It gathers theories of well-being and pleasure-centered schools such as Epicureanism.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('知识', 'Knowledge',
 '围绕知识的本质、来源与证成的概念。其下收录认识论。',
 'The concept of what knowledge is, where it comes from, and how it is justified. Epistemology sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('真理', 'Truth',
 '围绕真假与真理标准的概念。其下收录各种真理理论。',
 'The concept of truth and the standards for calling something true. Theories of truth sit under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('道德', 'Morality',
 '围绕对错、义务与德性的概念。其下收录规范伦理学、元伦理学、美德伦理和古代伦理传统。',
 'The concept of right and wrong, duty, and virtue. It gathers normative ethics, metaethics, virtue ethics, and ancient ethical traditions.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('价值', 'Value',
 '围绕什么东西有价值、价值如何区分的概念。其下收录价值论。',
 'The concept of what is valuable and how kinds of value differ. Axiology sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('美', 'Beauty',
 '围绕美与审美判断的概念。其下收录审美价值。',
 'The concept of beauty and aesthetic judgment. Aesthetic value sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('自由', 'Freedom',
 '围绕意志是否自由、自由与因果决定能否并存的概念。其下收录相容主义与不相容主义。',
 'The concept of whether the will is free, and whether freedom can coexist with causal determination. Compatibilism and incompatibilism sit under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('因果', 'Causation',
 '围绕原因与结果如何关联的概念。其下收录因果形而上学。',
 'The concept of how causes are related to effects. The metaphysics of causation sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('逻辑', 'Logic',
 '围绕推理形式与逻辑系统的概念。其下收录逻辑哲学与哲学逻辑。',
 'The concept of the form of reasoning and of logical systems. Philosophy of logic and philosophical logic sit under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('语言', 'Language',
 '围绕意义、指称与语言如何表达世界的概念。其下收录语言哲学。',
 'The concept of meaning, reference, and how language relates to the world. Philosophy of language sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6)),
('历史', 'History',
 '围绕历史是否有形态、规律与可知性的概念。其下收录历史哲学。',
 'The concept of whether history has a form, laws, and knowability. Philosophy of history sits under it.',
 @philosophy, 1, 0, NOW(6), NOW(6));
-- 诠释学、社会理论、意识形态、经济学流派保持为顶层，不套概念，也不挂到哲学下面。

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT id, 'en', name_en, description_en, NOW(6), NOW(6)
FROM schools
WHERE name IN ('哲学','存在','快乐','知识','真理','道德','价值','美','自由','因果','逻辑','语言','历史');

-- 存在
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '存在') t), updated_at = NOW(6)
WHERE id IN (23, 18, 98);

-- 快乐：幸福理论、伊壁鸠鲁主义
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '快乐') t), updated_at = NOW(6)
WHERE id IN (176, 42);

-- 知识：认识论（真理理论另挂到真理）
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '知识') t), updated_at = NOW(6)
WHERE id = 5;

-- 真理
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '真理') t), updated_at = NOW(6)
WHERE id = 72;

-- 道德：伦理学（价值论另挂到价值）
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '道德') t), updated_at = NOW(6)
WHERE id = 37;

-- 价值
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '价值') t), updated_at = NOW(6)
WHERE id = 177;

-- 美
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '美') t), updated_at = NOW(6)
WHERE id = 191;

-- 自由：从形而上学拆出
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '自由') t), updated_at = NOW(6)
WHERE id IN (17, 39);

-- 因果
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '因果') t), updated_at = NOW(6)
WHERE id = 90;

-- 逻辑
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '逻辑') t), updated_at = NOW(6)
WHERE id IN (124, 125);

-- 语言、历史仍按概念归类。诠释学、社会理论、意识形态、经济学流派保持顶层。
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '语言') t), updated_at = NOW(6) WHERE id = 77;
UPDATE schools SET parent_id = (SELECT id FROM (SELECT id FROM schools WHERE name = '历史') t), updated_at = NOW(6) WHERE id = 99;

COMMIT;
