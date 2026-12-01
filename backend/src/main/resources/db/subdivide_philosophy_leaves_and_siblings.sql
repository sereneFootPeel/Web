-- 1) 哲学概念下：把仍混在同一叶子里的不同立场再拆一层
-- 2) 诠释学、意识形态：把直接挂在上层的卡片分进子流派
-- 3) 社会理论：把挂在「权力与冲突传统」上的卡片落到更细子流派
-- Run: mysql --default-character-set=utf8mb4 -u root -p philosophy_db < subdivide_philosophy_leaves_and_siblings.sql

SET NAMES utf8mb4;
START TRANSACTION;

SET @philosophy := (SELECT id FROM schools WHERE name = '哲学' AND parent_id IS NULL);

-- =====================================================================
-- A. 自由 / 本体论 / 自由意志论 → 更细立场
-- =====================================================================
SET @freedom := (SELECT id FROM schools WHERE name = '自由' AND parent_id = @philosophy);
SET @freedom_onto := (SELECT id FROM schools WHERE name = '本体论' AND parent_id = @freedom);
SET @libert := (SELECT id FROM schools WHERE name = '自由意志论' AND parent_id = @freedom_onto);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('动因因果论', 'Agent Causation',
 '行动者本身作为原因直接引发行为，而非仅作为事件因果链中的一环；常与不相容论的自由意志论结合。',
 'The agent as such causes the action, rather than figuring only as a link in an event-causal chain; often combined with libertarianism.',
 @libert, 1, 0, NOW(6), NOW(6));
SET @fw_agent := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('事件因果自由意志论', 'Event-Causal Libertarianism',
 '自由意志要求真正的替代可能与自我形成行动；不确定性可进入事件因果过程，而不必诉诸特殊的动因因果。',
 'Free will requires genuine alternative possibilities and self-forming actions; indeterminacy may enter event-causal processes without a special agent-causal power.',
 @libert, 1, 0, NOW(6), NOW(6));
SET @fw_event := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('绵延自由论', 'Freedom of Duration',
 '自由属于不可空间化的意识绵延；把时间当作并列瞬间会导致决定论错觉。',
 'Freedom belongs to the non-spatialisable durée of consciousness; treating time as juxtaposed instants yields the illusion of determinism.',
 @libert, 1, 0, NOW(6), NOW(6));
SET @fw_dur := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('后果论证不相容论', 'Consequence-Argument Incompatibilism',
 '若决定论为真，则行为是过去与自然法则的必然后果，行动者无法另做他选，故自由意志与决定论不相容。',
 'If determinism is true, actions are necessary consequences of the past and the laws; agents cannot do otherwise, so free will is incompatible with determinism.',
 @libert, 1, 0, NOW(6), NOW(6));
SET @fw_inc := LAST_INSERT_ID();

UPDATE contents SET school_id = @fw_agent, updated_at = NOW(6) WHERE id = 74;
UPDATE contents SET school_id = @fw_event, updated_at = NOW(6) WHERE id = 17;
UPDATE contents SET school_id = @fw_dur,   updated_at = NOW(6) WHERE id = 71;
UPDATE contents SET school_id = @fw_inc,   updated_at = NOW(6) WHERE id = 70;

UPDATE schools SET
  description = '一种不相容论立场：真正的自由意志存在，因而决定论为假。其下按动因因果、事件因果、绵延与后果论证等路径继续细分。',
  description_en = 'An incompatibilist view: genuine free will exists, so determinism is false. Further paths include agent causation, event-causal libertarianism, duration and the consequence argument.',
  updated_at = NOW(6)
WHERE id = @libert;

-- =====================================================================
-- B. 存在 / 本体论 / 唯物主义、唯名论、二元论
-- =====================================================================
SET @being := (SELECT id FROM schools WHERE name = '存在' AND parent_id = @philosophy);
SET @being_onto := (SELECT id FROM schools WHERE name = '本体论' AND parent_id = @being);
SET @mat := (SELECT id FROM schools WHERE name = '唯物主义' AND parent_id = @being_onto);
SET @nom := (SELECT id FROM schools WHERE name = '唯名论' AND parent_id = @being_onto);
SET @dual := (SELECT id FROM schools WHERE name = '二元论' AND parent_id = @being_onto);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('原子论', 'Atomism',
 '万物由原子与虚空构成；宏观性质由原子的形状、运动与结合来解释。',
 'Everything is atoms and void; macroscopic properties are explained by the shape, motion and combination of atoms.',
 @mat, 1, 0, NOW(6), NOW(6));
