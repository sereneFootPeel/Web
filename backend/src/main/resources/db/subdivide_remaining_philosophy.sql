-- 继续拆分哲学其余概念下的子流派，并按卡片内容挂靠。
-- 依赖：已执行 subdivide_ontology_schools.sql（自由、因果本体论）。
-- Run: mysql --default-character-set=utf8mb4 -u root -p philosophy_db < subdivide_remaining_philosophy.sql

SET NAMES utf8mb4;
START TRANSACTION;

SET @philosophy := (SELECT id FROM schools WHERE name = '哲学' AND parent_id IS NULL);

-- 辅助：按概念名取维度 id
SET @being      := (SELECT id FROM schools WHERE name = '存在' AND parent_id = @philosophy);
SET @pleasure   := (SELECT id FROM schools WHERE name = '快乐' AND parent_id = @philosophy);
SET @knowledge  := (SELECT id FROM schools WHERE name = '知识' AND parent_id = @philosophy);
SET @truth      := (SELECT id FROM schools WHERE name = '真理' AND parent_id = @philosophy);
SET @morality   := (SELECT id FROM schools WHERE name = '道德' AND parent_id = @philosophy);
SET @value      := (SELECT id FROM schools WHERE name = '价值' AND parent_id = @philosophy);
SET @beauty     := (SELECT id FROM schools WHERE name = '美'   AND parent_id = @philosophy);
SET @history    := (SELECT id FROM schools WHERE name = '历史' AND parent_id = @philosophy);
SET @language   := (SELECT id FROM schools WHERE name = '语言' AND parent_id = @philosophy);
SET @logic      := (SELECT id FROM schools WHERE name = '逻辑' AND parent_id = @philosophy);
SET @causation  := (SELECT id FROM schools WHERE name = '因果' AND parent_id = @philosophy);
SET @freedom    := (SELECT id FROM schools WHERE name = '自由' AND parent_id = @philosophy);

SET @being_onto   := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @being);
SET @being_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @being);
SET @being_epi    := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @being);

SET @know_onto    := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @knowledge);
SET @know_epi     := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @knowledge);
SET @know_lang    := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @knowledge);

SET @truth_onto   := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @truth);
SET @truth_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @truth);
SET @truth_epi    := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @truth);
SET @truth_lang   := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @truth);

SET @moral_axio   := (SELECT id FROM schools WHERE name = '价值论'   AND parent_id = @morality);
SET @moral_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @morality);
SET @moral_onto   := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @morality);
SET @moral_epi    := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @morality);
SET @moral_lang   := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @morality);

SET @hist_onto    := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @history);
SET @hist_meta    := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @history);
SET @hist_epi     := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @history);
SET @hist_axio    := (SELECT id FROM schools WHERE name = '价值论'   AND parent_id = @history);

SET @lang_lang    := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @language);

SET @logic_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @logic);
SET @logic_onto   := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @logic);
SET @logic_lang   := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @logic);

SET @cause_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @causation);
SET @cause_epi    := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @causation);
SET @cause_lang   := (SELECT id FROM schools WHERE name = '语言哲学' AND parent_id = @causation);

SET @value_meta   := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @value);
SET @value_onto   := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @value);
SET @value_epi    := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @value);

SET @pleasure_axio := (SELECT id FROM schools WHERE name = '价值论'   AND parent_id = @pleasure);
SET @pleasure_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @pleasure);
SET @pleasure_onto := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @pleasure);

SET @beauty_meta  := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @beauty);
SET @beauty_onto  := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @beauty);
SET @beauty_epi   := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @beauty);

SET @freedom_epi  := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @freedom);

-- =====================================================================
-- 1. 存在 / 本体论
-- =====================================================================

UPDATE schools SET
  description = '什么东西存在？存在有哪些基本类型？其下按实在论、唯名论、唯物主义、二元论等立场继续分类。',
  description_en = 'What exists? What are the basic kinds of existence? Further schools include realism, nominalism, materialism, dualism and related positions.',
  updated_at = NOW(6)
WHERE id = @being_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实在论', 'Realism',
 '共相或型相具有独立于心灵的实在性，个别事物分有或例示它们。',
 'Universals or Forms have mind-independent reality; particulars participate in or instantiate them.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_real := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('唯名论', 'Nominalism',
 '真正存在的只有个别事物；共相主要是名称、心灵或语言的产物，而非独立实体。',
 'Only individuals truly exist; universals are chiefly products of names, mind or language, not independent entities.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_nom := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('本质主义', 'Essentialism',
 '个体或自然种类具有构成其同一性的本质属性，与可有可无的偶性相对。',
 'Individuals or natural kinds have essential properties that constitute their identity, as against accidents.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_ess := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('唯物主义', 'Materialism',
 '最终实在是物质或其运动与关系；心灵、社会意识等可还原或植根于物质过程。',
 'Ultimate reality is matter or its motions and relations; mind and social consciousness reduce to or rest on material processes.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_mat := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('二元论', 'Dualism',
 '心灵与物质（或可知世界与可感世界）是两类不可互相还原的实在。',
 'Mind and matter (or the intelligible and sensible worlds) are two mutually irreducible kinds of reality.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_dual := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('观念论', 'Idealism',
 '存在根本上依赖于心灵或知觉；物质对象可还原为观念、感觉或其稳定的可能性。',
 'Existence depends ultimately on mind or perception; material objects reduce to ideas, sensations or their stable possibilities.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_ideal := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实体论', 'Substance Theory',
 '实体是最基本的存在范畴，性质与关系依附于实体；第一实体是个别事物。',
 'Substance is the primary category of being; properties and relations inhere in substances, and primary substances are individuals.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_sub := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('逻辑原子主义', 'Logical Atomism',
 '世界由彼此独立的原子事实构成，语言的逻辑结构反映世界结构。',
 'The world consists of mutually independent atomic facts; the logical structure of language mirrors the structure of the world.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_atom := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('存在主义', 'Existentialism',
 '对人而言存在先于本质：人通过自由选择造就自身，没有预设的固定本质。',
 'For human beings existence precedes essence: one makes oneself by free choice, without a fixed predetermined essence.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_exist := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('流变论', 'Doctrine of Flux',
 '万物皆流，没有固定不变的存在；秩序若有，也体现在变化本身的逻各斯之中。',
 'All things are in flux; nothing simply persists unchanged, and any order lies in the logos of change itself.',
 @being_onto, 1, 0, NOW(6), NOW(6));
SET @b_flux := LAST_INSERT_ID();

UPDATE contents SET school_id = @b_real,  updated_at = NOW(6) WHERE id IN (118, 96);
UPDATE contents SET school_id = @b_nom,   updated_at = NOW(6) WHERE id IN (208, 121, 117, 115);
UPDATE contents SET school_id = @b_ess,   updated_at = NOW(6) WHERE id IN (203, 202);
UPDATE contents SET school_id = @b_mat,   updated_at = NOW(6) WHERE id IN (148, 92, 90, 88, 87);
UPDATE contents SET school_id = @b_dual,  updated_at = NOW(6) WHERE id IN (114, 113, 108, 79);
UPDATE contents SET school_id = @b_ideal, updated_at = NOW(6) WHERE id IN (261, 257);
UPDATE contents SET school_id = @b_sub,   updated_at = NOW(6) WHERE id = 78;
UPDATE contents SET school_id = @b_atom,  updated_at = NOW(6) WHERE id = 52;
UPDATE contents SET school_id = @b_exist, updated_at = NOW(6) WHERE id = 15;
UPDATE contents SET school_id = @b_flux,  updated_at = NOW(6) WHERE id = 28;

