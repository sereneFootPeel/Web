-- 尼采尚无「快乐」概念下的内容卡：在快乐/形而上学下新增「权力快乐论」（与叔本华「消极快乐论」并列）并写入卡片。
-- Run: mysql --default-character-set=utf8mb4 -u root -p philosophy_db < add_nietzsche_pleasure_card.sql

SET NAMES utf8mb4;
START TRANSACTION;

SET @philosophy := (SELECT id FROM schools WHERE name = '哲学' AND parent_id IS NULL);
SET @pleasure := (SELECT id FROM schools WHERE name = '快乐' AND parent_id = @philosophy);
SET @pleasure_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @pleasure);
SET @nietzsche := (
  SELECT id FROM philosophers
  WHERE name_en LIKE '%Nietzsche%' OR name LIKE '%尼采%'
  LIMIT 1
);

UPDATE schools
SET description = '为什么会有快乐而不是没有？快乐的根本基础是什么？其下按对快乐之形而上学根据的不同回答继续分类，如消极快乐论与权力快乐论。',
    description_en = 'Why is there pleasure rather than not? What is its fundamental ground? Further schools classify different answers to the metaphysical basis of pleasure, such as the negative theory and the power theory.',
    updated_at = NOW(6)
WHERE id = @pleasure_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES (
  '权力快乐论',
  'Power Theory of Pleasure',
  '与消极快乐论相对：快乐不是痛苦的暂时止息，而是权力感增强、阻力被克服时附随而来的积极征象。快乐由权力意志的升降来规定。',
  'Opposed to the negative theory of pleasure: pleasure is not the temporary cessation of pain, but a positive concomitant of the feeling that power has increased and a resistance has been overcome. Pleasure is fixed by the rise and fall of the will to power.',
  @pleasure_meta, 1, 0, NOW(6), NOW(6)
);
SET @school := LAST_INSERT_ID();

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
VALUES (@school, 'en', 'Power Theory of Pleasure',
  'Opposed to the negative theory of pleasure: pleasure is not the temporary cessation of pain, but a positive concomitant of the feeling that power has increased and a resistance has been overcome. Pleasure is fixed by the rise and fall of the will to power.',
  NOW(6), NOW(6));

SET @zh = '尼采并不把快乐当作生命应当追求的终点。在《反基督》等后期文本里，他用一句更锋利的话改写了“幸福是什么”：幸福是权力增长的感觉——一种阻力被克服的感觉。快乐因此不是独立的善，而是权力感上升时附带出现的征象。

这一点首先针对享乐主义。把最大快乐或最少痛苦设为尺度，在他看来是衰弱者的逻辑：它让人躲进舒适、安全和“最后之人”式的满足，却不敢要创造、冒险和自我超克所伴随的紧张。快乐若被抬成目的，生命就被缩成避苦的技术；若快乐只是征象，真正要问的就变成：是哪一种力量在增长。

它也针对叔本华。叔本华说快乐只是痛苦的暂时止息，本身没有积极内容。尼采把前提翻过来：意志的本质不是单纯求活，而是要求扩展与支配；当权力感上升时，快乐可以是积极的、充溢的，而不只是匮乏的解除。痛苦同样不是纯负面——阻力、创伤和艰难往往是权力得以增长的条件，因而可以进入对生命的肯定，而不是必须被减到最低。

所以在尼采这里，快乐的存在方式由权力意志来规定。同一种愉悦感受，若来自创造、征服困难或自我立法，与来自麻醉、报复或奴隶式的舒适，并不是同一种快乐。区分不在强度，而在它标志着上升还是下降。快乐值得要，只因为它透露了生命是否在变得更有力；它本身并不提供价值的最终尺度。';

SET @en = 'Nietzsche does not treat pleasure as the end life ought to pursue. In late texts such as The Antichrist he rewrites the question “What is happiness?” more sharply: happiness is the feeling that power increases—that a resistance is overcome. Pleasure is therefore not an independent good, but a concomitant that appears when the feeling of power rises.

This is first of all a strike against hedonism. To take maximal pleasure or minimal pain as the measure is, for him, the logic of the weak: it steers people into comfort, safety and the satisfaction of the “last man”, and away from the strain that belongs to creating, risking and overcoming oneself. If pleasure is made the aim, life shrinks into a technique for avoiding pain; if pleasure is only a symptom, the real question becomes which kind of power is growing.

It is also a strike against Schopenhauer. Schopenhauer held that pleasure is only the temporary cessation of pain and has no positive content of its own. Nietzsche reverses the premise: the essence of will is not mere survival, but expansion and command; when the feeling of power rises, pleasure can be positive and overflowing, not merely the lifting of a lack. Pain, likewise, is not purely negative—resistance, wound and hardship are often the conditions under which power grows, and so can enter into the affirmation of life rather than having to be reduced to a minimum.

For Nietzsche, then, the mode of being of pleasure is fixed by the will to power. The same pleasant feeling, if it comes from creating, mastering difficulty or giving oneself a law, is not the same pleasure as one that comes from narcosis, revenge or slavish comfort. The distinction is not of intensity, but of whether it marks ascent or descent. Pleasure is worth wanting only as a sign that life is becoming more powerful; it does not itself supply the final measure of value.';

INSERT INTO contents (
  content, content_en, created_at, updated_at, like_count, order_index, status, version,
  philosopher_id, school_id, user_id
) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, @nietzsche, @school, 1);

SET @content_id := LAST_INSERT_ID();

INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at)
VALUES (@content_id, 'en', @en, NOW(6), NOW(6));

INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT @nietzsche, @school
FROM DUAL
WHERE @nietzsche IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM philosopher_school
    WHERE philosopher_id = @nietzsche AND school_id = @school
  );

SELECT @school AS school_id, @content_id AS content_id, @nietzsche AS philosopher_id;

COMMIT;