SET @mat_atom := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('机械唯物主义', 'Mechanical Materialism',
 '物质是唯一实体，世界如机器般遵循机械因果；心灵现象可还原为物体运动。',
 'Matter is the only substance; the world is a machine under mechanical causation, and mental phenomena reduce to bodily motion.',
 @mat, 1, 0, NOW(6), NOW(6));
SET @mat_mech := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史唯物主义', 'Historical Materialism',
 '社会存在决定社会意识；基本实在是生产与生产关系，而非独立的意识实体。',
 'Social being determines consciousness; what is basic is production and relations of production, not a freestanding mental substance.',
 @mat, 1, 0, NOW(6), NOW(6));
SET @mat_hist := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('科学实在论式唯物论', 'Scientific Materialism',
 '物质世界不依赖意识而存在；物理对象与事实独立于心灵，并可进入逻辑与科学分析。',
 'The material world exists independently of mind; physical objects and facts are mind-independent and open to logical and scientific analysis.',
 @mat, 1, 0, NOW(6), NOW(6));
SET @mat_sci := LAST_INSERT_ID();

UPDATE contents SET school_id = @mat_atom, updated_at = NOW(6) WHERE id IN (87, 88);
UPDATE contents SET school_id = @mat_mech, updated_at = NOW(6) WHERE id = 90;
UPDATE contents SET school_id = @mat_hist, updated_at = NOW(6) WHERE id = 148;
UPDATE contents SET school_id = @mat_sci,  updated_at = NOW(6) WHERE id = 92;

UPDATE schools SET
  description = '最终实在是物质或其运动与关系。其下按原子论、机械唯物主义、历史唯物主义等继续细分。',
  description_en = 'Ultimate reality is matter or its motions and relations. Further schools include atomism, mechanical materialism and historical materialism.',
  updated_at = NOW(6)
WHERE id = @mat;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('概念论', 'Conceptualism',
 '共相既非独立实体，亦非纯声音；它们是心灵中有客观根基的概念，用于指称众多个体。',
 'Universals are neither independent entities nor mere utterances; they are concepts in the mind with an objective basis for referring to many individuals.',
 @nom, 1, 0, NOW(6), NOW(6));
SET @nom_conc := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('极端唯名论', 'Extreme Nominalism',
 '只有个别事物存在；共相是名称、符号或对个体的约定归类，不对应共同本质。',
 'Only individuals exist; universals are names, signs or conventional groupings of individuals, with no shared essence.',
 @nom, 1, 0, NOW(6), NOW(6));
SET @nom_ext := LAST_INSERT_ID();

UPDATE contents SET school_id = @nom_conc, updated_at = NOW(6) WHERE id = 208;
UPDATE contents SET school_id = @nom_ext,  updated_at = NOW(6) WHERE id IN (121, 117, 115);

UPDATE schools SET
  description = '真正存在的只有个别事物；共相主要是名称或心灵产物。其下区分概念论与极端唯名论。',
  description_en = 'Only individuals truly exist; universals are chiefly names or products of mind. Further schools distinguish conceptualism from extreme nominalism.',
  updated_at = NOW(6)
WHERE id = @nom;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('心物二元论', 'Mind–Body Dualism',
 '心灵与物质是两类不可还原的实体或过程，其间可有因果互动。',
 'Mind and matter are mutually irreducible substances or processes, possibly causally interacting.',
 @dual, 1, 0, NOW(6), NOW(6));
SET @dual_mb := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('两个世界二元论', 'Two-World Dualism',
 '可感世界与可知（理念）世界、灵魂与身体等成对区分，构成层级化的实在结构。',
 'Paired distinctions such as sensible vs intelligible (Forms) worlds and soul vs body structure a hierarchical reality.',
 @dual, 1, 0, NOW(6), NOW(6));
SET @dual_tw := LAST_INSERT_ID();

UPDATE contents SET school_id = @dual_mb, updated_at = NOW(6) WHERE id IN (113, 108, 79);
UPDATE contents SET school_id = @dual_tw, updated_at = NOW(6) WHERE id = 114;