-- =====================================================================
-- 2. 存在 / 形而上学
-- =====================================================================

UPDATE schools SET
  description = '为什么有存在而不是虚无？存在的根本基础是什么？其下按绝对观念论、单子论、意志形而上学等继续分类。',
  description_en = 'Why is there something rather than nothing? What is the fundamental ground of existence? Further schools include absolute idealism, monadology and the metaphysics of will.',
  updated_at = NOW(6)
WHERE id = @being_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('绝对观念论', 'Absolute Idealism',
 '实在的终极是精神或绝对；自然与有限心灵是绝对自我展开、外化与回归的环节。',
 'Ultimate reality is Spirit or the Absolute; nature and finite minds are moments in its self-unfolding, externalisation and return.',
 @being_meta, 1, 0, NOW(6), NOW(6));
SET @bm_abs := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('意志形而上学', 'Metaphysics of Will',
 '世界的内在本质是盲目的生存意志；表象世界只是意志的显现。',
 'The inner essence of the world is blind will to life; the world as representation is its appearance.',
 @being_meta, 1, 0, NOW(6), NOW(6));
SET @bm_will := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实体形而上学', 'Substance Metaphysics',
 '个别实体是实在的根本，理念若与事物分离则不能解释生成与认识。',
 'Individual substances are fundamental; Forms separated from things cannot explain becoming or knowledge.',
 @being_meta, 1, 0, NOW(6), NOW(6));
SET @bm_sub := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('本质形而上学', 'Metaphysics of Essence',
 '本质回答一物何以是其自身，不可简单等同于在一切可能世界中都成立的性质。',
 'Essence answers what makes a thing itself, and is not simply whatever holds in every possible world.',
 @being_meta, 1, 0, NOW(6), NOW(6));
SET @bm_ess := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('单子论', 'Monadology',
 '终极实体是没有部分的单子；心身关系由预定和谐等原则来说明，而非物质实体的独立对等。',
 'Ultimate substances are partless monads; mind–body relations are explained by principles such as pre-established harmony rather than equally ultimate material substances.',
 @being_meta, 1, 0, NOW(6), NOW(6));
SET @bm_mon := LAST_INSERT_ID();

UPDATE contents SET school_id = @bm_abs,  updated_at = NOW(6) WHERE id IN (209, 76, 73, 62);
UPDATE contents SET school_id = @bm_will, updated_at = NOW(6) WHERE id = 75;
UPDATE contents SET school_id = @bm_sub,  updated_at = NOW(6) WHERE id = 120;
UPDATE contents SET school_id = @bm_ess,  updated_at = NOW(6) WHERE id = 204;
UPDATE contents SET school_id = @bm_mon,  updated_at = NOW(6) WHERE id = 112;

-- =====================================================================
-- 3. 存在 / 认识论
-- =====================================================================

UPDATE schools SET
  description = '我们如何知道某物存在？是否能够证明外部世界存在？其下按常识实在论、经验论、先验观念论等继续分类。',
  description_en = 'How do we know that something exists? Can the external world be proved? Further schools include common-sense realism, empiricism and transcendental idealism.',
  updated_at = NOW(6)
WHERE id = @being_epi;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('常识实在论', 'Common-Sense Realism',
 '日常关于外部世界、他人心灵与过去的信念本身即可辩护，无需从更基本命题推出。',
 'Ordinary beliefs about the external world, other minds and the past are already justified, without deduction from more basic propositions.',
 @being_epi, 1, 0, NOW(6), NOW(6));
SET @be_cs := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('经验论', 'Empiricism',
 '关于存在的观念与知识来自感觉与反省经验，否认天赋观念。',
 'Ideas and knowledge of what exists come from sensation and reflection; there are no innate ideas.',
 @being_epi, 1, 0, NOW(6), NOW(6));
SET @be_emp := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('先验观念论', 'Transcendental Idealism',
 '我们认识的是由感性形式与知性范畴构造的现象；物自体不可知，实体等是认识的先天条件。',
 'We know appearances structured by forms of sensibility and categories of understanding; things in themselves are unknowable, and substance is an a priori condition of cognition.',
 @being_epi, 1, 0, NOW(6), NOW(6));
SET @be_ti := LAST_INSERT_ID();

UPDATE contents SET school_id = @be_cs,  updated_at = NOW(6) WHERE id = 122;
UPDATE contents SET school_id = @be_emp, updated_at = NOW(6) WHERE id IN (111, 91);
UPDATE contents SET school_id = @be_ti,  updated_at = NOW(6) WHERE id IN (80, 72);

-- =====================================================================
-- 4. 知识 / 本体论
-- =====================================================================

UPDATE schools SET
  description = '知识是什么？知识有哪些基本类型？其下按知识分析、亲知理论等继续分类。',
  description_en = 'What is knowledge? What basic kinds of it are there? Further schools include the analysis of knowledge and knowledge by acquaintance.',
  updated_at = NOW(6)
WHERE id = @know_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('知识分析', 'Analysis of Knowledge',
 '讨论知识是否等于得到辩护的真信念，以及盖梯尔式反例对传统分析的挑战。',
 'Asks whether knowledge is justified true belief, and how Gettier-style cases challenge the traditional analysis.',
 @know_onto, 1, 0, NOW(6), NOW(6));
SET @ko_an := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('亲知理论', 'Knowledge by Acquaintance',
 '区分亲知的知识与描述的知识：一切知识最终应建立在直接亲知之上。',
 'Distinguishes knowledge by acquaintance from knowledge by description; all knowledge ultimately rests on direct acquaintance.',
 @know_onto, 1, 0, NOW(6), NOW(6));
SET @ko_acq := LAST_INSERT_ID();

UPDATE contents SET school_id = @ko_an,  updated_at = NOW(6) WHERE id = 333;
UPDATE contents SET school_id = @ko_acq, updated_at = NOW(6) WHERE id = 51;

-- =====================================================================
-- 5. 知识 / 认识论（卡片最多）
-- =====================================================================

UPDATE schools SET
  description = '我们如何知道？信念如何得到证成？其下按基础主义、经验论、理性主义、可靠主义等继续分类。',
  description_en = 'How do we know, and how are beliefs justified? Further schools include foundationalism, empiricism, rationalism, reliabilism and related views.',
  updated_at = NOW(6)