UPDATE schools SET
  description = '心灵与物质（或可知与可感世界）不可互相还原。其下区分心物二元论与两个世界二元论。',
  description_en = 'Mind and matter (or intelligible and sensible worlds) are mutually irreducible. Further schools distinguish mind–body dualism from two-world dualism.',
  updated_at = NOW(6)
WHERE id = @dual;

-- 观念论 → 非物质论 / 现象主义
SET @ideal := (SELECT id FROM schools WHERE name = '观念论' AND parent_id = @being_onto);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('非物质论', 'Immaterialism',
 '存在即被感知；所谓物质对象是观念的集合，不存在独立于心灵的物质实体。',
 'To be is to be perceived; so-called material objects are collections of ideas, with no mind-independent material substance.',
 @ideal, 1, 0, NOW(6), NOW(6));
SET @imm := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('现象主义', 'Phenomenalism',
 '物理对象可还原为实际或可能的感觉材料；在承认知觉来源的前提下说明客观性。',
 'Physical objects reduce to actual or possible sense-data; objectivity is explained while taking perception as the source of knowledge.',
 @ideal, 1, 0, NOW(6), NOW(6));
SET @phen := LAST_INSERT_ID();

UPDATE contents SET school_id = @imm,  updated_at = NOW(6) WHERE id = 257;
UPDATE contents SET school_id = @phen, updated_at = NOW(6) WHERE id = 261;

UPDATE schools SET
  description = '存在根本上依赖于心灵或知觉。其下区分贝克莱式非物质论与密尔式现象主义。',
  description_en = 'Existence depends ultimately on mind or perception. Further schools distinguish Berkeleyan immaterialism from Millian phenomenalism.',
  updated_at = NOW(6)
WHERE id = @ideal;

-- =====================================================================
-- C. 历史 / 形而上学 / 历史目的论
-- =====================================================================
SET @history := (SELECT id FROM schools WHERE name = '历史' AND parent_id = @philosophy);
SET @hist_meta := (SELECT id FROM schools WHERE name = '形而上学' AND parent_id = @history);
SET @hist_tel := (SELECT id FROM schools WHERE name = '历史目的论' AND parent_id = @hist_meta);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史理性主义', 'Historical Rationalism',
 '历史进程具有合乎理性的统一方向，如自由意识的进展或自然的隐秘计划。',
 'History has a unified rational direction, such as the progress of freedom’s consciousness or nature’s hidden plan.',
 @hist_tel, 1, 0, NOW(6), NOW(6));
SET @ht_rat := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('历史终结论', 'End-of-History Thesis',
 '某种制度或原则已使历史的原则性任务完成；事件仍发生，但不再需要全新的历史原则。',
 'A form of life or principle has completed history’s principled task; events continue, but no wholly new historical principle is required.',
 @hist_tel, 1, 0, NOW(6), NOW(6));
SET @ht_end := LAST_INSERT_ID();

UPDATE contents SET school_id = @ht_rat, updated_at = NOW(6) WHERE id IN (238, 232);
UPDATE contents SET school_id = @ht_end, updated_at = NOW(6) WHERE id IN (234, 233);

UPDATE schools SET
  description = '历史有方向：自由意识的进展、理性的隐秘计划或某种制度形态的完成。其下区分历史理性主义与历史终结论。',
  description_en = 'History has a direction: progress of freedom, a hidden plan of reason, or completion of a form of life. Further schools distinguish historical rationalism from the end-of-history thesis.',
  updated_at = NOW(6)
WHERE id = @hist_tel;

-- =====================================================================
-- D. 诠释学（顶层）
-- =====================================================================
SET @herm := (SELECT id FROM schools WHERE name = '诠释学' AND parent_id IS NULL);

UPDATE schools SET
  description = '关于理解如何可能、文本与传统如何被解释的理论。其下按方法论诠释学、存在论诠释学与批判诠释学继续分类。',
  description_en = 'Theories of how understanding is possible and how texts and tradition are interpreted. Further schools include methodological, ontological and critical hermeneutics.',
  updated_at = NOW(6)