WHERE id = @know_epi;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('基础主义', 'Foundationalism',
 '知识结构有基础信念：它们自明或不需再由其他信念证成，其余知识建立其上。',
 'Knowledge has foundational beliefs that are self-evident or need no further doxastic justification; the rest rests on them.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_found := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('融贯论', 'Coherentism',
 '信念的证成不依赖不可再推的基础，而依赖整个信念系统的相互支持与融贯。',
 'Justification depends not on indefeasible foundations but on mutual support and coherence within the whole system of belief.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_coh := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('德性认识论', 'Virtue Epistemology',
 '知识与证成的关键在于认知主体的理智德性或可靠能力，而非仅信念之间的关系。',
 'Knowledge and justification turn on the subject’s intellectual virtues or reliable competences, not only on relations among beliefs.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_virt := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('可靠主义', 'Reliabilism',
 '信念是否确证、是否算知识，取决于形成该信念的认知过程是否可靠。',
 'Whether a belief is justified or knowledge depends on whether the cognitive process that formed it is reliable.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_rel := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('自然主义认识论', 'Naturalized Epistemology',
 '拒斥超越科学的“第一哲学”，把认识论视为与自然科学连续的经验探究。',
 'Rejects a “first philosophy” above science and treats epistemology as continuous with the natural sciences.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_nat := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('经验论', 'Empiricism',
 '知识最终来自感觉经验与归纳；心灵起初如白板，观念由经验提供。',
 'Knowledge ultimately comes from sensory experience and induction; the mind begins as a blank tablet supplied with ideas by experience.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_emp := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('理性主义', 'Rationalism',
 '真正的知识源于理性；确定性来自清楚明白的观念、天赋能力或必然推理。',
 'Genuine knowledge arises from reason; certainty comes from clear and distinct ideas, innate capacities or necessary inference.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_rat := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('怀疑论', 'Scepticism',
 '通过方法的或原则的怀疑，质疑感官与既有信念的可靠性，以寻找或否定确定性。',
 'Methodic or principled doubt questions the reliability of the senses and received beliefs, seeking or denying certainty.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_scep := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('独断论', 'Dogmatism',
 '主张理性能够直接把握真理与世界本质，某些原则具有不可动摇的权威。',
 'Holds that reason can grasp truth and the essence of the world directly, and that certain principles have indefeasible authority.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_dog := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('直接实在论', 'Direct Realism',
 '知觉直接把握外部事物本身，而非仅把握内在表象。',
 'Perception takes hold of external things themselves, not merely of inner representations.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_dr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('表象实在论', 'Representational Realism',
 '外部世界客观存在，但心灵只能通过观念或表象间接认识它。',
 'The external world exists objectively, but the mind knows it only indirectly through ideas or representations.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_rr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('概念论知觉理论', 'Conceptualism about Perception',
 '知觉经验本身具有概念内容；反对把非概念的“所与”当作知识的最终基础。',
 'Perceptual experience itself has conceptual content; rejects a non-conceptual “Given” as the ultimate foundation of knowledge.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_conc := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('先验认识论', 'Transcendental Epistemology',
 '对象符合我们的认识形式；时空与范畴是经验可能的先天条件。',
 'Objects conform to our forms of cognition; space, time and the categories are a priori conditions of the possibility of experience.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_trans := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('发生认识论', 'Genetic Epistemology',
 '知识在主体与环境的相互作用中发生与发展，而非单纯来自经验或先天完备结构。',
 'Knowledge arises and develops through interaction between subject and environment, not from experience alone or a finished innate structure.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_gen := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('证伪主义', 'Falsificationism',
 '科学理论不能最终证实，只能被证伪；可证伪性是科学与非科学的划界标准。',
 'Scientific theories cannot be finally verified, only falsified; falsifiability demarcates science from non-science.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_fal := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('视角主义', 'Perspectivism',
 '不存在无视角的绝对认知；一切知识都来自特定身体、历史与欲望所构成的视角。',
 'There is no view from nowhere; all knowledge comes from a perspective constituted by body, history and desire.',
 @know_epi, 1, 0, NOW(6), NOW(6));
SET @ke_pers := LAST_INSERT_ID();

UPDATE contents SET school_id = @ke_found, updated_at = NOW(6) WHERE id IN (275, 274, 265);
UPDATE contents SET school_id = @ke_coh,   updated_at = NOW(6) WHERE id = 266;
UPDATE contents SET school_id = @ke_virt,  updated_at = NOW(6) WHERE id = 271;
UPDATE contents SET school_id = @ke_rel,   updated_at = NOW(6) WHERE id = 269;
UPDATE contents SET school_id = @ke_nat,   updated_at = NOW(6) WHERE id = 270;
UPDATE contents SET school_id = @ke_emp,   updated_at = NOW(6) WHERE id IN (263, 189, 116, 50, 77, 190);
UPDATE contents SET school_id = @ke_rat,   updated_at = NOW(6) WHERE id IN (110, 94, 61, 4);
UPDATE contents SET school_id = @ke_scep,  updated_at = NOW(6) WHERE id = 262;
UPDATE contents SET school_id = @ke_dog,   updated_at = NOW(6) WHERE id IN (268, 267);
UPDATE contents SET school_id = @ke_dr,    updated_at = NOW(6) WHERE id IN (258, 119);
UPDATE contents SET school_id = @ke_rr,    updated_at = NOW(6) WHERE id IN (260, 259);
UPDATE contents SET school_id = @ke_conc,  updated_at = NOW(6) WHERE id IN (212, 211, 210);
UPDATE contents SET school_id = @ke_trans, updated_at = NOW(6) WHERE id IN (106, 5);
UPDATE contents SET school_id = @ke_gen,   updated_at = NOW(6) WHERE id = 105;
UPDATE contents SET school_id = @ke_fal,   updated_at = NOW(6) WHERE id = 53;
UPDATE contents SET school_id = @ke_pers,  updated_at = NOW(6) WHERE id = 7;

-- 知识 / 语言哲学
UPDATE schools SET
  description = '当我们谈论知识时究竟在表达什么？其下按知识的建构论、世界制作等继续分类。',
  description_en = 'When we talk about knowledge, what are we expressing? Further schools include constructivist and worldmaking approaches to knowledge-talk.',
  updated_at = NOW(6)
WHERE id = @know_lang;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('知识考古学', 'Archaeology of Knowledge',
 '“知识”话语由权力与规则构成可说的条件，而非单纯报告自然种类。',
 'Talk of “knowledge” is shaped by rules and power that fix what may be said, rather than simply reporting natural kinds.',
 @know_lang, 1, 0, NOW(6), NOW(6));
SET @kl_arch := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('世界制作', 'Worldmaking',
 '正确性依赖符号系统如何划分对象与种类，而非与无分类的世界单纯符合。',
 'Rightness depends on how a symbol system carves objects and kinds, not on bare correspondence with an unclassified world.',
 @know_lang, 1, 0, NOW(6), NOW(6));
SET @kl_wm := LAST_INSERT_ID();

UPDATE contents SET school_id = @kl_arch, updated_at = NOW(6) WHERE id = 107;
UPDATE contents SET school_id = @kl_wm,   updated_at = NOW(6) WHERE id = 123;

-- =====================================================================
-- 6. 真理
-- =====================================================================

UPDATE schools SET
  description = '真理是什么？真理有哪些基本类型？其下收录符合论等。',
  description_en = 'What is truth? What basic kinds of it are there? Correspondence theory and related views sit under it.',
  updated_at = NOW(6)