WHERE id = @herm;

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('方法论诠释学', 'Methodological Hermeneutics',
 '理解是可系统化的认知或重构活动，目标是避免误解、把握作者或精神客观化物的意义。',
 'Understanding is a systematizable cognitive or reconstructive activity aimed at avoiding misunderstanding and grasping the meaning of an author or objectivation of spirit.',
 @herm, 1, 0, NOW(6), NOW(6));
SET @h_meth := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('存在论诠释学', 'Ontological Hermeneutics',
 '理解是此在的基本存在方式或历史性的视域融合，而非偶尔使用的解释技巧。',
 'Understanding is a basic mode of Dasein’s being or a historical fusion of horizons, not an occasional interpretive technique.',
 @herm, 1, 0, NOW(6), NOW(6));
SET @h_ont := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('批判诠释学', 'Critical Hermeneutics',
 '理解嵌在交往与权力之中，诠释学须能揭示并批判被扭曲的交往与意识形态。',
 'Understanding is embedded in communication and power; hermeneutics must expose and criticise distorted communication and ideology.',
 @herm, 1, 0, NOW(6), NOW(6));
SET @h_crit := LAST_INSERT_ID();

UPDATE contents SET school_id = @h_meth, updated_at = NOW(6) WHERE id IN (141, 145);
UPDATE contents SET school_id = @h_ont,  updated_at = NOW(6) WHERE id IN (142, 143);
UPDATE contents SET school_id = @h_crit, updated_at = NOW(6) WHERE id = 144;

-- =====================================================================
-- E. 意识形态
-- =====================================================================
SET @ideo := (SELECT id FROM schools WHERE name = '意识形态' AND parent_id IS NULL);
SET @dem := (SELECT id FROM schools WHERE name = '民主主义' AND parent_id = @ideo);
SET @rep := (SELECT id FROM schools WHERE name = '共和主义' AND parent_id = @ideo);
SET @auth := (SELECT id FROM schools WHERE name = '威权主义' AND parent_id = @ideo);
SET @lib := (SELECT id FROM schools WHERE name = '自由主义' AND parent_id = @ideo);

-- 民主主义
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('审议民主', 'Deliberative Democracy',
 '民主的合法性来自不受强制的理性交往与论证共识，而非单纯多数投票。',
 'Democratic legitimacy comes from uncoerced rational discourse and argumentative consensus, not from majority voting alone.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_del := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('代议民主与制衡', 'Representative Democracy and Checks',
 '直接民主易致多数暴政；应以代议、联邦与权力分立约束派系与权力。',
 'Direct democracy risks majority tyranny; representation, federalism and separation of powers constrain factions and power.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_rep := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('多头政体论', 'Polyarchy',
 '现实民主是多头政体：竞争的精英与多元参与的近似民主，而非理想类型。',
 'Actually existing democracy is polyarchy: competitive elites and plural participation as an approximation, not an ideal type.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_poly := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('人民主权论', 'Popular Sovereignty',
 '主权属于全体人民及其公意，不可转让、不可分割；政府只是执行机关。',
 'Sovereignty belongs to the people and the general will; it is inalienable and indivisible, and government is only an executive.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_pop := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('契约自由民主', 'Contractual Liberal Democracy',
 '自然权利与社会契约为政府设限；合法政治秩序保护生命、自由与财产。',
 'Natural rights and the social contract limit government; a legitimate order protects life, liberty and property.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_cont := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('自由民主终结论', 'Liberal-Democratic End of History',
 '自由民主制被视为意识形态竞争的终点形态，不再有更具吸引力的替代政体。',
 'Liberal democracy is treated as the end-point of ideological rivalry, with no more attractive alternative regime.',
 @dem, 1, 0, NOW(6), NOW(6));
SET @d_end := LAST_INSERT_ID();

UPDATE contents SET school_id = @d_del,  updated_at = NOW(6) WHERE id = 66;
UPDATE contents SET school_id = @d_rep,  updated_at = NOW(6) WHERE id = 65;
UPDATE contents SET school_id = @d_poly, updated_at = NOW(6) WHERE id = 64;
UPDATE contents SET school_id = @d_end,  updated_at = NOW(6) WHERE id = 43;
UPDATE contents SET school_id = @d_cont, updated_at = NOW(6) WHERE id = 36;
UPDATE contents SET school_id = @d_pop,  updated_at = NOW(6) WHERE id = 35;