WHERE id = @truth_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('符合论', 'Correspondence Theory',
 '命题或判断为真，在于与事实、实在或事物相一致。',
 'A proposition or judgement is true when it corresponds to fact, reality or the way things are.',
 @truth_onto, 1, 0, NOW(6), NOW(6));
SET @t_corr := LAST_INSERT_ID();

UPDATE contents SET school_id = @t_corr, updated_at = NOW(6) WHERE id IN (179, 178, 177);

UPDATE schools SET
  description = '为什么会有真理而不是没有？真理的根本基础是什么？其下收录融贯论等。',
  description_en = 'Why is there truth rather than not? What is its fundamental ground? Coherence theory and related views sit under it.',
  updated_at = NOW(6)
WHERE id = @truth_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('融贯论', 'Coherence Theory',
 '真理在于命题与整体系统彼此一致、相互支持，而非单靠与外在碎片事实的对应。',
 'Truth consists in mutual consistency and support within a whole system of propositions, not merely correspondence to isolated external facts.',
 @truth_meta, 1, 0, NOW(6), NOW(6));
SET @t_coh := LAST_INSERT_ID();

UPDATE contents SET school_id = @t_coh, updated_at = NOW(6) WHERE id IN (185, 184, 183, 182);

UPDATE schools SET
  description = '我们如何知道真理？其下收录共识论等。',
  description_en = 'How do we know truth? Consensus theory and related views sit under it.',
  updated_at = NOW(6)
WHERE id = @truth_epi;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('共识论', 'Consensus Theory',
 '真理是在理想言谈条件下、不受强制的合理共识所标明的地位。',
 'Truth is the status marked by uncoerced rational consensus under ideal speech conditions.',
 @truth_epi, 1, 0, NOW(6), NOW(6));
SET @t_cons := LAST_INSERT_ID();

UPDATE contents SET school_id = @t_cons, updated_at = NOW(6) WHERE id = 186;

UPDATE schools SET
  description = '说「这是真的」时我们究竟在表达什么？其下按紧缩论、语义真理论等继续分类。',
  description_en = 'When we say that something is true, what are we expressing? Further schools include deflationism and semantic theories of truth.',
  updated_at = NOW(6)
WHERE id = @truth_lang;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('紧缩论', 'Deflationism',
 '“是真的”不表示实质性属性，在语义上可消去或高度冗余。',
 '“Is true” does not pick out a substantial property; it is semantically redundant or eliminable.',
 @truth_lang, 1, 0, NOW(6), NOW(6));
SET @t_def := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('语义真理论', 'Semantic Theory of Truth',
 '在形式语言中用满足与 T-模式等语义手段定义真，区分对象语言与元语言。',
 'Defines truth for a formal language by semantic means such as satisfaction and Convention T, distinguishing object-language and metalanguage.',
 @truth_lang, 1, 0, NOW(6), NOW(6));
SET @t_sem := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('图像论', 'Picture Theory',
 '命题是事实的逻辑图像；真在于命题与事态同构对应。',
 'A proposition is a logical picture of a fact; truth is isomorphic correspondence with a state of affairs.',
 @truth_lang, 1, 0, NOW(6), NOW(6));
SET @t_pic := LAST_INSERT_ID();

UPDATE contents SET school_id = @t_def, updated_at = NOW(6) WHERE id IN (253, 231);
UPDATE contents SET school_id = @t_sem, updated_at = NOW(6) WHERE id IN (254, 181);
UPDATE contents SET school_id = @t_pic, updated_at = NOW(6) WHERE id = 180;

-- =====================================================================
-- 7. 道德
-- =====================================================================

UPDATE schools SET
  description = '道德本身是否具有价值？其下按斯多亚与犬儒传统的德性价值论继续分类。',
  description_en = 'Does morality itself have value? Stoic and Cynic virtue-centred value theories sit under it.',
  updated_at = NOW(6)
WHERE id = @moral_axio;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('斯多亚伦理学', 'Stoic Ethics',
 '德性是唯一的善；外在事物至多是可取的，幸福在于合乎理性的灵魂状态。',
 'Virtue is the only good; externals are at most preferred; happiness lies in a rational state of soul.',
 @moral_axio, 1, 0, NOW(6), NOW(6));
SET @ma_sto := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('犬儒主义', 'Cynicism',
 '德性足以幸福；好生活取决于品格与自足，而非财富、声望或感官享受。',
 'Virtue suffices for happiness; the good life depends on character and self-sufficiency, not wealth, fame or sensual pleasure.',
 @moral_axio, 1, 0, NOW(6), NOW(6));
SET @ma_cyn := LAST_INSERT_ID();

UPDATE contents SET school_id = @ma_sto, updated_at = NOW(6) WHERE id IN (69, 68, 67);
UPDATE contents SET school_id = @ma_cyn, updated_at = NOW(6) WHERE id = 86;

UPDATE schools SET
  description = '为什么会有道德而不是没有？道德原则的基础是什么？其下按义务论、功利主义、建构主义继续分类。',
  description_en = 'Why is there morality rather than not? What grounds moral principles? Deontology, utilitarianism and constructivism sit under it.',
  updated_at = NOW(6)
WHERE id = @moral_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('义务论', 'Deontology',
 '道德原则是绝对、普遍的义务；行为对错不取决于后果，而取决于是否合乎法则。',
 'Moral principles are categorical universal duties; rightness turns on conformity to law, not on consequences.',
 @moral_meta, 1, 0, NOW(6), NOW(6));
SET @mm_deo := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('功利主义', 'Utilitarianism',
 '行为或规则的对错取决于其促进总体幸福或效用的程度。',
 'The rightness of acts or rules depends on the extent to which they promote overall happiness or utility.',
 @moral_meta, 1, 0, NOW(6), NOW(6));
SET @mm_util := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('道德建构主义', 'Moral Constructivism',
 '正义与道德原则由公平的合理程序或原初选择情境所建构，而非独立发现的既定事实。',
 'Principles of justice and morality are constructed by a fair rational procedure or original choice situation, not found as ready-made facts.',
 @moral_meta, 1, 0, NOW(6), NOW(6));
SET @mm_con := LAST_INSERT_ID();

UPDATE contents SET school_id = @mm_deo,  updated_at = NOW(6) WHERE id = 25;
UPDATE contents SET school_id = @mm_util, updated_at = NOW(6) WHERE id IN (98, 97, 22);
UPDATE contents SET school_id = @mm_con,  updated_at = NOW(6) WHERE id = 104;

UPDATE schools SET
  description = '道德是什么？道德有哪些基本类型？其下按美德伦理、存在主义伦理继续分类。',
  description_en = 'What is morality? What basic kinds of it are there? Virtue ethics and existentialist ethics sit under it.',
  updated_at = NOW(6)
WHERE id = @moral_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('美德伦理', 'Virtue Ethics',
 '道德的核心是稳定品格与美德习性，使人能持续行善并趋向终极目的。',
 'Morality centres on stable character and virtues that enable lasting right action toward an ultimate end.',
 @moral_onto, 1, 0, NOW(6), NOW(6));
SET @mo_virt := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('存在主义伦理', 'Existentialist Ethics',
 '没有预定的普遍准则；人通过自由选择创造价值，并承担绝对责任。',
 'There are no predetermined universal norms; agents create values by free choice and bear absolute responsibility.',
 @moral_onto, 1, 0, NOW(6), NOW(6));
SET @mo_ex := LAST_INSERT_ID();

UPDATE contents SET school_id = @mo_virt, updated_at = NOW(6) WHERE id = 95;
UPDATE contents SET school_id = @mo_ex,   updated_at = NOW(6) WHERE id = 26;

UPDATE schools SET
  description = '我们如何知道道德？其下按道德实在论、道德相对主义继续分类。',
  description_en = 'How do we know morality? Moral realism and moral relativism sit under it.',
  updated_at = NOW(6)
WHERE id = @moral_epi;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('道德实在论', 'Moral Realism',
 '存在客观的道德理念或可知的善；美德即知识，恶源于无知。',
 'There are objective moral Forms or knowable goods; virtue is knowledge and wrongdoing stems from ignorance.',
 @moral_epi, 1, 0, NOW(6), NOW(6));
SET @me_real := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('道德相对主义', 'Moral Relativism',
 '不存在绝对普遍的道德标准；道德判断相对于个体或群体及其感知。',
 'There is no absolute universal moral standard; moral judgements are relative to individuals or groups and their perception.',
 @moral_epi, 1, 0, NOW(6), NOW(6));
SET @me_rel := LAST_INSERT_ID();

UPDATE contents SET school_id = @me_real, updated_at = NOW(6) WHERE id IN (93, 29);
UPDATE contents SET school_id = @me_rel,  updated_at = NOW(6) WHERE id = 24;

UPDATE schools SET
  description = '说「这是错的」时我们究竟在表达什么？其下按情感主义、准实在论、规范表达主义继续分类。',
  description_en = 'When we say that something is wrong, what are we expressing? Emotivism, quasi-realism and normative expressivism sit under it.',
  updated_at = NOW(6)
WHERE id = @moral_lang;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('情感主义', 'Emotivism',
 '道德判断主要表达情感并影响他人态度，而非陈述可证的道德事实。',
 'Moral judgements chiefly express emotion and influence attitudes, rather than stating verifiable moral facts.',
 @moral_lang, 1, 0, NOW(6), NOW(6));
SET @ml_emo := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('准实在论', 'Quasi-Realism',
 '道德语言像在谈论客观性质，实则由态度投射而成；理论旨在说明这种表象如何成立。',
 'Moral language behaves as if it described objective properties, yet arises from projected attitudes; the theory explains that appearance.',
 @moral_lang, 1, 0, NOW(6), NOW(6));
SET @ml_qr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('规范表达主义', 'Normative Expressivism',
 '规范判断表达计划或规范性立场，并推荐如何行动，而非陈述独立的规范事实。',
 'Normative judgements express planning or a normative stance and recommend how to act, rather than stating independent normative facts.',
 @moral_lang, 1, 0, NOW(6), NOW(6));
SET @ml_ne := LAST_INSERT_ID();

UPDATE contents SET school_id = @ml_emo, updated_at = NOW(6) WHERE id IN (100, 101);
UPDATE contents SET school_id = @ml_qr,  updated_at = NOW(6) WHERE id = 102;
UPDATE contents SET school_id = @ml_ne,  updated_at = NOW(6) WHERE id = 103;

-- =====================================================================
-- 8. 历史
-- =====================================================================

UPDATE schools SET
  description = '历史中真正存在的是什么？其下按文明形态论、历史循环论、话语建构史观继续分类。',
  description_en = 'What really exists in history? Civilisational morphology, cyclical history and discursive constructions of history sit under it.',
  updated_at = NOW(6)
WHERE id = @hist_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('文明形态论', 'Civilisational Morphology',
 '历史研究的基本单位是文明，而非孤立的民族国家；文明有兴衰与挑战—应战的动力。',
 'The basic unit of historical study is the civilisation, not the isolated nation-state; civilisations rise and fall through challenge and response.',
 @hist_onto, 1, 0, NOW(6), NOW(6));
SET @ho_civ := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史循环论', 'Cyclical Theory of History',
 '民族或文明按神的时代、英雄时代、人的时代等阶段循环进展与复归。',
 'Peoples or civilisations pass through recurring ages—divine, heroic, human—and return in a corso e ricorso.',
 @hist_onto, 1, 0, NOW(6), NOW(6));
SET @ho_cyc := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('话语建构史观', 'Discursive Construction of History',
 '历史不是客观连续的既定实在，而是由话语、知识与权力共同建构的产物。',
 'History is not a ready-made objective continuum but a product jointly constructed by discourse, knowledge and power.',
 @hist_onto, 1, 0, NOW(6), NOW(6));
SET @ho_disc := LAST_INSERT_ID();

UPDATE contents SET school_id = @ho_civ,  updated_at = NOW(6) WHERE id = 230;
UPDATE contents SET school_id = @ho_cyc,  updated_at = NOW(6) WHERE id = 229;
UPDATE contents SET school_id = @ho_disc, updated_at = NOW(6) WHERE id = 235;

UPDATE schools SET
  description = '历史的根本基础是必然、目的还是偶然？其下按历史目的论、历史偶然论、英雄史观继续分类。',
  description_en = 'Is the ground of history necessity, purpose or chance? Teleology, contingency and the great-man view sit under it.',
  updated_at = NOW(6)
WHERE id = @hist_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史目的论', 'Historical Teleology',
 '历史有方向：自由意识的进展、理性的隐秘计划或某种制度形态的完成。',
 'History has a direction: the progress of the consciousness of freedom, a hidden plan of reason, or the completion of a form of life.',
 @hist_meta, 1, 0, NOW(6), NOW(6));
SET @hm_tel := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史偶然论', 'Historical Contingency',
 '历史无必然规律与可预测终点；偶然、机运与不可预知的行动主导进程。',
 'History has no necessary laws or predictable end; chance, fortuna and unforeseeable action shape its course.',
 @hist_meta, 1, 0, NOW(6), NOW(6));
SET @hm_cont := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('英雄史观', 'Great Man Theory',
 '世界历史本质上是伟人的传记；重大业绩是领袖思想与行动的外化。',
 'World history is essentially the biography of great men; major achievements externalise their thought and action.',
 @hist_meta, 1, 0, NOW(6), NOW(6));
SET @hm_hero := LAST_INSERT_ID();

UPDATE contents SET school_id = @hm_tel,  updated_at = NOW(6) WHERE id IN (238, 234, 233, 232);
UPDATE contents SET school_id = @hm_cont, updated_at = NOW(6) WHERE id IN (247, 245);
UPDATE contents SET school_id = @hm_hero, updated_at = NOW(6) WHERE id = 244;

UPDATE schools SET
  description = '我们如何知道历史？其下按实证史学、移情理解继续分类。',
  description_en = 'How do we know history? Positivist historiography and empathetic understanding sit under it.',
  updated_at = NOW(6)
WHERE id = @hist_epi;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实证史学', 'Positivist Historiography',
 '历史应成为像自然科学一样客观、可检验的科学，研究对象是社会的稳定规律。',
 'History should become an objective, testable science like the natural sciences, studying stable social regularities.',
 @hist_epi, 1, 0, NOW(6), NOW(6));