-- 共和主义
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('古典共和主义', 'Classical Republicanism',
 '混合政体、公共自由与财产结构；以制度安排稳定共和，而不单靠个人德性。',
 'Mixed constitution, public liberty and property structure; institutions stabilise the republic rather than virtue alone.',
 @rep, 1, 0, NOW(6), NOW(6));
SET @r_class := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('公民人文共和主义', 'Civic-Humanist Republicanism',
 '强调公民德性、武装与反腐化；共和的存续依赖积极公民与制度轮替。',
 'Stresses civic virtue, arms and anti-corruption; the republic survives through active citizenship and institutional rotation.',
 @rep, 1, 0, NOW(6), NOW(6));
SET @r_civic := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('混合政体论', 'Mixed Constitution Theory',
 '理想政体融合君主制、贵族制与民主制的优点，以防堕落为僭主、寡头或暴民政治。',
 'The ideal regime mixes monarchy, aristocracy and democracy to avert degeneration into tyranny, oligarchy or mob rule.',
 @rep, 1, 0, NOW(6), NOW(6));
SET @r_mix := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('公意共和主义', 'General-Will Republicanism',
 '主权在民且体现为公意；政府受委托执行，人民主权不可代表。',
 'Sovereignty resides in the people as the general will; government is a commission, and popular sovereignty cannot be represented.',
 @rep, 1, 0, NOW(6), NOW(6));
SET @r_gw := LAST_INSERT_ID();

UPDATE contents SET school_id = @r_class, updated_at = NOW(6) WHERE id = 83;
UPDATE contents SET school_id = @r_mix,   updated_at = NOW(6) WHERE id IN (82, 81);
UPDATE contents SET school_id = @r_gw,    updated_at = NOW(6) WHERE id = 38;
UPDATE contents SET school_id = @r_civic, updated_at = NOW(6) WHERE id = 37;

-- 威权主义
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('绝对主权论', 'Absolute Sovereignty',
 '为结束自然状态的战争，须把权利让渡给不可分割的绝对主权者。',
 'To end the war of the state of nature, rights must be transferred to an indivisible absolute sovereign.',
 @auth, 1, 0, NOW(6), NOW(6));
SET @a_abs := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('国家至上论', 'Statism',
 '国家是伦理生活的最高形式，个人自由只能在国家框架内实现。',
 'The state is the highest form of ethical life; individual freedom is realised only within the state’s framework.',
 @auth, 1, 0, NOW(6), NOW(6));
SET @a_state := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('权术现实主义', 'Realist Power Politics',
 '政治以权力获取与维持为轴心，依据人性之实然而非道德应然来设计策略。',
 'Politics centres on acquiring and keeping power, designing strategy from human nature as it is rather than as it ought to be.',
 @auth, 1, 0, NOW(6), NOW(6));
SET @a_real := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('哲学王统治', 'Rule of Philosopher-Kings',
 '由具备真知的哲学家统治，城邦按理性、勇气与欲望分成严格等级。',
 'Philosophers who know the Good rule; the city is strictly stratified by reason, spirit and appetite.',
 @auth, 1, 0, NOW(6), NOW(6));
SET @a_pk := LAST_INSERT_ID();

UPDATE contents SET school_id = @a_abs,   updated_at = NOW(6) WHERE id = 42;
UPDATE contents SET school_id = @a_state, updated_at = NOW(6) WHERE id = 41;
UPDATE contents SET school_id = @a_real,  updated_at = NOW(6) WHERE id = 40;
UPDATE contents SET school_id = @a_pk,    updated_at = NOW(6) WHERE id = 39;

-- 自由主义
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('伤害原则自由主义', 'Harm-Principle Liberalism',
 '社会干涉个人自由的唯一正当目的是防止伤害他人；个人在只关自身的事务上是主权者。',
 'The only justified ground for interfering with individual liberty is to prevent harm to others; over oneself, the individual is sovereign.',
 @lib, 1, 0, NOW(6), NOW(6));
SET @l_harm := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('政治自由主义', 'Political Liberalism',
 '在多元社会中，自由平等公民可就政治正义达成重叠共识，而不必共享整全性学说。',
 'In a pluralistic society, free and equal citizens can reach an overlapping consensus on political justice without sharing a comprehensive doctrine.',
 @lib, 1, 0, NOW(6), NOW(6));