SET @he_pos := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('移情理解', 'Empathetic Understanding',
 '理解过去民族须进入其自身语言、礼仪与恐惧，而非用后世标准去量度。',
 'Understanding a past people requires entering their language, rites and fears, not measuring them by later standards.',
 @hist_epi, 1, 0, NOW(6), NOW(6));
SET @he_emp := LAST_INSERT_ID();

UPDATE contents SET school_id = @he_pos, updated_at = NOW(6) WHERE id IN (240, 239);
UPDATE contents SET school_id = @he_emp, updated_at = NOW(6) WHERE id = 58;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史多元价值论', 'Pluralism of Historical Value',
 '每个时代与民族有自身完满，不能只作为通往某一终点的垫脚石来估价。',
 'Each age and people has its own completeness and must not be valued only as a stepping-stone to some later end.',
 @hist_axio, 1, 0, NOW(6), NOW(6));
SET @ha_plu := LAST_INSERT_ID();

UPDATE contents SET school_id = @ha_plu, updated_at = NOW(6) WHERE id = 237;

-- =====================================================================
-- 9. 语言 / 语言哲学
-- =====================================================================

UPDATE schools SET
  description = '当我们谈论语言时究竟在表达什么？其下按言语行为、涵义与指称、摹状词理论等继续分类。',
  description_en = 'When we talk about language, what are we expressing? Speech-act theory, sense and reference, and the theory of descriptions sit under it.',
  updated_at = NOW(6)
WHERE id = @lang_lang;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('言语行为理论', 'Speech-Act Theory',
 '说话即行事：话语完成许诺、请求等以言行事行为，意义与约定程序内在相连。',
 'To speak is to act: utterances perform illocutionary acts such as promising; meaning is bound up with conventional procedures.',
 @lang_lang, 1, 0, NOW(6), NOW(6));
SET @ll_sa := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('真值条件语义', 'Truth-Conditional Semantics',
 '句子意义由其真值条件给出；命题通过逻辑形式描画可能事态。',
 'The meaning of a sentence is given by its truth-conditions; a proposition depicts possible states of affairs via logical form.',
 @lang_lang, 1, 0, NOW(6), NOW(6));
SET @ll_tc := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('涵义与指称', 'Sense and Reference',
 '区分语词的涵义与指称（以及密尔式的涵义与外延），说明同指异义等现象。',
 'Distinguishes sense from reference (and Millian connotation from denotation), explaining co-reference without synonymy.',
 @lang_lang, 1, 0, NOW(6), NOW(6));
SET @ll_sr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('摹状词理论', 'Theory of Descriptions',
 '限定摹状词不是专名，其句子可分析为存在与唯一性等量化结构。',
 'Definite descriptions are not proper names; sentences containing them analyse into quantificational claims of existence and uniqueness.',
 @lang_lang, 1, 0, NOW(6), NOW(6));
SET @ll_desc := LAST_INSERT_ID();

UPDATE contents SET school_id = @ll_sa,   updated_at = NOW(6) WHERE id IN (198, 197, 196);
UPDATE contents SET school_id = @ll_tc,   updated_at = NOW(6) WHERE id = 194;
UPDATE contents SET school_id = @ll_sr,   updated_at = NOW(6) WHERE id IN (193, 187);
UPDATE contents SET school_id = @ll_desc, updated_at = NOW(6) WHERE id = 188;

SET @lang_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @language);
SET @lang_onto := (SELECT id FROM schools WHERE name = '本体论'   AND parent_id = @language);
SET @lang_epi  := (SELECT id FROM schools WHERE name = '认识论'   AND parent_id = @language);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('规则遵循怀疑论', 'Rule-Following Scepticism',
 '没有任何事实构成“意指加法而非 quus”；意义的规范性诉诸共同体的断言条件。',
 'No fact constitutes meaning addition rather than quus; the normativity of meaning turns on communal assertibility conditions.',
 @lang_meta, 1, 0, NOW(6), NOW(6));
SET @l_meta_rf := LAST_INSERT_ID();
UPDATE contents SET school_id = @l_meta_rf, updated_at = NOW(6) WHERE id = 331;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('语言图像论', 'Picture Theory of Language',
 '语言与世界同构；命题是事实的图像，可说与不可说有严格界限。',
 'Language and world are isomorphic; a proposition is a picture of a fact, with a sharp limit to what can be said.',
 @lang_onto, 1, 0, NOW(6), NOW(6));
SET @l_onto_pic := LAST_INSERT_ID();
UPDATE contents SET school_id = @l_onto_pic, updated_at = NOW(6) WHERE id = 54;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('彻底翻译论', 'Radical Translation',
 '意义只能由公开行为证据约束；指称不可测知，翻译手册可以彼此不相容却同样充分。',
 'Meaning is constrained only by public behavioural evidence; reference is inscrutable and incompatible manuals may fit equally well.',
 @lang_epi, 1, 0, NOW(6), NOW(6));
SET @l_epi_rt := LAST_INSERT_ID();
UPDATE contents SET school_id = @l_epi_rt, updated_at = NOW(6) WHERE id = 330;

-- =====================================================================
-- 10. 逻辑
-- =====================================================================

UPDATE schools SET
  description = '为什么会有逻辑而不是没有？逻辑的根本基础是什么？其下按直觉主义、模态实在论等继续分类。',
  description_en = 'Why is there logic rather than not? What is its ground? Intuitionism, modal realism and related views sit under it.',
  updated_at = NOW(6)
WHERE id = @logic_meta;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('直觉主义', 'Intuitionism',
 '数学与逻辑植根于心智的时间直觉；拒斥独立于构造的柏拉图式客观真。',
 'Mathematics and logic rest on temporal intuition of the mind; rejects Platonic objective truth independent of construction.',
 @logic_meta, 1, 0, NOW(6), NOW(6));
SET @lm_int := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('模态实在论', 'Modal Realism',
 '可能世界与现实世界同为具体实在；模态语句由其他世界上的事实得到解释。',
 'Possible worlds are concrete realities on a par with the actual world; modal talk is explained by facts in other worlds.',
 @logic_meta, 1, 0, NOW(6), NOW(6));
SET @lm_mr := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('可能世界本质主义', 'Possible-Worlds Essentialism',
 '模态判断要求同一对象跨可能情形；可能世界是抽象的极大可能事态。',
 'Modal judgements require the same individual across possible situations; possible worlds are abstract maximal possible states of affairs.',
 @logic_meta, 1, 0, NOW(6), NOW(6));
SET @lm_pe := LAST_INSERT_ID();

UPDATE contents SET school_id = @lm_int, updated_at = NOW(6) WHERE id = 248;
UPDATE contents SET school_id = @lm_mr,  updated_at = NOW(6) WHERE id = 200;
UPDATE contents SET school_id = @lm_pe,  updated_at = NOW(6) WHERE id = 228;

UPDATE schools SET
  description = '逻辑是什么？逻辑有哪些基本类型？其下按直觉主义逻辑、多值逻辑继续分类。',
  description_en = 'What is logic? What basic kinds of it are there? Intuitionistic and many-valued logics sit under it.',
  updated_at = NOW(6)