SET @l_pol := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('启蒙自由主义', 'Enlightenment Liberalism',
 '以言论与思想自由为核心，主张通过公开辩论逼近真理并限制宗教与政治迫害。',
 'Centres on freedom of speech and thought, holding that open debate approaches truth and curbs religious and political persecution.',
 @lib, 1, 0, NOW(6), NOW(6));
SET @l_enl := LAST_INSERT_ID();

UPDATE contents SET school_id = @l_harm, updated_at = NOW(6) WHERE id = 336;
UPDATE contents SET school_id = @l_pol,  updated_at = NOW(6) WHERE id = 63;
UPDATE contents SET school_id = @l_enl,  updated_at = NOW(6) WHERE id = 48;

-- =====================================================================
-- F. 社会理论：权力与冲突传统上的直接卡片
-- =====================================================================
SET @soc := (SELECT id FROM schools WHERE name = '社会理论' AND parent_id IS NULL);
SET @power := (SELECT id FROM schools WHERE name = '权力与冲突传统' AND parent_id = @soc);

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('阶级国家论', 'Class Theory of the State',
 '国家是统治阶级管理共同事务的机构；形式平等不能消除基于所有制的剥削。',
 'The state is the committee for managing the common affairs of the ruling class; formal equality does not abolish exploitation rooted in property.',
 @power, 1, 0, NOW(6), NOW(6));
SET @p_class := LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('精英循环论', 'Circulation of Elites',
 '任何制度下皆由少数精英统治；民主只改变精英更替方式，不取消精英统治本身。',
 'Under any regime a minority elite rules; democracy changes how elites circulate, not elite rule as such.',
 @power, 1, 0, NOW(6), NOW(6));
SET @p_elite := LAST_INSERT_ID();

UPDATE contents SET school_id = @p_class, updated_at = NOW(6) WHERE id = 149;
UPDATE contents SET school_id = @p_elite, updated_at = NOW(6) WHERE id = 46;

-- 韦伯主义上的总述卡落到古典韦伯主义（与新韦伯主义并列）
SET @weberism := (SELECT id FROM schools WHERE name = '韦伯主义' AND parent_id = @power);
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at) VALUES
('古典韦伯主义', 'Classical Weberianism',
 '以理解社会学、理性化、支配与合法性、科层制及宗教伦理与经济行为关联为核心的韦伯分析框架。',
 'The Weberian framework centred on interpretive sociology, rationalisation, domination and legitimacy, bureaucracy, and the link between religious ethics and economic action.',
 @weberism, 1, 0, NOW(6), NOW(6));
SET @weber_class := LAST_INSERT_ID();
UPDATE contents SET school_id = @weber_class, updated_at = NOW(6) WHERE id = 124;

-- =====================================================================
-- G. 翻译与哲学家关联
-- =====================================================================
INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT s.id, 'en', s.name_en, s.description_en, NOW(6), NOW(6)
FROM schools s
WHERE s.name_en IS NOT NULL
  AND s.id >= @fw_agent
  AND NOT EXISTS (
    SELECT 1 FROM schools_translation t
    WHERE t.school_id = s.id AND t.language_code = 'en'
  );

UPDATE schools_translation st
JOIN schools s ON s.id = st.school_id
SET st.description_en = s.description_en, st.updated_at = NOW(6)
WHERE s.id IN (@libert, @mat, @nom, @dual, @hist_tel, @herm);

INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id
FROM contents c
WHERE c.philosopher_id IS NOT NULL
  AND c.school_id >= @fw_agent
  AND NOT EXISTS (
    SELECT 1 FROM philosopher_school x
    WHERE x.philosopher_id = c.philosopher_id AND x.school_id = c.school_id
  );

-- 清掉已无直接内容的旧叶子关联
DELETE ps FROM philosopher_school ps
WHERE ps.school_id IN (@libert, @mat, @nom, @dual, @hist_tel, @herm, @dem, @rep, @auth, @lib, @power)
AND NOT EXISTS (
  SELECT 1 FROM contents c
  WHERE c.philosopher_id = ps.philosopher_id AND c.school_id = ps.school_id
);

COMMIT;