WHERE id = @logic_onto;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('直觉主义逻辑', 'Intuitionistic Logic',
 '形式化布劳威尔立场：真即被构造证明；排中律等经典原则不普遍成立。',
 'Formalises Brouwer’s stance: truth is constructive provability; classical principles such as excluded middle do not hold in general.',
 @logic_onto, 1, 0, NOW(6), NOW(6));
SET @lo_int := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('多值逻辑', 'Many-Valued Logic',
 '命题可取真、假之外的真值，以处理未来偶然等二值框架难以安置的情形。',
 'Propositions may take truth-values beyond true and false, handling future contingencies that bivalence cannot comfortably place.',
 @logic_onto, 1, 0, NOW(6), NOW(6));
SET @lo_mv := LAST_INSERT_ID();

UPDATE contents SET school_id = @lo_int, updated_at = NOW(6) WHERE id = 252;
UPDATE contents SET school_id = @lo_mv,  updated_at = NOW(6) WHERE id = 249;

SET @logic_epi := (SELECT id FROM schools WHERE name = '认识论' AND parent_id = @logic);
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('逻辑经验论', 'Logical Empiricism about Logic',
 '逻辑与数学知识最终来自经验与归纳；三段论并不增加新知。',
 'Logical and mathematical knowledge ultimately come from experience and induction; the syllogism adds no new knowledge.',
 @logic_epi, 1, 0, NOW(6), NOW(6));
SET @le_emp := LAST_INSERT_ID();
UPDATE contents SET school_id = @le_emp, updated_at = NOW(6) WHERE id = 332;

UPDATE schools SET
  description = '当我们谈论逻辑时究竟在表达什么？其下按模态语义、反事实条件句、直觉主义语义等继续分类。',
  description_en = 'When we talk about logic, what are we expressing? Modal semantics, counterfactuals and intuitionistic semantics sit under it.',
  updated_at = NOW(6)
WHERE id = @logic_lang;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('模态语义', 'Modal Semantics',
 '用可能世界与可达关系解释必然、可能等模态算子的真值条件。',
 'Explains the truth-conditions of necessity and possibility by possible worlds and accessibility relations.',
 @logic_lang, 1, 0, NOW(6), NOW(6));
SET @llg_mod := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('反事实条件句理论', 'Counterfactual Theory',
 '用最接近世界或可比较相似性刻画“若 A 则 C 会……”的真值。',
 'Evaluates “if A had been, C would have…” by closest worlds or comparative similarity.',
 @logic_lang, 1, 0, NOW(6), NOW(6));
SET @llg_cf := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('直觉主义语义', 'Intuitionistic Semantics',
 '数学陈述的意义由其可证条件或使用决定，而非独立于认知的真之条件。',
 'The meaning of a mathematical statement is fixed by provability conditions or use, not by mind-independent truth-conditions.',
 @logic_lang, 1, 0, NOW(6), NOW(6));
SET @llg_int := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实用主义', 'Pragmatism',
 '观念的清晰在于其可设想的实践后果；意义与探究的效果相连。',
 'Clarity of an idea lies in its conceivable practical consequences; meaning is tied to the effects of inquiry.',
 @logic_lang, 1, 0, NOW(6), NOW(6));
SET @llg_prag := LAST_INSERT_ID();

UPDATE contents SET school_id = @llg_mod,  updated_at = NOW(6) WHERE id IN (199, 201);
UPDATE contents SET school_id = @llg_cf,   updated_at = NOW(6) WHERE id IN (207, 206, 205);
UPDATE contents SET school_id = @llg_int,  updated_at = NOW(6) WHERE id = 251;
UPDATE contents SET school_id = @llg_prag, updated_at = NOW(6) WHERE id = 250;

-- =====================================================================
-- 11. 因果其余维度；价值 / 快乐 / 美 / 自由认识论
-- =====================================================================

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('因果实在论', 'Causal Realism',
 '因果关系是个别事件之间真实、不可还原的原初形而上学关系。',
 'Causation is a real, irreducible primitive metaphysical relation between particular events.',
 @cause_meta, 1, 0, NOW(6), NOW(6));
SET @cm_real := LAST_INSERT_ID();
UPDATE contents SET school_id = @cm_real, updated_at = NOW(6) WHERE id = 226;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('因果怀疑论', 'Causal Scepticism',
 '经验中只能观察到恒常联结，无法观察到内在必然联系。',
 'Experience shows only constant conjunction, never an inner necessary connection.',
 @cause_epi, 1, 0, NOW(6), NOW(6));
SET @ce_scep := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('因果推断', 'Causal Inference',
 '用有向无环图与因果 Markov 条件等工具从数据中识别因果结构。',
 'Uses tools such as directed acyclic graphs and the causal Markov condition to identify causal structure from data.',
 @cause_epi, 1, 0, NOW(6), NOW(6));
SET @ce_inf := LAST_INSERT_ID();

UPDATE contents SET school_id = @ce_scep, updated_at = NOW(6) WHERE id = 213;
UPDATE contents SET school_id = @ce_inf,  updated_at = NOW(6) WHERE id = 224;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('实证论因果观', 'Positivist View of Causation',
 '因果陈述的认知意义受可证实性原则约束，常还原为规律性说法。',
 'The cognitive meaning of causal statements is constrained by verifiability and often reduced to regularity talk.',
 @cause_lang, 1, 0, NOW(6), NOW(6));
SET @cl_pos := LAST_INSERT_ID();
UPDATE contents SET school_id = @cl_pos, updated_at = NOW(6) WHERE id = 215;

-- 价值
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('错误论', 'Error Theory',
 '普通价值判断声称描述客观价值事实，但此类事实不存在，故相关判断系统为假。',
 'Ordinary value judgements purport to describe objective value facts, but no such facts exist, so the judgements are systematically false.',
 @value_meta, 1, 0, NOW(6), NOW(6));
SET @v_err := LAST_INSERT_ID();
UPDATE contents SET school_id = @v_err, updated_at = NOW(6) WHERE id = 324;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('非自然主义', 'Non-Naturalism',
 '善是简单、不可定义的非自然性质；用自然性质定义善会犯自然主义谬误。',
 'Good is a simple indefinable non-natural property; defining it by natural properties commits the naturalistic fallacy.',
 @value_onto, 1, 0, NOW(6), NOW(6));
SET @v_nn := LAST_INSERT_ID();
UPDATE contents SET school_id = @v_nn, updated_at = NOW(6) WHERE id = 323;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('质料价值伦理学', 'Material Value Ethics',
 '价值是独立于善业的质料先天性质，可通过情感直观被把握，而非仅是形式法则。',
 'Values are material a priori qualities independent of goods, graspable by emotional intuition rather than by formal law alone.',
 @value_epi, 1, 0, NOW(6), NOW(6));
SET @v_mat := LAST_INSERT_ID();
UPDATE contents SET school_id = @v_mat, updated_at = NOW(6) WHERE id = 325;

-- 快乐
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('伊壁鸠鲁主义', 'Epicureanism',
 '快乐是自然的善；区分变动的快乐与静态的快乐，并以去除痛苦为要。',
 'Pleasure is the natural good; distinguishes kinetic from katastematic pleasure and centres on the removal of pain.',
 @pleasure_axio, 1, 0, NOW(6), NOW(6));
SET @p_epi := LAST_INSERT_ID();
UPDATE contents SET school_id = @p_epi, updated_at = NOW(6) WHERE id IN (85, 84);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('消极快乐论', 'Negativity of Pleasure',
 '快乐只是痛苦的暂时消除，本身没有积极内容；根植于意志的匮乏结构。',
 'Pleasure is only the temporary removal of pain and has no positive content; it rests on the will’s structure of lack.',
 @pleasure_meta, 1, 0, NOW(6), NOW(6));
SET @p_neg := LAST_INSERT_ID();
UPDATE contents SET school_id = @p_neg, updated_at = NOW(6) WHERE id = 321;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('完善论快乐观', 'Perfectionist View of Pleasure',
 '快乐不是未完成的生成或运动，而是活动的完满状态，每一瞬间都已完整。',
 'Pleasure is not an incomplete process of becoming but the completion of an activity, already whole in each moment.',
 @pleasure_onto, 1, 0, NOW(6), NOW(6));
SET @p_perf := LAST_INSERT_ID();
UPDATE contents SET school_id = @p_perf, updated_at = NOW(6) WHERE id = 320;

SET @pleasure_epi := (SELECT id FROM schools WHERE name = '认识论' AND parent_id = @pleasure);
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('体验与记忆效用', 'Experienced and Remembered Utility',
 '区分即时体验的快乐与事后记忆的评价；后者常系统偏离前者。',
 'Distinguishes moment-to-moment experienced pleasure from retrospective remembered evaluation, which often systematically misreads the former.',
 @pleasure_epi, 1, 0, NOW(6), NOW(6));
SET @p_util := LAST_INSERT_ID();
UPDATE contents SET school_id = @p_util, updated_at = NOW(6) WHERE id = 322;

-- 美
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('美的型相论', 'Theory of the Form of Beauty',
 '可感之美分有永恒的美本身；爱欲可沿阶梯上升到对美之型相的观照。',
 'Sensible beauties participate in eternal Beauty itself; eros can ascend a ladder to contemplation of the Form of Beauty.',
 @beauty_meta, 1, 0, NOW(6), NOW(6));
SET @be_form := LAST_INSERT_ID();
UPDATE contents SET school_id = @be_form, updated_at = NOW(6) WHERE id = 327;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('鉴赏判断论', 'Theory of Judgements of Taste',
 '美在无利害愉悦与想象力与知性的自由游戏中显现，而非对象的客观属性。',
 'Beauty appears in disinterested pleasure and the free play of imagination and understanding, not as an objective property of the object.',
 @beauty_onto, 1, 0, NOW(6), NOW(6));
SET @be_taste := LAST_INSERT_ID();
UPDATE contents SET school_id = @be_taste, updated_at = NOW(6) WHERE id = 326;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('趣味标准论', 'Standard of Taste',
 '美依赖情感，但真正的评判者在经验中形成可共享的趣味标准。',
 'Beauty depends on sentiment, yet true judges furnish a shareable standard of taste grounded in experience.',
 @beauty_epi, 1, 0, NOW(6), NOW(6));
SET @be_std := LAST_INSERT_ID();
UPDATE contents SET school_id = @be_std, updated_at = NOW(6) WHERE id = 328;

-- 自由 / 认识论
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('先验自由论', 'Transcendental Freedom',
 '理论上无法证明自由，但道德实践必须预设本体界的先验自由。',
 'Freedom cannot be proved theoretically, yet moral practice must presuppose transcendental freedom in the noumenal realm.',
 @freedom_epi, 1, 0, NOW(6), NOW(6));
SET @f_tf := LAST_INSERT_ID();
UPDATE contents SET school_id = @f_tf, updated_at = NOW(6) WHERE id = 20;

-- 存在 / 价值论；知识 / 形而上学（原先各剩 1 张）
SET @being_axio := (SELECT id FROM schools WHERE name = '价值论' AND parent_id = @being);
SET @know_meta  := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @knowledge);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('生命肯定论', 'Affirmation of Life',
 '以永恒轮回的思想实验拷问生命本身是否值得要；肯定此世的痛苦与琐碎，对抗虚无主义。',
 'Uses the thought experiment of eternal recurrence to ask whether life itself is worth wanting; affirms this-worldly pain and trivia against nihilism.',
 @being_axio, 1, 0, NOW(6), NOW(6));
SET @ba_life := LAST_INSERT_ID();
UPDATE contents SET school_id = @ba_life, updated_at = NOW(6) WHERE id = 19;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('绝对知识论', 'Absolute Knowledge',
 '知识不是心灵对世界的外在图画；精神在外化中认出自身，概念、自然与历史是同一次认识的展开。',
 'Knowledge is not an external picture of the world in the mind; spirit recognises itself in its externalisation, and concept, nature and history are one unfolding of cognition.',
 @know_meta, 1, 0, NOW(6), NOW(6));
SET @km_abs := LAST_INSERT_ID();
UPDATE contents SET school_id = @km_abs, updated_at = NOW(6) WHERE id = 6;

-- =====================================================================
-- 12. 翻译表 + 哲学家关联清理
-- =====================================================================

-- 补齐本次及此前子流派缺失的英文翻译
INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT s.id, 'en', s.name_en, s.description_en, NOW(6), NOW(6)
FROM schools s
JOIN schools p ON p.id = s.parent_id
JOIN schools c ON c.id = p.parent_id AND c.parent_id = @philosophy
WHERE s.name_en IS NOT NULL
  AND s.name NOT IN ('本体论','形而上学','认识论','价值论','语言哲学')
  AND NOT EXISTS (
    SELECT 1 FROM schools_translation t
    WHERE t.school_id = s.id AND t.language_code = 'en'
  );

UPDATE schools_translation st
JOIN schools s ON s.id = st.school_id
SET st.description_en = s.description_en, st.updated_at = NOW(6)
WHERE s.id IN (
  @being_onto, @being_meta, @being_epi,
  @know_onto, @know_epi, @know_lang,
  @truth_onto, @truth_meta, @truth_epi, @truth_lang,
  @moral_axio, @moral_meta, @moral_onto, @moral_epi, @moral_lang,
  @hist_onto, @hist_meta, @hist_epi,
  @lang_lang, @logic_meta, @logic_onto, @logic_lang
);

INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id
FROM contents c
JOIN schools s ON s.id = c.school_id
JOIN schools p ON p.id = s.parent_id
JOIN schools concept ON concept.id = p.parent_id AND concept.parent_id = @philosophy
WHERE c.philosopher_id IS NOT NULL
  AND s.name NOT IN ('本体论','形而上学','认识论','价值论','语言哲学')
  AND NOT EXISTS (
    SELECT 1 FROM philosopher_school x
    WHERE x.philosopher_id = c.philosopher_id AND x.school_id = c.school_id
  );

DELETE ps FROM philosopher_school ps
JOIN schools s ON s.id = ps.school_id
JOIN schools concept ON concept.id = s.parent_id AND concept.parent_id = @philosophy
WHERE s.name IN ('本体论','形而上学','认识论','价值论','语言哲学')
  AND NOT EXISTS (
    SELECT 1 FROM contents c
    WHERE c.philosopher_id = ps.philosopher_id AND c.school_id = ps.school_id
  );

COMMIT;
