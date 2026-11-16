-- Refine school taxonomy and content cards (run after reclassify_concept_cards.sql).
-- One-shot migration: ids refer to the state produced by the previous scripts.
-- Run with: mysql --default-character-set=utf8mb4 philosophy_db < refine_schools_and_cards.sql

SET NAMES utf8mb4;
START TRANSACTION;

-- =====================================================================
-- A. Economics: flatten "pro-market / interventionist / institutional"
--    buckets into lineage-based schools directly under 经济学流派 (149)
-- =====================================================================

UPDATE schools SET name = '古典经济学', name_en = 'Classical Economics',
       description = REPLACE(description, '古典主义经济学', '古典经济学'), updated_at = NOW(6)
 WHERE id = 32;
UPDATE schools_translation SET name_en = 'Classical Economics', updated_at = NOW(6) WHERE school_id = 32;

UPDATE schools SET name = '新古典经济学', parent_id = 149,
       description = REPLACE(description, '新古典主义经济学', '新古典经济学'), updated_at = NOW(6)
 WHERE id = 12;

UPDATE schools SET name = '奥地利学派', name_en = 'Austrian School', parent_id = 149,
       description = REPLACE(description, '奥地利经济学派', '奥地利学派'), updated_at = NOW(6)
 WHERE id = 25;
UPDATE schools_translation SET name_en = 'Austrian School', updated_at = NOW(6) WHERE school_id = 25;

UPDATE schools SET parent_id = 149, updated_at = NOW(6) WHERE id IN (11, 155, 157, 158, 167, 69, 163, 164, 165, 71);
UPDATE schools SET parent_id = 12,  updated_at = NOW(6) WHERE id = 161;
UPDATE schools SET parent_id = 155, updated_at = NOW(6) WHERE id = 166;

-- New economics schools
INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('新古典增长理论', 'Neoclassical Growth Theory',
'以索洛—斯旺模型和拉姆齐—卡斯—库普曼斯模型为代表，用总量生产函数、资本积累和外生技术进步解释长期经济增长。由于资本的边际报酬递减，经济会收敛到稳态，储蓄率等参数只影响稳态时的人均收入水平，而人均收入的持续增长最终只能来自技术进步。',
'Represented by the Solow–Swan model and the Ramsey–Cass–Koopmans model, this approach explains long-run growth with an aggregate production function, capital accumulation and exogenous technical progress. Because the marginal product of capital diminishes, the economy converges to a steady state; parameters such as the saving rate affect only the steady-state level of income per head, while sustained growth in income per head can come only from technical progress.',
12, 1, 0, NOW(6), NOW(6));
SET @s_growth = LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('内生增长理论', 'Endogenous Growth Theory',
'二十世纪八十年代后兴起，试图把技术进步本身解释为经济内部决策的结果。知识和人力资本具有非竞争性与外溢性，研发、教育和干中学可以抵消资本报酬递减，因此长期增长率取决于储蓄、研发投入、市场规模以及制度与政策。',
'Emerging in the 1980s, endogenous growth theory explains technical progress itself as the outcome of decisions made within the economy. Knowledge and human capital are non-rival and generate spillovers, so research, education and learning by doing can offset diminishing returns to capital; the long-run growth rate therefore depends on saving, R&D effort, market size, and institutions and policy.',
@s_growth, 1, 0, NOW(6), NOW(6));
SET @s_endo = LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('结构主义发展经济学', 'Structuralist Development Economics',
'二十世纪四五十年代兴起，认为发展中经济存在二元结构、市场缺失和各种刚性，不能单靠价格机制自动完成转型。它关注剩余劳动力转移、大推进与平衡或不平衡增长、贸易条件恶化和进口替代工业化，主张国家在资本积累与工业化中发挥主动作用。',
'Emerging in the 1940s and 1950s, structuralism holds that developing economies are marked by dualism, missing markets and rigidities, so the price mechanism alone cannot carry out their transformation. It studies the transfer of surplus labour, the big push and balanced or unbalanced growth, declining terms of trade and import-substituting industrialisation, and assigns the state an active role in capital accumulation and industrialisation.',
71, 1, 0, NOW(6), NOW(6));
SET @s_struct = LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('新古典政治经济学', 'Neoclassical Political Economy',
'二十世纪七八十年代兴起，用新古典价格理论和公共选择方法分析发展中国家的政策扭曲。它认为贸易保护、价格管制和许可证制度会制造寻租空间并浪费资源，政府失灵可能比市场失灵更严重，因此主张贸易自由化、价格改革和宏观稳定。',
'Emerging in the 1970s and 1980s, neoclassical political economy applies price theory and public choice to policy distortions in developing countries. It argues that protection, price controls and licensing create rents and waste resources, that government failure can be worse than market failure, and it therefore favours trade liberalisation, price reform and macroeconomic stabilisation.',
71, 1, 0, NOW(6), NOW(6));
SET @s_npe = LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('实验发展经济学', 'Experimental Development Economics',
'以随机对照试验和田野实验为主要方法，把宏大的发展问题拆解为可以检验的具体干预，评估教育、健康、小额信贷和转移支付等项目的因果效应，并研究贫困陷阱、行为偏差和政策执行等微观机制。',
'Using randomised controlled trials and field experiments, this approach breaks large development questions into concrete, testable interventions, estimates the causal effects of programmes in education, health, microcredit and cash transfers, and studies micro-level mechanisms such as poverty traps, behavioural biases and policy implementation.',
71, 1, 0, NOW(6), NOW(6));
SET @s_exp = LAST_INSERT_ID();

INSERT INTO schools (name, name_en, description, description_en, parent_id, user_id, like_count, created_at, updated_at)
VALUES ('新结构经济学', 'New Structural Economics',
'以要素禀赋结构为分析起点，认为产业和技术结构内生于禀赋，经济发展应当遵循比较优势。在此基础上，有效的市场负责形成反映要素相对稀缺性的价格，有为的政府负责解决产业升级中的外部性与协调问题。',
'Taking the factor-endowment structure as its starting point, New Structural Economics holds that industrial and technological structure is endogenous to endowments and that development should follow comparative advantage. An efficient market forms prices that reflect relative factor scarcity, while a facilitating state addresses the externality and coordination problems involved in industrial upgrading.',
71, 1, 0, NOW(6), NOW(6));
SET @s_nse = LAST_INSERT_ID();

INSERT INTO schools_translation (school_id, language_code, name_en, description_en, created_at, updated_at)
SELECT id, 'en', name_en, description_en, NOW(6), NOW(6)
  FROM schools WHERE id IN (@s_growth, @s_endo, @s_struct, @s_npe, @s_exp, @s_nse);

-- Economics card moves
UPDATE contents SET school_id = 25        WHERE id = 305;
UPDATE contents SET school_id = 12        WHERE id IN (306, 307);
UPDATE contents SET school_id = @s_growth WHERE id IN (9, 10, 11, 12);
UPDATE contents SET school_id = @s_endo   WHERE id IN (167, 169);
UPDATE contents SET school_id = 161       WHERE id IN (284, 285, 47);
UPDATE contents SET school_id = 13        WHERE id = 13;
UPDATE contents SET school_id = 162       WHERE id IN (282, 283);
UPDATE contents SET school_id = 157       WHERE id = 57;
UPDATE contents SET school_id = @s_struct WHERE id IN (161, 162, 163, 164, 165, 166, 173, 174);
UPDATE contents SET school_id = @s_npe    WHERE id = 168;
UPDATE contents SET school_id = @s_exp    WHERE id IN (171, 172);
UPDATE contents SET school_id = @s_nse    WHERE id = 176;

-- =====================================================================
-- B. Philosophy card moves (card -> concept/dimension)
-- =====================================================================

UPDATE contents SET school_id = 270 WHERE id = 248;
UPDATE contents SET school_id = 271 WHERE id = 252;
UPDATE contents SET school_id = 273 WHERE id IN (251, 206);
UPDATE contents SET school_id = 245 WHERE id IN (52, 257, 261, 202);
UPDATE contents SET school_id = 244 WHERE id IN (203, 204);
UPDATE contents SET school_id = 257 WHERE id = 51;
UPDATE contents SET school_id = 267 WHERE id = 54;
UPDATE contents SET school_id = 275 WHERE id IN (104, 22, 97, 98);
UPDATE contents SET school_id = 258 WHERE id IN (119, 189, 190);
UPDATE contents SET school_id = 237 WHERE id = 239;
UPDATE contents SET school_id = 254 WHERE id = 186;
UPDATE contents SET school_id = 240 WHERE id = 220;

-- =====================================================================
-- C. Delete duplicated / superseded cards
-- =====================================================================

DELETE FROM contents_translation WHERE content_id IN (246, 195, 241, 227, 59, 236, 99, 27, 89, 192, 60, 2, 225, 255, 49, 14, 308, 296);
DELETE FROM contents             WHERE id         IN (246, 195, 241, 227, 59, 236, 99, 27, 89, 192, 60, 2, 225, 255, 49, 14, 308, 296);

-- Remove the emptied economics buckets
DELETE FROM philosopher_school  WHERE school_id IN (152, 24, 153, 154, 168);
DELETE FROM schools_translation WHERE school_id IN (152, 24, 153, 154, 168);
DELETE FROM schools WHERE id IN (24);
DELETE FROM schools WHERE id IN (152, 153, 154, 168);

-- =====================================================================
-- E. Philosophers: merge duplicates, fix data, add missing people
-- =====================================================================

-- Ramsey 13 -> 154
UPDATE contents SET philosopher_id = 154 WHERE philosopher_id = 13;
-- Herder 155 -> 40
UPDATE contents SET philosopher_id = 40  WHERE philosopher_id = 155;
-- Popper 159 -> 35
UPDATE contents SET philosopher_id = 35  WHERE philosopher_id = 159;
-- Veblen 101 -> 189
UPDATE contents SET philosopher_id = 189 WHERE philosopher_id = 101;
-- Skocpol 205 -> 79 (keep the more concrete biography of 205)
UPDATE philosophers p79 JOIN philosophers p205 ON p205.id = 205
   SET p79.biography = p205.biography, p79.bio_en = p205.bio_en, p79.updated_at = NOW(6)
 WHERE p79.id = 79;
UPDATE philosophers_translation t79 JOIN philosophers_translation t205
    ON t205.philosopher_id = 205 AND t205.language_code = 'en'
   SET t79.biography_en = t205.biography_en, t79.updated_at = NOW(6)
 WHERE t79.philosopher_id = 79 AND t79.language_code = 'en';
UPDATE contents SET philosopher_id = 79  WHERE philosopher_id = 205;

DELETE FROM philosopher_school       WHERE philosopher_id IN (13, 155, 159, 101, 205);
DELETE FROM philosophers_translation WHERE philosopher_id IN (13, 155, 159, 101, 205);
DELETE FROM philosophers             WHERE id             IN (13, 155, 159, 101, 205);

UPDATE philosophers SET birth_year = 18781221, death_year = 19560213, updated_at = NOW(6) WHERE id = 161;
UPDATE philosophers SET name_en = 'John Leslie Mackie', updated_at = NOW(6) WHERE id = 140;
UPDATE philosophers SET name_en = 'Rudolf Carnap', name = '鲁道夫·卡尔纳普', updated_at = NOW(6) WHERE id = 167;
UPDATE philosophers_translation SET name_en = 'Rudolf Carnap', updated_at = NOW(6) WHERE philosopher_id = 167;
UPDATE philosophers SET birth_year = NULL, updated_at = NOW(6) WHERE id = 139 AND birth_year = 19990001;

-- New philosophers
SET @bio = '布兰沙德 1892 年 8 月 27 日生于美国俄亥俄州弗里蒙特，父亲是公理会牧师，他幼年丧母，在祖母的照料下长大。他在密歇根大学读本科，1913 年获罗德奖学金前往牛津大学默顿学院学习，在那里接触到英国观念论传统。第一次世界大战期间他曾服役，之后在哥伦比亚大学获硕士学位，1921 年在哈佛大学获博士学位。他先后任教于密歇根大学和斯沃斯莫尔学院，1945 年起执教耶鲁大学，曾任哲学系主任，1961 年退休。1952—1953 年他在圣安德鲁斯大学主讲吉福德讲座。1987 年 11 月 19 日，他在康涅狄格州纽黑文去世。';
SET @bio_en = 'Blanshard was born on 27 August 1892 in Fremont, Ohio, the son of a Congregationalist minister; his mother died when he was young and he was raised largely by his grandmother. He studied at the University of Michigan and in 1913 went to Merton College, Oxford, as a Rhodes Scholar, where he came into contact with the British idealist tradition. After military service in the First World War he took an MA at Columbia and, in 1921, a PhD at Harvard. He taught at Michigan and at Swarthmore College, joined Yale in 1945, chaired its philosophy department and retired in 1961. He gave the Gifford Lectures at St Andrews in 1952–1953. He died in New Haven, Connecticut, on 19 November 1987.';
INSERT INTO philosophers (name, name_en, biography, bio_en, birth_year, death_year, like_count, user_id, created_at, updated_at)
VALUES ('布兰德·布兰沙德', 'Brand Blanshard', @bio, @bio_en, 18920827, 19871119, 0, 1, NOW(6), NOW(6));
SET @p_blanshard = LAST_INSERT_ID();
INSERT INTO philosophers_translation (philosopher_id, language_code, name_en, biography_en, created_at, updated_at)
VALUES (@p_blanshard, 'en', 'Brand Blanshard', @bio_en, NOW(6), NOW(6));

SET @bio = '舍勒 1874 年 4 月 22 日生于德国慕尼黑，父亲是新教徒，母亲出身犹太家庭。他先后在慕尼黑、柏林等地求学，1897 年在耶拿大学获博士学位，1899 年取得任教资格并在耶拿任编外讲师。1907 年起他转到慕尼黑大学任教，与慕尼黑和哥廷根的现象学圈子来往密切。1910 年因私人生活引起的风波失去教职，此后以独立学者身份在哥廷根和柏林写作和讲学。1919 年他受聘为科隆大学哲学与社会学教授，1928 年接受法兰克福大学的聘请，同年 5 月 19 日在法兰克福因心脏病去世。';
SET @bio_en = 'Scheler was born in Munich on 22 April 1874 to a Protestant father and a mother from a Jewish family. He studied in Munich and Berlin, received his doctorate at Jena in 1897 and his habilitation there in 1899, and taught at Jena as a Privatdozent. In 1907 he moved to the University of Munich and became closely associated with the phenomenological circles in Munich and Göttingen. In 1910 a scandal concerning his private life cost him his teaching licence, and he then worked as an independent scholar in Göttingen and Berlin. In 1919 he became professor of philosophy and sociology at the University of Cologne. He accepted a chair at Frankfurt in 1928 and died there of a heart attack on 19 May of that year.';
INSERT INTO philosophers (name, name_en, biography, bio_en, birth_year, death_year, like_count, user_id, created_at, updated_at)
VALUES ('马克斯·舍勒', 'Max Scheler', @bio, @bio_en, 18740422, 19280519, 0, 1, NOW(6), NOW(6));
SET @p_scheler = LAST_INSERT_ID();
INSERT INTO philosophers_translation (philosopher_id, language_code, name_en, biography_en, created_at, updated_at)
VALUES (@p_scheler, 'en', 'Max Scheler', @bio_en, NOW(6), NOW(6));

SET @bio = '盖梯尔 1927 年 10 月 31 日生于美国马里兰州巴尔的摩，在约翰斯·霍普金斯大学读本科，之后在康奈尔大学攻读哲学并获博士学位。1957 年起他任教于底特律的韦恩州立大学，1963 年在《分析》杂志上发表了只有三页的论文《得到辩护的真信念是知识吗？》。1967 年他转到马萨诸塞大学阿默斯特分校任教，直至退休，此后几乎没有再发表论文，主要从事教学。2021 年 3 月 23 日，他在马萨诸塞州阿默斯特去世。';
SET @bio_en = 'Gettier was born in Baltimore, Maryland, on 31 October 1927. He studied at Johns Hopkins University and then took a PhD in philosophy at Cornell. From 1957 he taught at Wayne State University in Detroit, and in 1963 he published the three-page paper “Is Justified True Belief Knowledge?” in Analysis. In 1967 he moved to the University of Massachusetts Amherst, where he taught until his retirement, publishing almost nothing further and devoting himself mainly to teaching. He died in Amherst, Massachusetts, on 23 March 2021.';
INSERT INTO philosophers (name, name_en, biography, bio_en, birth_year, death_year, like_count, user_id, created_at, updated_at)
VALUES ('埃德蒙·盖梯尔', 'Edmund Gettier', @bio, @bio_en, 19271031, 20210323, 0, 1, NOW(6), NOW(6));
SET @p_gettier = LAST_INSERT_ID();
INSERT INTO philosophers_translation (philosopher_id, language_code, name_en, biography_en, created_at, updated_at)
VALUES (@p_gettier, 'en', 'Edmund Gettier', @bio_en, NOW(6), NOW(6));

SET @bio = '布坎南 1919 年 10 月 3 日生于美国田纳西州默弗里斯伯勒的一个农家，1940 年毕业于中田纳西州立师范学院，次年在田纳西大学获硕士学位。第二次世界大战期间他在美国海军服役，曾在太平洋舰队司令部担任参谋。战后他进入芝加哥大学，1948 年获博士学位，深受弗兰克·奈特的影响。他先后任教于田纳西大学、佛罗里达州立大学和弗吉尼亚大学，1969 年转到弗吉尼亚理工学院，与戈登·塔洛克一起主持公共选择研究中心，1983 年随中心迁往乔治·梅森大学。1986 年他获得诺贝尔经济学奖。2013 年 1 月 9 日，他在弗吉尼亚州布莱克斯堡去世。';
SET @bio_en = 'Buchanan was born on 3 October 1919 on a farm near Murfreesboro, Tennessee. He graduated from Middle Tennessee State Teachers College in 1940 and took a master’s degree at the University of Tennessee the following year. During the Second World War he served in the US Navy, including on the staff of the Pacific Fleet command. After the war he went to the University of Chicago, where he received his PhD in 1948 and was strongly influenced by Frank Knight. He taught at the University of Tennessee, Florida State University and the University of Virginia, moved to Virginia Polytechnic Institute in 1969 to run the Center for Study of Public Choice with Gordon Tullock, and moved with the center to George Mason University in 1983. He received the Nobel Memorial Prize in Economic Sciences in 1986 and died in Blacksburg, Virginia, on 9 January 2013.';
INSERT INTO philosophers (name, name_en, biography, bio_en, birth_year, death_year, like_count, user_id, created_at, updated_at)
VALUES ('詹姆斯·布坎南', 'James M. Buchanan', @bio, @bio_en, 19191003, 20130109, 0, 1, NOW(6), NOW(6));
SET @p_buchanan = LAST_INSERT_ID();
INSERT INTO philosophers_translation (philosopher_id, language_code, name_en, biography_en, created_at, updated_at)
VALUES (@p_buchanan, 'en', 'James M. Buchanan', @bio_en, NOW(6), NOW(6));

SET @bio = '塞勒 1945 年 9 月 12 日生于美国新泽西州东奥兰治，1967 年毕业于凯斯西储大学，随后在罗切斯特大学攻读经济学，1974 年获博士学位。他先后在罗切斯特大学和康奈尔大学任教，1995 年起任教于芝加哥大学商学院（今布斯商学院），并长期主持该院的行为科学研究工作。他曾在《经济学展望杂志》上长期撰写“异象”专栏，2015 年担任美国经济学会会长，2017 年获得诺贝尔经济学奖。';
SET @bio_en = 'Thaler was born in East Orange, New Jersey, on 12 September 1945. He graduated from Case Western Reserve University in 1967 and then studied economics at the University of Rochester, receiving his PhD in 1974. He taught at Rochester and at Cornell, and since 1995 has been on the faculty of the University of Chicago’s business school (now the Booth School of Business), where he has long directed its work in behavioural science. For years he wrote the “Anomalies” column in the Journal of Economic Perspectives. He served as president of the American Economic Association in 2015 and received the Nobel Memorial Prize in Economic Sciences in 2017.';
INSERT INTO philosophers (name, name_en, biography, bio_en, birth_year, death_year, like_count, user_id, created_at, updated_at)
VALUES ('理查德·塞勒', 'Richard H. Thaler', @bio, @bio_en, 19450912, NULL, 0, 1, NOW(6), NOW(6));
SET @p_thaler = LAST_INSERT_ID();
INSERT INTO philosophers_translation (philosopher_id, language_code, name_en, biography_en, created_at, updated_at)
VALUES (@p_thaler, 'en', 'Richard H. Thaler', @bio_en, NOW(6), NOW(6));

-- Blanshard card was attached to Richard Brandt
UPDATE contents SET philosopher_id = @p_blanshard,
       content = REPLACE(content, 'Blanshard', '布兰沙德'), updated_at = NOW(6)
 WHERE id = 266;

-- =====================================================================
-- D. Text fixes. English shown by the API lives in contents_translation;
--    contents.content_en is re-synced from it at the end.
-- =====================================================================

-- Leaked generation prompts
UPDATE contents SET content = SUBSTRING(content, LOCATE('\n', content) + 1)
 WHERE id IN (292, 286, 284)
   AND (content LIKE '公式或者函数%' OR content LIKE '项的含义%' OR content LIKE '每一项的含义%');
UPDATE contents SET content = REPLACE(content, '在上述理论下，班纳吉相关文献中常见以下几类“函数/模型”及各项含义（按你要求不写标题、不用“含义：”，直接融入叙述）。', '在上述理论下，班纳吉相关文献中常见的函数与模型如下。') WHERE id = 171;
UPDATE contents SET content = REPLACE(content, '下面列出其核心函数与模型，并逐项说明符号含义（格式：符号 ： 解释，句末无句号）。', '其主要函数与模型如下。') WHERE id = 172;
UPDATE contents SET content = REPLACE(content, '下面给出其文献中常见的函数与模型，并逐项用“符号 ：解释”说明（不加句号）。', '其文献中常见的函数与模型如下。') WHERE id = 173;
UPDATE contents SET content = REPLACE(content, '下面给出其文献中常见的函数与模型，并逐项说明各符号含义。', '其文献中常见的函数与模型如下。') WHERE id = 174;
UPDATE contents SET content = REPLACE(content, '下面列出与上述理论对应的函数与模型形式，并逐项说明各符号含义（无标题、无“含义：”，采用“符号 ：解释”且句末无句号）。', '与上述理论对应的函数与模型如下。') WHERE id = 175;
UPDATE contents SET content = REPLACE(content, '下面列出常见的“函数/模型”及各项含义（格式：符号 ：解释，句末无句号）。', '常见的函数与模型如下。') WHERE id = 176;
UPDATE contents SET content = REPLACE(REPLACE(content, '在这两组公式中，每一项的含义如下：', '其中：'), '在这个公式中，每一项的含义如下：', '其中：') WHERE id IN (284, 285);
UPDATE contents SET content = REPLACE(content, '\n代表向量的点积运算。', '\n* 代表向量的点积运算。') WHERE id = 284;

UPDATE contents_translation SET content_en = REPLACE(content_en, 'Within this framework, the following function forms and models appear in Banerjee-related work, with each term explained in the “symbol ： explanation” format (no period at the end of those lines).', 'Within this framework, the following functional forms and models appear in Banerjee-related work.') WHERE content_id = 171;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Below are the main functions and models, with each symbol explained in the form “symbol ： explanation” (no period at the end of those lines).', 'The main functions and models are as follows.') WHERE content_id = 172;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Below are the main functions and models and, for each symbol, an explanation in the form “symbol ：explanation” with no period at the end.', 'The main functions and models are as follows.') WHERE content_id = 173;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Below are the main functions and models used in his work, with each symbol explained in the form “symbol ：explanation” (no period at the end).', 'The main functions and models used in his work are as follows.') WHERE content_id = 174;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Below are the functional forms and models associated with these ideas, with each symbol explained in the format “symbol ：explanation” and no period at the end.', 'The functional forms and models associated with these ideas are as follows.') WHERE content_id = 175;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Below are the main “functions/models” and the meaning of each term (format: symbol ：explanation, no period at end).', 'The main functions and models are as follows.') WHERE content_id = 176;
UPDATE contents_translation SET content_en = REPLACE(REPLACE(content_en, 'In these two sets of formulas, the meaning of each term is as follows:', 'where:'), 'In this formula, the meaning of each term is as follows:', 'where:') WHERE content_id IN (284, 285);
UPDATE contents_translation SET content_en = TRIM(LEADING '\n' FROM REPLACE(content_en, 'Here is the English translation of the previous detailed explanation of Descartes’ epistemology and methodological skepticism, presented in paragraphs without headings.\n', '')) WHERE content_id = 262;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'Justin Yifu Lin’s (林毅夫) ', 'Justin Yifu Lin’s ') WHERE content_id = 176;

-- Chinese left inside English
UPDATE contents_translation SET content_en = REGEXP_REPLACE(content_en, '\\(e\\.g\\.压低粮价[^)]*\\)', '(e.g. depressing food prices and taxing exports)') WHERE content_id = 168;
UPDATE contents_translation SET content_en = REPLACE(content_en, 'a催促 (prod/urging)', 'a prod to hurry up') WHERE content_id = 196;

-- English words left inside Chinese
UPDATE contents SET content = REPLACE(content, '社会 thus 既是', '社会因而既是') WHERE id = 136;
UPDATE contents SET content = REPLACE(content, '没有 deliberate 的政策干预', '没有有意识的政策干预') WHERE id = 166;
UPDATE contents SET content = REPLACE(content, '知觉、 thinking、怀疑', '知觉、思考、怀疑') WHERE id = 189;
UPDATE contents SET content = REPLACE(content, '“ weakened sensation”', '“衰减了的感觉”') WHERE id = 190;
UPDATE contents SET content = REPLACE(content, '欲望、 intentions 等', '欲望、意图等') WHERE id = 197;
UPDATE contents SET content = REPLACE(content, '技术困难和 philosophical cost', '技术困难和哲学代价') WHERE id = 200;
UPDATE contents SET content = REPLACE(content, '具有本质的 kinds', '具有本质的自然种类') WHERE id = 203;
UPDATE contents SET content = REPLACE(content, '特殊性和 individuality 三个环节', '特殊性和个别性三个环节') WHERE id = 209;
UPDATE contents SET content = REPLACE(content, '具有哪些 conceivable 的、', '具有哪些可设想的、') WHERE id = 250;
UPDATE contents SET content = REPLACE(content, '资本 and 技术', '资本和技术') WHERE id = 304;
UPDATE contents SET content = REPLACE(content, '混乱 and 频繁', '混乱和频繁') WHERE id = 317;
UPDATE contents SET content = REPLACE(content, '绿wald-斯蒂格利茨效应', '格林沃尔德—斯蒂格利茨效应') WHERE id = 287;
UPDATE contents SET content = REPLACE(content, '解释 never 不是', '解释从来不是') WHERE id = 142;
UPDATE contents SET content = REPLACE(content, '工人与 subsistence 无差异', '工人与维持生计无差异') WHERE id = 171;
UPDATE contents SET content = REPLACE(content, '识别“ binding constraints”', '识别“紧约束”') WHERE id = 176;
UPDATE contents SET content = REPLACE(content, '狄奥多拉·斯考切波', '泰达·斯考切波') WHERE id = 316;

-- Factual fixes
UPDATE contents SET content = REPLACE(content, '在认识论上，他区分了两种观念：', '在认识论上，他区分了三种观念：') WHERE id = 61;
UPDATE contents SET content = REPLACE(content,
  '他区分了可感世界与可知世界：可感世界是变化的、相对的；可知世界是永恒的、绝对的，只能通过理性把握。',
  '“关心灵魂”就是使灵魂尽可能善良和明智，这比关心身体和财富更重要。至于把世界划分为变化的可感世界与永恒的可知世界，那是柏拉图在苏格拉底的基础上发展出的理念论，而不是苏格拉底本人的学说。')
 WHERE id = 94;
UPDATE contents_translation SET content_en = REPLACE(content_en,
  'He distinguished the sensible world from the intelligible world: the sensible world is changing and relative; the intelligible world is eternal and absolute, and can only be grasped through reason.',
  'To “care for the soul” is to make it as good and wise as possible, which matters more than caring for the body or for wealth. The division of reality into a changing sensible world and an eternal intelligible world belongs to Plato’s theory of Forms, developed from Socrates’ starting point, rather than to Socrates himself.')
 WHERE content_id = 94;

-- Brouwer card lost its opening words
UPDATE contents SET content = CONCAT('布劳威尔在博士论文《论数学基础》（1907）及其后的著作中开创了直觉主义数学', content)
 WHERE id = 248 AND content LIKE '，将纯粹时间直觉%';
UPDATE contents_translation SET content_en = CONCAT('In his dissertation On the Foundations of Mathematics (1907) and later works, Brouwer founded intuitionist mathematics and established', SUBSTRING(content_en, CHAR_LENGTH('He established') + 1))
 WHERE content_id = 248 AND content_en LIKE 'He established the pure intuition of time%';

-- Rewritten cards ------------------------------------------------------

-- 294 Samuelson (the old text described the IS-LM model of Hicks)
SET @zh = '萨缪尔森在《经济学》（1948）及其后各版中提出并推广了“新古典综合”：当经济存在失业时，用凯恩斯主义的总需求管理使经济回到充分就业；一旦实现充分就业，资源配置问题就交给新古典的价格理论来分析。宏观上的凯恩斯主义与微观上的新古典理论由此被组合成战后主流经济学的统一框架。
在动态分析上，他在 1939 年提出“乘数—加速数模型”，说明消费与投资的相互作用如何产生经济周期：
Y_t = C_t + I_t + G
C_t = c·Y_(t−1)
I_t = v·(C_t − C_(t−1))
其中 Y_t 为第 t 期的国民收入，C_t 为消费，I_t 为引致投资，G 为政府支出（视为常数），c 为边际消费倾向，v 为加速系数。代入整理可得二阶差分方程：
Y_t = c(1 + v)·Y_(t−1) − c·v·Y_(t−2) + G
随着 c 和 v 取值不同，收入可以单调收敛、衰减振荡、等幅振荡或发散振荡，从而用简单的结构解释了经济周期的多种形态。
在《经济分析基础》（1947）中，他把经济理论统一表述为约束条件下的最优化和均衡的比较静态分析，并提出“对应原理”：比较静态结论的符号可以由均衡的稳定性条件推出。
1960 年，他与索洛用美国数据描绘了价格上涨率与失业率之间的菲利普斯关系，并把它解释为政策可以在通胀与失业之间进行选择的“菜单”，这一解释后来受到弗里德曼和菲尔普斯的批评。在其他领域，他提出了公共品有效供给的萨缪尔森条件：
Σ MRS_i = MRT
其中 MRS_i 为第 i 个人在公共品与私人品之间的边际替代率，Σ 表示对所有人求和，MRT 为两种物品之间的边际转换率。此外还有显示偏好理论和斯托尔珀—萨缪尔森定理。1970 年，他成为第一位获得诺贝尔经济学奖的美国人。';
SET @en = 'In Economics (1948) and its later editions, Samuelson formulated and popularised the “neoclassical synthesis”: when there is unemployment, Keynesian demand management should restore full employment; once full employment is reached, resource allocation can be analysed with neoclassical price theory. Keynesian macroeconomics and neoclassical microeconomics were thus combined into a single framework for post-war mainstream economics.
In dynamics, his 1939 multiplier–accelerator model showed how the interaction of consumption and investment generates business cycles:
Y_t = C_t + I_t + G
C_t = c·Y_(t−1)
I_t = v·(C_t − C_(t−1))
where Y_t is national income in period t, C_t is consumption, I_t is induced investment, G is government spending (held constant), c is the marginal propensity to consume, and v is the accelerator coefficient. Substituting gives a second-order difference equation:
Y_t = c(1 + v)·Y_(t−1) − c·v·Y_(t−2) + G
Depending on c and v, income may converge monotonically, show damped oscillations, oscillate with constant amplitude, or oscillate explosively, so a simple structure accounts for several patterns of the cycle.
In Foundations of Economic Analysis (1947) he recast economic theory as constrained optimisation plus comparative statics of equilibrium, and proposed the “correspondence principle”: the signs of comparative-static results can be derived from the stability conditions of the equilibrium.
In 1960, with Solow, he plotted the Phillips relation between price inflation and unemployment for the United States and read it as a “menu” from which policy could choose between inflation and unemployment, an interpretation later criticised by Friedman and Phelps. Elsewhere he derived the Samuelson condition for the efficient provision of public goods:
Σ MRS_i = MRT
where MRS_i is person i’s marginal rate of substitution between the public good and a private good, Σ denotes the sum over all persons, and MRT is the marginal rate of transformation between the two goods. He also developed revealed preference theory and the Stolper–Samuelson theorem. In 1970 he became the first American to receive the Nobel Memorial Prize in Economic Sciences.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 294;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 294 AND language_code = 'en';

-- 21 Phillips (the old text was only the later expectations-augmented curve)
SET @zh = '菲利普斯在 1958 年的论文《1861—1957 年英国失业与货币工资变化率之间的关系》中，用近百年的英国数据发现：失业率越低，货币工资上涨越快；失业率越高，工资上涨越慢，甚至下降。二者呈非线性的反向关系，他拟合的曲线为：
ẇ + 0.900 = 9.638 × u^(−1.394)
其中 ẇ 为货币工资率的年变化率（%），u 为失业率（%），0.900、9.638 和 −1.394 是用 1861—1913 年数据估计的参数。
按这条曲线，失业率约为 5.5% 时工资增长率接近零；如果劳动生产率每年增长约 2%，那么失业率在 2.5% 左右时工资增长与生产率增长相当，价格水平大致稳定。曲线在低失业时非常陡峭，在高失业时趋于平缓，说明劳动力市场越紧张，工资上涨的压力越大。菲利普斯还注意到，在失业率上升和下降的阶段，同样的失业率对应的工资增长并不相同，数据点会围绕曲线形成逆时针的环。
1960 年，萨缪尔森和索洛把工资增长率换成通货膨胀率，提出价格形式的菲利普斯曲线，并把它解释为通胀与失业之间可供政策选择的稳定替换关系。1967—1968 年，弗里德曼和菲尔普斯指出，工人关心的是实际工资，一旦预期通胀上升，曲线就会上移，长期中失业率会回到自然失业率，由此得到附加预期的菲利普斯曲线：
π = π^e − α(u − u^n) + ε
其中 π 为实际通胀率，π^e 为预期通胀率，α 为通胀对失业缺口的反应系数（α > 0），u 为实际失业率，u^n 为自然失业率，ε 为供给冲击。
二十世纪七十年代的滞胀印证了这一修正。菲利普斯本人是电气工程出身，1949 年还制造了用水流模拟国民收入循环的液压计算机 MONIAC。';
SET @en = 'In his 1958 paper “The Relation between Unemployment and the Rate of Change of Money Wage Rates in the United Kingdom, 1861–1957”, Phillips used almost a century of British data to show that the lower the unemployment rate, the faster money wages rose, and the higher the unemployment rate, the more slowly wages rose or even fell. The relation is inverse and non-linear; his fitted curve was:
ẇ + 0.900 = 9.638 × u^(−1.394)
where ẇ is the annual rate of change of money wage rates (%), u is the unemployment rate (%), and 0.900, 9.638 and −1.394 are parameters estimated from 1861–1913 data.
On this curve, wage growth is roughly zero at about 5.5% unemployment; if labour productivity grows by about 2% a year, wage growth matches productivity growth, and the price level is roughly stable, at around 2.5% unemployment. The curve is very steep at low unemployment and flat at high unemployment: the tighter the labour market, the stronger the upward pressure on wages. Phillips also noticed that the same unemployment rate goes with different wage growth depending on whether unemployment is rising or falling, so the data trace anticlockwise loops around the curve.
In 1960 Samuelson and Solow replaced wage growth with price inflation, producing the price version of the Phillips curve, and read it as a stable trade-off between inflation and unemployment available to policy. In 1967–1968 Friedman and Phelps argued that workers care about real wages: once expected inflation rises the curve shifts up, and in the long run unemployment returns to its natural rate. This gives the expectations-augmented Phillips curve:
π = π^e − α(u − u^n) + ε
where π is actual inflation, π^e is expected inflation, α is the response of inflation to the unemployment gap (α > 0), u is the actual unemployment rate, u^n is the natural rate of unemployment, and ε is a supply shock.
The stagflation of the 1970s bore out this revision. Phillips was trained as an electrical engineer and in 1949 built MONIAC, a hydraulic computer that used flowing water to model the circular flow of national income.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 21;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 21 AND language_code = 'en';

-- 33 Hayek (the old text used invented formulas)
SET @zh = '哈耶克在《知识在社会中的运用》（1945）中提出，经济问题的本质不是如何配置“给定的”资源，而是如何利用分散在无数个人手中的知识。这些知识大多是关于特定时间和地点情况的知识，零散、局部、经常变化，而且很多是难以明确表达的默会知识，不可能被集中到一个计划机构之中。
价格体系正是解决这一问题的机制。他以锡为例：当锡出现新的用途或某个产地的供给中断时，不需要让所有使用者知道原因，锡价上涨就足以使他们节约用锡、寻找替代品，而这些调整又会通过其他价格继续传递下去。价格像一套“电信系统”，把分散的信息压缩为少量信号，使每个人只需关注与自己相关的少数价格，就能使自己的行动与整个系统的变化相协调。
在二十世纪三十年代的“社会主义计算争论”中，哈耶克与米塞斯一起反对中央计划，认为即使计划者拥有完美的计算能力，也无法获得只有在市场竞争过程中才会产生和被发现的知识。在《作为一种发现过程的竞争》中，他进一步指出，竞争的价值恰恰在于它能发现事先没有人知道的事实。
由此产生了“自发秩序”的概念：市场、语言、法律和道德等复杂秩序是人类行动的结果，却不是人类设计的结果。它们是在长期演化中形成的规则体系，任何个人都无法完全掌握其中包含的知识。他把试图按照理性蓝图全面重建社会的倾向称为“致命的自负”。
在商业周期理论方面，他在《价格与生产》（1931）中发展了米塞斯的理论：当信用扩张使市场利率低于自然利率时，企业会过度投资于远离消费的较长生产阶段，使生产结构失衡；当信用扩张无法持续时，这些错误投资就会暴露出来，衰退正是对扭曲的生产结构进行清理和调整的过程。1974 年，哈耶克因在货币与经济波动理论方面的开创性工作，以及对经济、社会和制度现象相互依存关系的深入分析，与缪尔达尔共同获得诺贝尔经济学奖。';
SET @en = 'In “The Use of Knowledge in Society” (1945) Hayek argued that the economic problem is not how to allocate “given” resources but how to make use of knowledge dispersed among countless individuals. Much of this is knowledge of the particular circumstances of time and place: fragmentary, local, constantly changing and often tacit, so it can never be gathered into a single planning body.
The price system is the mechanism that solves this problem. Take tin: when a new use for tin appears or a source of supply is cut off, users need not know why; the rise in the price of tin is enough to make them economise on it and look for substitutes, and their adjustments are passed on through other prices in turn. Prices work like a “system of telecommunications”, compressing dispersed information into a few signals, so that each person need watch only the few prices relevant to them in order to fit their actions to changes in the whole system.
In the socialist calculation debate of the 1930s Hayek joined Mises in opposing central planning, arguing that even planners with perfect computing power could not obtain knowledge that is generated and discovered only through market competition. In “Competition as a Discovery Procedure” he added that the value of competition lies precisely in its revealing facts that nobody knew beforehand.
From this comes the idea of “spontaneous order”: markets, language, law and morals are complex orders that result from human action but not from human design. They are systems of rules that evolved over long periods, and no individual can grasp all the knowledge they embody. He called the urge to rebuild society wholesale according to a rational blueprint “the fatal conceit”.
On business cycles, in Prices and Production (1931) he developed Mises’s theory: when credit expansion pushes the market rate of interest below the natural rate, firms over-invest in longer stages of production remote from consumption and the structure of production becomes unbalanced; when the credit expansion can no longer be sustained these malinvestments are exposed, and the recession is the process of liquidating and readjusting the distorted structure of production. In 1974 Hayek shared the Nobel Memorial Prize in Economic Sciences with Myrdal for pioneering work on money and economic fluctuations and for analysis of the interdependence of economic, social and institutional phenomena.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 33;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 33 AND language_code = 'en';

-- 57 Kydland (old text had garbled symbols)
SET @zh = '基德兰德与普雷斯科特的合作在两个方面改变了宏观经济学：一是经济政策的时间不一致性，二是实际经济周期理论。二人因此获得 2004 年诺贝尔经济学奖。
在《规则而非相机抉择：最优计划的不一致性》（1977）中，他们指出：即使政府的目标完全仁慈，事先最优的政策在事后也往往不再最优。以货币政策为例，设政府的损失函数为：
L = ½[π² + λ(y − y*)²]
产出由附加预期的总供给关系决定：
y = y^n + b(π − π^e)
其中 L 为社会损失，π 为通货膨胀率，π^e 为公众的预期通胀率，y 为产出，y^n 为自然产出水平，y* 为政府的目标产出（y* > y^n），λ 为产出缺口在损失中的权重，b 为意外通胀对产出的影响系数。
如果政府能够可信地承诺，最优政策是 π = 0。但一旦公众形成了预期，政府就有动机制造意外通胀来提高产出；公众理性地预见到这一点，均衡结果为：
π = λ·b·(y* − y^n)
此时产出仍然等于 y^n，却多出一个正的“通胀偏差”。这说明相机抉择劣于遵守规则，为央行独立性、通胀目标制等制度安排提供了理论依据。
在《构建时间与总量波动》（1982）中，他们提出实际经济周期模型，把经济波动解释为理性的家庭和企业对技术冲击的最优反应。生产函数和技术冲击为：
Y_t = A_t·K_t^α·L_t^(1−α)
ln A_t = ρ·ln A_(t−1) + ε_t
其中 Y_t 为产出，A_t 为全要素生产率，K_t 为资本存量，L_t 为劳动投入，α 为资本份额（0 < α < 1），ρ 为技术冲击的持续性（0 < ρ < 1），ε_t 为均值为零的随机冲击。代表性家庭最大化：
E_0 Σ_t β^t·[ln C_t + θ·ln(1 − L_t)]
约束条件为：
K_(t+1) = (1 − δ)·K_t + Y_t − C_t
其中 E_0 为基于初期信息的期望，C_t 为消费，1 − L_t 为闲暇，β 为贴现因子（0 < β < 1），θ 为闲暇偏好参数，δ 为折旧率。
他们用“校准”的方法为参数赋值，模拟出的产出、消费、投资和工时的波动幅度及相关性与美国战后数据大体一致。由此得出的结论是：经济波动不一定意味着市场失灵，而可能是有效率的均衡结果。用动态随机一般均衡模型分析宏观问题的方法，后来也被新凯恩斯主义继承，成为现代宏观经济学的标准工具。';
SET @en = 'Kydland’s work with Prescott changed macroeconomics in two ways: the time inconsistency of economic policy, and real business cycle theory. The two shared the 2004 Nobel Memorial Prize in Economic Sciences for it.
In “Rules Rather than Discretion: The Inconsistency of Optimal Plans” (1977) they showed that even a fully benevolent government will often find that a policy that is optimal beforehand is no longer optimal afterwards. Take monetary policy, with the government’s loss function:
L = ½[π² + λ(y − y*)²]
and output determined by an expectations-augmented aggregate supply relation:
y = y^n + b(π − π^e)
where L is the social loss, π is inflation, π^e is the public’s expected inflation, y is output, y^n is the natural level of output, y* is the government’s output target (y* > y^n), λ is the weight on the output gap in the loss, and b is the effect of surprise inflation on output.
If the government could commit credibly, the optimal policy would be π = 0. But once expectations are set, it has an incentive to create surprise inflation to raise output; the public rationally foresees this, and the equilibrium is:
π = λ·b·(y* − y^n)
Output still equals y^n, but there is now a positive “inflation bias”. Discretion is therefore worse than following a rule, which provides a theoretical basis for central bank independence and inflation targeting.
In “Time to Build and Aggregate Fluctuations” (1982) they set out the real business cycle model, explaining fluctuations as the optimal responses of rational households and firms to technology shocks. Production and the technology shock are:
Y_t = A_t·K_t^α·L_t^(1−α)
ln A_t = ρ·ln A_(t−1) + ε_t
where Y_t is output, A_t is total factor productivity, K_t is the capital stock, L_t is labour input, α is the capital share (0 < α < 1), ρ is the persistence of technology shocks (0 < ρ < 1), and ε_t is a zero-mean random shock. A representative household maximises:
E_0 Σ_t β^t·[ln C_t + θ·ln(1 − L_t)]
subject to:
K_(t+1) = (1 − δ)·K_t + Y_t − C_t
where E_0 is the expectation given initial information, C_t is consumption, 1 − L_t is leisure, β is the discount factor (0 < β < 1), θ is the weight on leisure, and δ is the depreciation rate.
They assigned parameter values by “calibration”, and the simulated volatilities and correlations of output, consumption, investment and hours broadly matched post-war US data. The conclusion was that fluctuations need not signal market failure but may be efficient equilibrium outcomes. The method of analysing macroeconomic questions with dynamic stochastic general equilibrium models was later taken over by New Keynesians and became the standard tool of modern macroeconomics.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 57;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 57 AND language_code = 'en';

-- 253 Wittgenstein on truth (the redundancy view comes from Ramsey and PI §136, not the Tractatus)
SET @zh = '维特根斯坦常被视为真理紧缩论的先驱之一，但他对“真”的看法需要按早期和后期分开理解。
在《逻辑哲学论》中，他并没有提出一个独立的“冗余论”，而是把真假放在图像论之中：命题是事实的逻辑图像，它通过与可能事态共享逻辑形式来描画实在；命题的意义就是它所描画的可能事态，命题为真当且仅当这一事态实际存在。因此，“理解一个命题，就是知道如果它为真，情况是怎样的”（4.024）。他还指出，“p”与“非 p”意义相反，却对应同一个实在（4.0621）；真值函项理论把复合命题的真假完全归结为原子命题真值的组合，而逻辑命题作为重言式不描述任何事实。这一框架通常被看作一种结构性的符合论，而不是紧缩论。
明确的冗余观点最早出自拉姆齐。他在《事实与命题》（1927）中指出，“p 是真的”与“p”说的是同一件事；“真”和“假”这两个词主要用来表示强调，或在不直接说出命题时间接地指称它，例如“他说的总是对的”。
维特根斯坦后期在《哲学研究》第 136 节中采用了类似的表述：“p 是真的 = p”，“p 是假的 = 非 p”。但他的用意在于反对用“与实在相符”来定义命题：并不是先有一个独立的“命题”概念，再用“能够为真或为假”来界定它；相反，“真”和“假”属于我们使用命题的语言游戏本身，就像“将军”属于国际象棋中“王”这个概念一样。在关于数学基础的笔记中，他也写道，问一个命题“为真”是什么意思，回答就是：“p 是真的 = p”。
因此，维特根斯坦后期的真理观可以概括为：不要去寻找“真”这个词背后所指的本质属性，而要看它在断言、承认、反驳等实践中如何被使用。这一思路与拉姆齐的冗余论、后来的去引号论以及霍维奇的极小主义一起，构成了紧缩论传统的重要来源。';
SET @en = 'Wittgenstein is often counted among the forerunners of deflationism about truth, but his views have to be taken separately for the early and the later work.
In the Tractatus he did not put forward a separate “redundancy theory”. Truth and falsity belong to the picture theory: a proposition is a logical picture of a fact, depicting reality by sharing logical form with a possible state of affairs; its sense is the state of affairs it depicts, and it is true if and only if that state of affairs obtains. Hence “to understand a proposition means to know what is the case if it is true” (4.024). He also notes that “p” and “not-p” have opposite senses but correspond to one and the same reality (4.0621); truth-functional theory reduces the truth of compound propositions entirely to combinations of the truth values of elementary propositions, and logical propositions, as tautologies, describe no facts. This framework is usually read as a structural correspondence view, not a deflationary one.
The explicit redundancy view comes from Ramsey. In “Facts and Propositions” (1927) he argued that “p is true” says the same as “p”; the words “true” and “false” serve mainly for emphasis or to refer to a proposition without stating it, as in “He is always right”.
In Philosophical Investigations §136 the later Wittgenstein used a similar formula: “p is true = p”, “p is false = not-p”. His point, however, was to oppose defining the proposition through “agreement with reality”: we do not first have an independent notion of a proposition and then define it as whatever can be true or false; rather, “true” and “false” belong to the language-game in which we use propositions, just as “check” belongs to our concept of the king in chess. In his notes on the foundations of mathematics he likewise answers the question of what a proposition’s “being true” means with “p is true = p”.
Wittgenstein’s later view of truth can thus be summed up as: do not look for an essential property named by the word “true”, but look at how the word is used in asserting, conceding and denying. Together with Ramsey’s redundancy theory, later disquotationalism and Horwich’s minimalism, this line of thought is one of the main sources of the deflationary tradition.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 253;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 253 AND language_code = 'en';

-- 254 Carnap on truth (from syntax to Tarskian semantics; truth vs confirmation)
SET @zh = '卡尔纳普对真理问题的处理经历了明显的转变。在《语言的逻辑句法》（1934）时期，他主张哲学只应研究语言的形式句法，即符号之间的形式关系，而不涉及语言与世界的关系。由于“真”涉及语句与事实之间的关系，他当时对真理概念心存疑虑，倾向于用“可推导”“分析的”等句法概念来代替它。
1935 年在巴黎召开的国际科学哲学大会上，塔尔斯基介绍了他的语义真理论，卡尔纳普很快接受了这一理论。塔尔斯基区分对象语言和元语言，并用“T 约定”刻画真理定义的实质充分性：
X 是真的，当且仅当 p
其中 X 是对象语言中某个语句的名称，p 是该语句在元语言中的翻译，例如“‘雪是白的’是真的，当且仅当雪是白的”。在这种分层结构中，真谓词只出现在元语言里，从而避免了说谎者悖论。卡尔纳普认为，这样的定义精确而不带形而上学负担，于是消除了他对真理概念的疑虑。
在《真理与确证》（1936）中，他强调必须区分两个常被混淆的概念：“真”是语句的无时间性质，一个语句是否为真与我们是否知道它无关；“确证”则是相对于证据而言的认识关系，有程度之分，并随时间变化。哲学家之所以把“真”看作可疑的形而上学概念，正是因为把它与确证混为一谈；而科学方法中的认识论问题，实际上是关于确证程度的问题。
在此基础上，他在《语义学导论》（1942）和《意义与必然性》（1947）中把语义学发展为与句法学并列的研究领域，用语义规则定义“L-真”（逻辑真）与“F-真”（事实真），并借助“状态描述”刻画逻辑真：一个语句是 L-真的，当且仅当它在所有状态描述中都成立。他后期的归纳逻辑研究进一步尝试为“确证度”给出精确的量化定义。这一转变使语义真理概念成为逻辑经验主义可以接受的分析工具。';
SET @en = 'Carnap’s treatment of truth changed markedly. In the period of The Logical Syntax of Language (1934) he held that philosophy should study only the formal syntax of language, the formal relations among signs, and not the relation between language and the world. Since “true” concerns a relation between sentences and facts, he was then wary of the concept and preferred to replace it with syntactic notions such as “derivable” and “analytic”.
At the International Congress for Scientific Philosophy in Paris in 1935, Tarski presented his semantic theory of truth, and Carnap soon adopted it. Tarski distinguished the object language from the metalanguage and stated the material adequacy condition for a definition of truth as “Convention T”:
X is true if and only if p
where X is a name of a sentence of the object language and p is its translation into the metalanguage, as in “‘Snow is white’ is true if and only if snow is white”. In this layered structure the truth predicate appears only in the metalanguage, which blocks the liar paradox. Carnap regarded such a definition as precise and free of metaphysical commitments, and his doubts about the concept of truth were removed.
In “Truth and Confirmation” (1936) he insisted on distinguishing two concepts that are often confused. Truth is a timeless property of sentences: whether a sentence is true does not depend on whether we know it. Confirmation is an epistemic relation relative to evidence, which comes in degrees and changes over time. Philosophers had taken truth to be a suspect metaphysical notion precisely because they conflated it with confirmation, whereas the epistemological questions of scientific method are really questions about degrees of confirmation.
On this basis, in Introduction to Semantics (1942) and Meaning and Necessity (1947) he developed semantics as a field alongside syntax, defined “L-truth” (logical truth) and “F-truth” (factual truth) through semantic rules, and characterised logical truth by means of “state descriptions”: a sentence is L-true if and only if it holds in every state description. His later work on inductive logic tried to give a precise quantitative definition of “degree of confirmation”. This shift made the semantic concept of truth an analytical tool acceptable to logical empiricism.';
UPDATE contents SET content = @zh, updated_at = NOW(6) WHERE id = 254;
UPDATE contents_translation SET content_en = @en, updated_at = NOW(6) WHERE content_id = 254 AND language_code = 'en';

-- =====================================================================
-- F. New cards for empty concept/dimension and economics schools
-- =====================================================================

-- 快乐 / 本体论: Aristotle
SET @zh = '亚里士多德在《尼各马可伦理学》第七卷和第十卷中追问：快乐究竟是一种什么样的存在？他首先反驳了柏拉图学园中流行的看法，即快乐是一种“生成”或“运动”，是从匮乏回到自然状态的补足过程。在他看来，运动总有速度和终点，未到终点时是不完整的；而快乐在任何一个瞬间都是完整的，正如“看”一样，看的每一刻都已经是看，不需要等到某个终点才算完成。因此快乐不属于过程，而属于完整的“实现活动”（energeia）。
在此基础上，他提出快乐“完成活动”的说法：当一种能力处于良好状态，并作用于与之相称的最好对象时，活动便最为完满，快乐就附随在这样的活动之上，“如同青春的光彩附随在年华正盛的人身上”。快乐既不是活动之外另加的目的，也不就是活动本身，而是使活动臻于完满的附加的完善。
由此推出两个结论。其一，快乐与活动不可分离，有多少种活动就有多少种快乐；思想的快乐与感官的快乐在种类上不同，其价值也随相应活动的价值而定。其二，快乐会加强与之相属的活动：喜欢几何的人会更专注地研究几何，而属于其他活动的快乐则会干扰当前的活动，正如爱听笛子的人一听到笛声，就难以继续专心听人讲理。
因此，亚里士多德既不像欧多克索斯那样把快乐当作至善，也不像斯彪西波那样贬斥快乐。真正值得欲求的快乐，是有德之人在合乎德性的活动中感到的快乐，而最高的快乐属于最高的活动——沉思。快乐的存在方式由它所附随的活动来规定，这是他对快乐之本性问题的回答。';
SET @en = 'In Books VII and X of the Nicomachean Ethics Aristotle asks what sort of thing pleasure is. He first rejects a view current in Plato’s Academy, that pleasure is a “coming-to-be” or a movement, a process of replenishment by which we return from a deficiency to our natural state. A movement has a speed and an end point and is incomplete until it reaches that end; pleasure, by contrast, is complete at every moment, like seeing, which is already seeing at each instant and does not need to reach an end to be complete. Pleasure therefore belongs not to processes but to complete activities (energeia).
On this basis he says that pleasure “completes” activity. When a faculty is in good condition and is exercised on the best object within its range, the activity is most complete, and pleasure supervenes on it “as the bloom of youth does on those in the flower of their age”. Pleasure is neither an end added from outside the activity nor the activity itself, but a supervening perfection that brings the activity to completion.
Two conclusions follow. First, pleasure cannot be separated from activity, and there are as many kinds of pleasure as there are kinds of activity; the pleasures of thought and of the senses differ in kind, and their value follows the value of the corresponding activities. Second, pleasure intensifies its own activity: those who enjoy geometry study it with greater concentration, while pleasures belonging to other activities interfere, as lovers of the flute cannot attend to an argument once they hear someone playing.
Aristotle thus neither treats pleasure as the highest good, as Eudoxus did, nor disparages it, as Speusippus did. The pleasures truly worth choosing are those the good person takes in virtuous activity, and the highest pleasure belongs to the highest activity, contemplation. The mode of being of pleasure is fixed by the activity on which it supervenes; this is his answer to the question of what pleasure is.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 55, 250, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 快乐 / 形而上学: Schopenhauer
SET @zh = '叔本华对快乐的理解建立在他的意志形而上学之上。在《作为意志和表象的世界》中，他把世界的内在本质规定为盲目而永不停歇的生存意志；人作为意志最清晰的显现，本质上就是欲求，而欲求源于匮乏，也就是痛苦。
由此他提出“快乐是消极的”这一命题：被直接感受到的只有痛苦和匮乏，满足或快乐不过是某种痛苦或欲求的暂时止息，本身没有原初的、积极的内容。我们感觉不到健康，只感觉到病痛；感觉不到无忧，只感觉到忧虑。一旦愿望实现，快乐便迅速消散，接踵而来的不是持久的幸福，而是新的欲求，或者空虚与无聊。
于是人生在痛苦与无聊之间来回摆动：欲求未满足时是痛苦，满足之后是无聊。财富、名声等外在之物只能暂时缓和这种摆动，却不能改变意志不断欲求的本性。因此在叔本华看来，追求积极的快乐是一种幻觉，明智的人所追求的应当是尽可能少的痛苦。
这一判断也决定了他所设想的出路。审美静观能使人在片刻之间摆脱意志的驱使，作为“纯粹的认识主体”去观照理念，从而获得一种没有欲求的宁静；对他人痛苦的同情构成道德的基础；而最彻底的解脱是对生存意志的否定，即禁欲和圣者式的弃绝。快乐之所以是消极的，归根到底是因为世界的本质是意志，而意志就其本性而言不可能得到最终的满足。';
SET @en = 'Schopenhauer’s account of pleasure rests on his metaphysics of will. In The World as Will and Representation he identifies the inner nature of the world as a blind, ceaseless will to live. Human beings, the clearest manifestation of will, are essentially willing, and willing springs from lack, that is, from suffering.
Hence his thesis that pleasure is negative. Only pain and lack are felt directly; satisfaction or pleasure is merely the temporary cessation of some pain or desire and has no original, positive content of its own. We do not feel health, only illness; we do not feel freedom from care, only care. Once a wish is fulfilled the pleasure quickly fades, and what follows is not lasting happiness but a new desire, or else emptiness and boredom.
Life therefore swings like a pendulum between pain and boredom: pain while desire is unsatisfied, boredom once it is satisfied. Wealth, fame and other external goods can only damp this swing for a while; they cannot change the will’s nature of ceaseless striving. For Schopenhauer the pursuit of positive pleasure is an illusion, and the prudent person should aim instead at as little pain as possible.
This verdict also shapes the way out he proposes. Aesthetic contemplation can briefly free us from the drive of the will, letting us view the Ideas as a “pure subject of knowing” and enjoy a will-less calm; compassion for the suffering of others is the basis of morality; and the most complete deliverance is the denial of the will to live, in asceticism and saintly renunciation. Pleasure is negative, in the end, because the essence of the world is will, and will by its nature can never reach final satisfaction.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 53, 249, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 快乐 / 认识论: Kahneman
SET @zh = '卡尼曼关心的问题是：我们怎样知道一个人过得是否快乐，人对自己快乐的判断又是否可靠。他区分了“体验效用”和“记忆效用”。体验效用是人在每一时刻实际感受到的愉悦或痛苦，可以通过即时报告、经验取样或日重建法来测量；记忆效用则是事后对一段经历整体好坏的评价，而人们恰恰是依据这种记忆来做下一次选择的。
他与雷德梅尔对结肠镜检查病人的研究，以及“冷水实验”都表明，两者经常不一致。回顾性的评价主要遵循“峰终定律”：一段经历的整体评价大致取决于最强烈时刻与结束时刻感受的平均，而对持续时间几乎不敏感，这被称为“时长忽视”。在冷水实验中，许多受试者宁愿重复一段更长的经历——前 60 秒与另一段相同，再加上 30 秒水温略微回升的时间——只因为它结束时没那么难受，尽管总的痛苦更多。
这带来一个认识论上的难题：同一个人有“体验的自我”和“记忆的自我”，后者掌握着讲述和决策的权力，却系统地误读了前者的经历。因此，单凭人们事后的自我报告或选择，并不能推出他们实际感受到了多少快乐。
卡尼曼据此主张把“客观幸福”建立在体验效用随时间的累积之上，并与克鲁格等人提出用 U 指数（一天中主要处于不愉快状态的时间比例）等指标衡量福祉。同时他也承认，人们在乎的往往正是记忆和人生故事本身，这使得“应当用哪一个自我来衡量幸福”成为一个无法仅靠测量来解决的问题。';
SET @en = 'Kahneman asks how we can know whether someone is happy, and whether people’s judgements about their own happiness are reliable. He distinguishes “experienced utility” from “remembered utility”. Experienced utility is the pleasure or pain actually felt from moment to moment, which can be measured by real-time reports, experience sampling or the day reconstruction method; remembered utility is the retrospective evaluation of an episode as a whole, and it is on such memories that people base their next choices.
His study with Redelmeier of colonoscopy patients, and the “cold-water experiment”, show that the two often diverge. Retrospective evaluations follow a “peak-end rule”: the overall rating of an episode is roughly the average of the feelings at its most intense moment and at its end, and is almost insensitive to duration, a pattern called “duration neglect”. In the cold-water experiment many participants chose to repeat the longer trial, the same 60 seconds plus 30 more seconds in which the water warmed slightly, simply because it ended less badly, even though it involved more pain in total.
This raises an epistemological problem. Each of us has an “experiencing self” and a “remembering self”; the latter holds the power to tell the story and to make decisions, yet it systematically misreads the experience of the former. From people’s later self-reports or choices alone we cannot infer how much pleasure they actually felt.
Kahneman therefore proposed grounding “objective happiness” in experienced utility accumulated over time, and with Krueger and others suggested measures of well-being such as the U-index, the share of the day spent mainly in an unpleasant state. He also acknowledged that what people care about is often the memory and the life story itself, so the question of which self should be used to measure happiness cannot be settled by measurement alone.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 190, 251, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 价值 / 本体论: G. E. Moore
SET @zh = '摩尔在《伦理学原理》（1903）中把“善”看作一种简单的、不可定义的性质。就像“黄”无法被分析为更简单的成分一样，“善”也不能用快乐、被欲求或进化程度等自然性质来定义，任何这样的定义都犯了他所说的“自然主义谬误”。他的“开放问题论证”指出：对任何自然性质 N，“具有 N 的东西是善的吗？”始终是一个有意义的问题，因此“善”与 N 并不同义。
在这一前提下，摩尔区分了作为目的的善（内在价值）与作为手段的善（工具价值）。判断一个东西是否具有内在价值，可以用“孤立法”来检验：设想它在宇宙中单独存在、与一切后果相分离，再问它的存在是否仍然好于它不存在。
他由此提出“有机整体原则”：一个整体的内在价值不等于其各部分价值之和。例如，对美的对象的欣赏作为一个整体极有价值，而单纯的意识或单纯的美的对象，各自的内在价值都很小；又如以他人的痛苦为乐，其中所含的快乐并不会使这个整体变好，反而使它更坏。
这一原则意味着，价值属于整体，而不是可以简单相加的量。摩尔在《伦理学原理》的最后一章断言，我们所能认识的最大的善是人际交往的愉悦和对美的欣赏。他关于价值本体的看法——善是客观的、非自然的、不可还原的性质——成为二十世纪元伦理学中非自然主义实在论的起点。';
SET @en = 'In Principia Ethica (1903) Moore treats “good” as a simple, indefinable property. Just as “yellow” cannot be analysed into simpler components, “good” cannot be defined by natural properties such as pleasure, being desired or being more evolved; any such definition commits what he called the “naturalistic fallacy”. His “open question argument” notes that for any natural property N, “Is what has N good?” always remains a meaningful question, so “good” does not mean the same as N.
On this basis Moore distinguishes good as an end (intrinsic value) from good as a means (instrumental value). Whether something has intrinsic value can be tested by the “method of isolation”: imagine it existing alone in the universe, cut off from all its consequences, and ask whether its existence would still be better than its non-existence.
He then states the “principle of organic unities”: the intrinsic value of a whole is not equal to the sum of the values of its parts. The appreciation of a beautiful object, taken as a whole, is of great value, although mere consciousness and the mere beautiful object each have little intrinsic value on their own; and taking pleasure in another’s pain does not make the whole better because it contains pleasure, but makes it worse.
The principle implies that value belongs to wholes and is not a quantity that can simply be added up. In the last chapter of Principia Ethica Moore declares that the greatest goods we know are the pleasures of human intercourse and the enjoyment of beautiful objects. His view of the being of value, that goodness is an objective, non-natural and irreducible property, became the starting point for non-naturalist realism in twentieth-century metaethics.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 76, 232, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 价值 / 形而上学: Mackie
SET @zh = '麦基在《伦理学：发明对与错》（1977）的开篇就断言：“不存在客观的价值。”他的立场被称为“错误论”：普通的道德判断确实声称描述了客观的、对任何理性者都有约束力的价值事实，在这一点上，认知主义对道德语言的分析是正确的；但这样的事实并不存在，因此一切肯定性的道德判断都系统地为假。
他给出了两个主要论证。第一是“相对性论证”：不同社会和时代的道德准则差异巨大，对这种分歧更合理的解释是人们参与了不同的生活方式，而不是有人更准确地感知到了客观价值。第二是“怪异性论证”：如果存在客观价值，它们将是一种与宇宙中其他事物截然不同的实体或关系——它们本身就带有“应当被追求”的规范力量，能直接给人提供行动理由；而要认识它们，又需要一种与普通感知和推理完全不同的特殊直觉能力。这在形而上学和认识论两方面都显得过于怪异。
麦基还用“投射”来解释价值为何看起来是客观的：我们把自己的欲望、情感和社会要求投射到世界上，再把它们当作对象本身的性质来感知，正如休谟所说，心灵有一种“把自己铺展到外部对象上”的倾向。
错误论并不导致道德虚无主义。麦基认为，道德仍然需要被“发明”和维持，其功能是在同情有限、资源有限的条件下解决人与人之间的合作问题。我们可以在承认价值并非世界构成部分的同时，继续讨论应当采纳什么样的道德规范。';
SET @en = 'Mackie opens Ethics: Inventing Right and Wrong (1977) with the claim that “there are no objective values”. His position is known as “error theory”: ordinary moral judgements do purport to describe objective value facts that bind every rational agent, and to that extent the cognitivist analysis of moral language is correct; but there are no such facts, so all positive moral judgements are systematically false.
He offers two main arguments. The “argument from relativity” holds that moral codes vary enormously between societies and periods, and that this disagreement is better explained by people’s participation in different ways of life than by some of them perceiving objective values more accurately. The “argument from queerness” holds that objective values, if they existed, would be entities or relations utterly unlike anything else in the universe: they would carry within themselves the normative force of “to-be-pursuedness” and give agents reasons for action directly; and knowing them would require a special faculty of intuition quite unlike ordinary perception and reasoning. This is too strange both metaphysically and epistemologically.
Mackie also uses “projection” to explain why values seem objective: we project our desires, feelings and social demands onto the world and then perceive them as properties of objects, in line with Hume’s remark that the mind has a propensity “to spread itself on external objects”.
Error theory does not lead to moral nihilism. Mackie holds that morality still has to be invented and maintained, its function being to solve problems of cooperation among people whose sympathies and resources are limited. While admitting that values are not part of the fabric of the world, we can go on to discuss which moral rules we ought to adopt.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 140, 231, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 价值 / 认识论: Scheler
SET @zh = '舍勒在《伦理学中的形式主义与质料的价值伦理学》中反对康德把“先天”等同于“形式”、把情感等同于经验性和后天性的做法。他认为价值是独立于“善业”（承载价值的事物）的质料性质，例如“高贵”“可爱”“神圣”，它们有确定的内容，却不依赖于具体承载者是否存在。
问题在于：我们如何认识价值？舍勒的回答是，价值既不是由理性推出的，也不是由感官知觉给出的，而是在一种意向性的“价值感受”（Wertfühlen）中被直接给予的。这种感受不是盲目的情绪状态，而是像视觉指向颜色那样指向价值的认识行为；价值对于理智来说是“盲”的，正如颜色对于听觉是“盲”的。
在价值感受之上，还有“偏好”与“偏恶”的行为，价值的高低秩序正是在偏好中被给予的。他据此提出一个先天的价值等级：从低到高依次是感性价值（适意与不适意）、生命价值（高贵与卑贱）、精神价值（美与丑、正当与不正当、纯粹认识的价值）以及神圣价值。较高的价值更持久、更不可分割，能够被许多人共享而不会被瓜分，并且为较低的价值奠基。
舍勒还认为，爱是开启更高价值的根本行为，而“价值盲”和价值错觉往往源于怨恨等心理机制对价值秩序的扭曲。这样，价值认识被安置在情感生活的先天结构之中，形成了与康德形式主义相对的价值现象学。';
SET @en = 'In Formalism in Ethics and Non-Formal Ethics of Values Scheler rejects Kant’s identification of the a priori with the formal, and of feeling with the empirical and a posteriori. Values, he argues, are material qualities independent of the “goods” that bear them, such as the noble, the lovable or the holy: they have a definite content, yet do not depend on whether any particular bearer exists.
How, then, do we know values? Scheler’s answer is that values are neither inferred by reason nor given by sense perception, but are given directly in an intentional “feeling of value” (Wertfühlen). This feeling is not a blind emotional state but a cognitive act directed at values as sight is directed at colours; values are “blind” to the intellect just as colours are “blind” to hearing.
Above value-feeling stand acts of preferring and placing-after, and it is in preferring that the rank order of values is given. He thus proposes an a priori hierarchy of values, from lowest to highest: sensory values (the agreeable and disagreeable), vital values (the noble and the base), spiritual values (beauty and ugliness, right and wrong, the value of pure knowledge), and the values of the holy. Higher values are more enduring and less divisible, can be shared by many without being divided up, and serve as the foundation for lower ones.
Scheler also holds that love is the basic act that opens up higher values, while “value-blindness” and value illusions often arise from psychological mechanisms such as ressentiment that distort the order of values. Knowledge of values is thereby located in the a priori structure of emotional life, producing a phenomenology of value opposed to Kant’s formalism.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, @p_scheler, 233, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 美 / 本体论: Kant
SET @zh = '康德在《判断力批判》中通过分析鉴赏判断来回答“美是什么”。他认为美不是对象的客观性质，而是在对象的表象所引起的愉快中、在这种判断的特殊结构中显现出来的。他按照判断的四个契机来刻画美。
就质而言，美是“无利害的愉悦”的对象：鉴赏判断不关心对象是否实际存在，也与欲求无关，这把美与快适（感官的满足）和善（概念的满足）区分开来。就量而言，美是“无概念而普遍令人愉悦的”：判断者并不依据概念，却要求每个人都同意，这是一种主观的普遍性。就关系而言，美是“无目的的合目的性”：对象的形式仿佛是为我们的认识能力而安排的，却没有确定的目的。就模态而言，美被认为是必然令人愉悦的，这种必然性以一种“共通感”为前提。
这种愉快来源于想象力与知性的“自由游戏”：面对美的形式时，两种认识能力相互协调，却不受某个确定概念的约束。
康德还区分了美与崇高。美关乎对象有限的形式，带来平静的愉悦；崇高则出现在无形式或无限的对象面前，如狂风巨浪、无垠星空。数学的崇高源于对象的大小超出想象力的把握，力学的崇高源于自然威力的压倒性。崇高的愉悦是间接的：先感到想象力的不足，继而意识到理性的理念和人的道德使命高于自然，因此崇高真正说来并不在自然对象之中，而在我们的心灵之中。';
SET @en = 'In the Critique of Judgment Kant answers the question “what is beauty?” by analysing the judgement of taste. Beauty, he holds, is not an objective property of things but shows itself in the pleasure that the representation of an object arouses and in the distinctive structure of this kind of judgement. He characterises it through the four moments of judgement.
In quality, the beautiful is the object of a “disinterested delight”: the judgement of taste is indifferent to whether the object actually exists and has nothing to do with desire, which separates the beautiful from the agreeable (satisfaction of the senses) and from the good (satisfaction through a concept). In quantity, the beautiful is “what pleases universally without a concept”: the judge relies on no concept yet demands everyone’s agreement, a subjective universality. In relation, beauty is “purposiveness without a purpose”: the form of the object seems arranged for our cognitive faculties, yet serves no determinate end. In modality, the beautiful is thought of as necessarily pleasing, a necessity that presupposes a “common sense”.
This pleasure comes from the “free play” of imagination and understanding: faced with a beautiful form, the two cognitive faculties harmonise without being bound by any determinate concept.
Kant also distinguishes the beautiful from the sublime. Beauty concerns the bounded form of an object and brings a calm delight; the sublime appears before formless or boundless objects, such as storms at sea or the starry sky. The mathematically sublime arises when magnitude exceeds what imagination can grasp, the dynamically sublime from the overwhelming might of nature. The pleasure of the sublime is indirect: we first feel the inadequacy of imagination and then become aware that the ideas of reason and our moral vocation surpass nature. Strictly speaking, therefore, the sublime lies not in natural objects but in our own minds.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 5, 261, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 美 / 形而上学: Plato
SET @zh = '柏拉图在《会饮篇》中借第俄提玛之口讲述了“爱的阶梯”，以此说明美的形而上学地位。爱欲起初指向某一个美的身体，继而认识到一切身体之美是同一种美，再上升到灵魂之美、习俗与法律之美、知识之美，最后在“美的汪洋大海”面前，忽然看见“美本身”。
美本身具有与一切美的事物不同的特征：它永恒存在，不生不灭、不增不减；它不是在某方面美而在另一方面丑，不是此时美而彼时丑，也不是对某些人美而对另一些人丑；它不显现为一张脸、一双手或任何属于身体的东西，也不是某种言辞或某种知识，而是“自身依据自身、永远与自身同一”的。一切美的事物之所以美，是因为它们“分有”了美本身，而它们的生灭不会使美本身有丝毫改变。
《大希庇阿斯篇》以否定的方式指向同一结论：苏格拉底追问“美是什么”，对方先后给出“美的少女”“黄金”“恰当”“有用”“视觉和听觉带来的快感”等回答，都被一一驳倒，因为它们只是美的事例或伴随条件，不能说明一切美的东西所共有的那个美。
在《斐德罗篇》中，柏拉图又指出，在诸理念之中，唯有美在感性世界里保留了最鲜明的影像，因此最能唤起灵魂对理念世界的回忆。美由此成为从可感世界通往可知世界的桥梁。在柏拉图那里，美首先不是一种感受，而是一个实在的理念，它比美的事物更加真实。';
SET @en = 'In the Symposium Plato has Diotima describe the “ladder of love” in order to show the metaphysical standing of beauty. Love is first drawn to one beautiful body, then comes to see that the beauty of all bodies is one and the same, rises to the beauty of souls, of practices and laws, and of knowledge, and finally, before the “great sea of beauty”, suddenly beholds “beauty itself”.
Beauty itself differs from every beautiful thing. It always is, neither coming to be nor passing away, neither waxing nor waning; it is not beautiful in one respect and ugly in another, beautiful at one time and not at another, or beautiful to some and ugly to others; it does not appear as a face or hands or anything bodily, nor as a speech or a piece of knowledge, but is “itself by itself with itself, always one in form”. All beautiful things are beautiful because they “participate” in beauty itself, and their coming to be and passing away make no difference to it.
The Greater Hippias points to the same conclusion negatively. Socrates asks “what is the beautiful?”, and his interlocutor offers “a beautiful maiden”, “gold”, “the appropriate”, “the useful” and “pleasure through sight and hearing”, all of which are refuted, because they are only instances or accompanying conditions of beauty and cannot explain the beauty common to all beautiful things.
In the Phaedrus Plato adds that, of all the Forms, beauty alone keeps the clearest image in the sensible world, so it is the most able to awaken the soul’s recollection of the world of Forms. Beauty thus becomes the bridge from the sensible to the intelligible. For Plato beauty is first of all not a feeling but a real Form, more real than the beautiful things that share in it.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 21, 260, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 美 / 认识论: Hume
SET @zh = '休谟在《论趣味的标准》（1757）中面对一个认识论上的困境：一方面，人们常说“趣味无可争辩”，美不是事物本身的性质，只存在于观赏者的心中，每个人的感受对他自己来说都是真实的；另一方面，人们又普遍承认，把奥格尔比与弥尔顿相提并论是荒谬的，这说明趣味判断并非完全任意。
他的解决办法是：美的规则不是先天推出的，而是来自经验，即来自对“在一切时代和国家都普遍令人愉悦的东西”的观察。荷马两千年前在雅典和罗马令人愉悦，今天在巴黎和伦敦仍受赞赏，这种经久不衰的赞赏就是检验。但由于人的感官和心境并不总处于理想状态，许多人的感受会偏离这些规则。
因此，趣味的标准体现在“真正的评判者”身上。这样的批评家需要具备五种品质：精细的感受力、在特定艺术上的实践、比较的经验、不带偏见，以及健全的理智。休谟借《堂吉诃德》中桑丘两位亲戚品酒的故事说明精细的感受力：他们一人尝出皮革味，一人尝出铁味，众人嘲笑他们，最后却在酒桶底部找到一把拴着皮绳的旧钥匙。
这样，休谟在承认美依赖于情感的同时，为趣味判断找到了经验上的客观性：当具备上述品质的批评家达成一致时，他们的共同裁决就是趣味和美的真正标准。他也承认，由年龄、性情以及时代和国家风尚造成的偏好差异无法完全消除，在这类差异之间无所谓对错。';
SET @en = 'In “Of the Standard of Taste” (1757) Hume faces an epistemological dilemma. On the one hand, “there is no disputing about taste”: beauty is no quality in things themselves but exists only in the mind that contemplates them, and each person’s sentiment is real to that person. On the other hand, everyone agrees that it would be absurd to rank Ogilby with Milton, which shows that judgements of taste are not wholly arbitrary.
His solution is that the rules of art are not fixed by a priori reasoning but come from experience, from observing “what has been universally found to please in all countries and in all ages”. The same Homer who pleased at Athens and Rome two thousand years ago is still admired at Paris and London, and such lasting admiration is the test. But because our organs and frames of mind are not always in their ideal state, many people’s sentiments depart from these rules.
The standard of taste is therefore found in “true judges”. Such critics need five qualities: delicacy of sentiment, practice in a particular art, experience of comparison, freedom from prejudice, and good sense. Hume illustrates delicacy with the story from Don Quixote of Sancho’s two kinsmen tasting wine: one detects a taste of leather, the other of iron; they are ridiculed, until an old key on a leather thong is found at the bottom of the hogshead.
In this way Hume, while granting that beauty depends on sentiment, finds an empirical objectivity for judgements of taste: when critics with these qualities agree, their joint verdict is the true standard of taste and beauty. He also admits that differences in preference arising from age, temperament and the manners of one’s age and country cannot be wholly removed, and between such differences there is no right or wrong.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 127, 262, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 自由 / 本体论: Hume
SET @zh = '休谟在《人性论》第二卷和《人类理解研究》第八章“论自由与必然”中认为，关于自由意志的长期争论主要是一场语词之争，一旦把“必然”和“自由”的含义弄清楚，两者便可以相容。
关于必然，他沿用自己的因果理论：我们在物体中观察到的必然性，只是相似对象之间的恒常结合，以及心灵由其一推断其二的习惯。人类行为同样表现出这种恒常结合：相同的动机在相同的环境中产生相同的行为，历史、政治和日常交往都依赖于对人类行为的这种推断。因此，人的行为与自然事件一样服从必然性。
关于自由，他区分了两种含义。一种是与必然相对立的“无差别的自由”，即没有原因的偶然，这在他看来根本不存在，即使存在也毫无价值。另一种是与强制相对立的“自发的自由”，即“按照意志的决定去行动或不行动的能力”：如果我们选择静止，就可以静止；如果选择行动，就可以行动。除了被囚禁、被锁链束缚的人之外，人人都具有这种自由。
休谟进一步论证，道德责任恰恰要求必然性。赞扬和责备的对象是人的品格，只有当行为出自行为者持久的性格和动机时，才能把它归于这个人；如果行为纯属偶然，与人的品格毫无联系，赏罚便失去了意义。这一立场后来被称为“相容论”，成为现代自由意志讨论中的基本选项之一。';
SET @en = 'In Book II of the Treatise and in Section VIII of the Enquiry concerning Human Understanding, “Of Liberty and Necessity”, Hume argues that the long dispute over free will is largely verbal: once the meanings of “necessity” and “liberty” are made clear, the two turn out to be compatible.
On necessity he applies his theory of causation: the necessity we observe in bodies is nothing but the constant conjunction of similar objects and the mind’s habit of inferring one from the other. Human actions show the same constant conjunction: the same motives in the same circumstances produce the same actions, and history, politics and everyday dealings all depend on inferences of this kind about human conduct. Human actions are therefore as subject to necessity as natural events.
On liberty he distinguishes two senses. The “liberty of indifference”, opposed to necessity, means uncaused chance; in his view it does not exist, and would be worthless if it did. The “liberty of spontaneity”, opposed to constraint, is “a power of acting or not acting, according to the determinations of the will”: if we choose to remain at rest we may, and if we choose to move we also may. This liberty belongs to everyone who is not a prisoner and in chains.
Hume further argues that moral responsibility actually requires necessity. Praise and blame are directed at a person’s character, and an action can be imputed to someone only if it flows from durable traits and motives; if actions were mere chance, unconnected with character, reward and punishment would lose their point. This position, later called “compatibilism”, became one of the standard options in modern debates on free will.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 127, 264, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 语言 / 认识论: Quine
SET @zh = '奎因在《语词和对象》（1960）第二章中设想了一个“彻底翻译”的场景：一位语言学家来到一个从未与外界接触过的部落，没有词典，也没有双语者，只能根据土著说话时可观察的环境，以及他们对问句表示同意或反对的反应来编写翻译手册。
例如，每当一只兔子跑过，土著就说“Gavagai”。语言学家可以在不同情境下指着兔子问“Gavagai？”来检验，最终把它译为“兔子”。奎因把这种以刺激条件为依据的意义称为“刺激意义”，并区分了随当下刺激而决定同意与否的“场合句”和不随当下刺激改变的“固定句”。
但他指出，证据不足以确定唯一的翻译。在同样的刺激条件下，“Gavagai”同样可以译为“兔子的未分离部分”“兔子的时间段”或“兔性的显现”，只要相应地调整对复数、同一性等语法装置的翻译，这些手册都能与全部行为证据相容。这就是“指称的不可测知性”。更进一步的“翻译的不确定性”论题断言：两本彼此不相容的翻译手册可以同样符合说话者的全部言语倾向，而在它们之间并不存在关于“正确意义”的事实。
这一论证的认识论意义在于：意义不是心灵中可以内省的对象，关于语言的知识只能来自对公开行为的观察。奎因由此批评把意义看作陈列在心灵中的展品的“博物馆神话”，把语义学置于行为主义和自然主义的框架之中。后来戴维森的“彻底解释”和宽容原则正是对这一思路的继承与改造。';
SET @en = 'In chapter 2 of Word and Object (1960) Quine imagines a case of “radical translation”: a linguist arrives among a people never before in contact with outsiders, with no dictionary and no bilinguals, and must build a translation manual solely from the observable circumstances in which the natives speak and from their assent or dissent to queries.
Suppose that whenever a rabbit scurries by, a native says “Gavagai”. The linguist can test this by pointing at rabbits in various situations and asking “Gavagai?”, and may end up translating it as “rabbit”. Quine calls meaning based on such stimulus conditions “stimulus meaning”, and distinguishes “occasion sentences”, whose assent depends on the current stimulation, from “standing sentences”, whose assent does not.
The evidence, however, does not fix a unique translation. Under exactly the same stimulus conditions “Gavagai” could be rendered as “undetached rabbit part”, “rabbit stage” or “rabbithood manifesting itself”, and, given compensating adjustments in how plurals, identity and similar devices are translated, each such manual fits all the behavioural evidence. This is the “inscrutability of reference”. The stronger thesis of the “indeterminacy of translation” says that two mutually incompatible manuals can fit all of a speaker’s verbal dispositions equally well, and there is no fact of the matter about which gives the “right meaning”.
The epistemological upshot is that meanings are not objects in the mind open to introspection, and knowledge of language can come only from observing public behaviour. Quine thus attacks the “museum myth” of meanings as exhibits in the mind and places semantics within a behaviourist and naturalist framework. Davidson’s later “radical interpretation” and principle of charity inherited and reworked this line of thought.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 170, 268, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 语言 / 形而上学: Kripke
SET @zh = '克里普克在《维特根斯坦论规则与私人语言》（1982）中提出一个怀疑论悖论：是什么事实使得一个人用一个词意指这个东西，而不是别的东西？
他的例子是加法。假设我过去从未计算过大于 57 的数，现在被问到“68 + 57 = ?”，我回答“125”。怀疑者提出：也许我过去用“plus”所意指的不是加法，而是“quus”——当两个数都小于 57 时，结果与加法相同，否则结果一律为 5。按照这种解释，我过去的意图要求我回答“5”。问题在于，有什么事实能够表明我过去意指的是加法而不是 quus？
克里普克逐一考察了可能的候选事实：我过去的行为是有限的，与两种解释都相容；我的心理意象或内在感受无法决定它对无穷多情形的要求；我的倾向（我会怎样回答）只是描述性的，无法说明我“应当”怎样回答，而且倾向本身也是有限的、可能出错的。结论是：不存在任何构成“意指”的事实，意义的规范性无法在事实中找到根据。
他认为维特根斯坦给出的是一种“怀疑论的解决”：不再寻找意义的真值条件，而是描述“断定条件”，即在什么情况下我们有资格说某人意指加法。答案在于共同体：当一个人的回答与共同体其他成员的回答一致时，共同体就承认他掌握了这条规则。由此可以推出私人语言的不可能：孤立的个人无法区分“遵守规则”和“以为自己在遵守规则”。这一对意义事实的形而上学怀疑，引发了关于规则遵循、意义的规范性以及意向内容的大量讨论。';
SET @en = 'In Wittgenstein on Rules and Private Language (1982) Kripke poses a sceptical paradox: what fact makes it the case that someone means one thing rather than another by a word?
His example is addition. Suppose I have never computed with numbers larger than 57, and I am now asked “68 + 57 = ?”. I answer “125”. A sceptic suggests that by “plus” I may in the past have meant not addition but “quus”, which agrees with addition when both numbers are below 57 and otherwise always gives 5. On that reading my past intentions require the answer “5”. What fact shows that I meant addition and not quus?
Kripke examines the candidate facts one by one. My past behaviour is finite and fits both readings. My mental images or inner feelings cannot settle what is required in infinitely many cases. My dispositions, what I would answer, are merely descriptive and cannot say what I ought to answer; besides, they too are finite and liable to error. The conclusion is that there is no fact that constitutes meaning, and the normativity of meaning cannot be grounded in facts.
He reads Wittgenstein as offering a “sceptical solution”: instead of looking for truth conditions of meaning, we describe assertibility conditions, the circumstances in which we are entitled to say that someone means addition. The answer lies with the community: when a person’s answers agree with those of other members, the community credits him with grasping the rule. The impossibility of a private language follows, since an isolated individual cannot distinguish following a rule from thinking he is following it. This metaphysical scepticism about facts of meaning set off extensive debate on rule-following, the normativity of meaning and intentional content.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 131, 266, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 逻辑 / 认识论: J. S. Mill
SET @zh = '密尔在《逻辑体系》（1843）中坚持彻底的经验论：一切真正的知识，包括数学和逻辑的知识，最终都来自经验和归纳。
他首先质疑三段论的认识价值。在“凡人皆有死，苏格拉底是人，所以苏格拉底有死”中，如果大前提已经断定所有人都会死，它就已经包含了结论，三段论便成了循环论证；如果不包含，大前提就无法得到确证。密尔认为，真正的推理是从特殊到特殊：我们从过去观察到的人都会死，直接推出苏格拉底会死。一般命题只是对这类推论的“备忘录”和登记，三段论的作用在于检验和整理推理，而不是提供新的知识。
对于数学，他主张“2 + 1 = 3”这样的算术真理是关于物理对象聚合方式的经验概括：任何三个物体都可以被分成两个和一个。几何公理同样是从对空间的经验中概括出来的，它们之所以显得必然，只是因为相关的经验极其普遍，而且从未被推翻。
对于逻辑规律，密尔认为矛盾律和排中律同样是“最早、最熟悉的经验概括”：我们一再观察到，相信与不相信、光明与黑暗这类互相排斥的状态不能同时存在。
归纳本身的根据是“自然齐一性”原则，而这一原则也是从较低层次的归纳中逐步确立起来的。密尔还为发现因果关系提出了五种实验方法：求同法、求异法、求同求异并用法、剩余法和共变法。他的经验主义逻辑观后来受到弗雷格和胡塞尔对“心理主义”的批评，但在今天关于逻辑和数学是否可以修正的讨论中仍有回响。';
SET @en = 'In A System of Logic (1843) Mill defends a thoroughgoing empiricism: all real knowledge, including knowledge of mathematics and logic, ultimately comes from experience and induction.
He first questions the epistemic value of the syllogism. In “All men are mortal; Socrates is a man; therefore Socrates is mortal”, if the major premise already asserts that all men are mortal, it already contains the conclusion and the syllogism begs the question; if it does not, the major premise cannot be established. Real inference, Mill argues, is from particulars to particulars: from the observed deaths of men in the past we infer directly that Socrates will die. General propositions are merely “memoranda” and registers of such inferences, and the syllogism serves to check and organise reasoning, not to supply new knowledge.
On mathematics, he holds that arithmetical truths such as “2 + 1 = 3” are empirical generalisations about how physical objects can be grouped: any three objects can be separated into two and one. Geometrical axioms are likewise generalised from experience of space; they seem necessary only because the relevant experience is extremely common and has never been contradicted.
On the laws of logic, Mill treats the principle of contradiction and the law of excluded middle as “among our first and most familiar generalisations from experience”: we have repeatedly observed that mutually exclusive states, such as belief and disbelief or light and darkness, cannot coexist.
Induction itself rests on the principle of the uniformity of nature, and this principle too is established step by step from lower-level inductions. Mill also set out five experimental methods for discovering causes: the methods of agreement, of difference, the joint method of agreement and difference, the method of residues, and the method of concomitant variations. His empiricist view of logic was later attacked by Frege and Husserl as “psychologism”, but it still echoes in current debates about whether logic and mathematics are revisable.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 65, 272, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 知识 / 本体论: Gettier
SET @zh = '盖梯尔在 1963 年发表的三页论文《得到辩护的真信念是知识吗？》中，为“知识”的传统分析提供了反例。按照传统分析（常被追溯到柏拉图的《泰阿泰德篇》），S 知道 p，当且仅当：p 为真；S 相信 p；S 相信 p 是得到辩护的。
盖梯尔接受两个前提：一个人可以对一个假命题拥有得到辩护的信念；如果 S 有辩护地相信 p，并从 p 正确地推出 q 而接受 q，那么 S 对 q 的信念也是有辩护的。
第一个例子：史密斯和琼斯申请同一份工作。史密斯有充分证据相信“琼斯会得到这份工作，并且琼斯口袋里有十枚硬币”，并由此推出“将得到这份工作的人口袋里有十枚硬币”。实际上，得到工作的是史密斯本人，而他自己口袋里恰好也有十枚硬币，只是他并不知道。于是他的结论为真、被他相信、并且得到辩护，但他显然并不知道它。
第二个例子：史密斯有证据相信“琼斯拥有一辆福特车”，于是随意挑选了一个地名，推出析取命题“要么琼斯拥有一辆福特车，要么布朗在巴塞罗那”。事实上琼斯并没有福特车，但布朗恰好在巴塞罗那。这个析取命题为真、被相信、得到辩护，却不是知识。
这些例子表明，信念之真与它的辩护之间可能只是碰巧相合。此后，“盖梯尔问题”引出了大量尝试：增加“不依赖假前提”的条件、“不可废止性”条件、因果理论、可靠主义、敏感性与安全性条件，以及威廉姆森“知识优先”的主张，即认为知识本身不可分析，而应当作为解释信念和证据的出发点。';
SET @en = 'In “Is Justified True Belief Knowledge?”, a three-page paper published in 1963, Gettier produced counterexamples to the traditional analysis of knowledge. On that analysis, often traced back to Plato’s Theaetetus, S knows that p if and only if p is true, S believes that p, and S is justified in believing that p.
Gettier accepts two premises: one can be justified in believing a false proposition; and if S is justified in believing p, correctly deduces q from p and accepts q on that basis, then S is justified in believing q.
In the first case, Smith and Jones have applied for the same job. Smith has strong evidence that “Jones will get the job, and Jones has ten coins in his pocket”, and infers that “the man who will get the job has ten coins in his pocket”. In fact Smith himself gets the job, and, unknown to him, he too has ten coins in his pocket. His conclusion is true, believed and justified, yet he plainly does not know it.
In the second case, Smith has evidence that “Jones owns a Ford”, and, choosing a place name at random, infers the disjunction “Either Jones owns a Ford, or Brown is in Barcelona”. Jones does not in fact own a Ford, but Brown happens to be in Barcelona. The disjunction is true, believed and justified, but it is not knowledge.
The cases show that the truth of a belief and its justification may coincide merely by luck. The “Gettier problem” prompted a long series of responses: adding a “no false lemmas” condition or a defeasibility condition, causal theories, reliabilism, sensitivity and safety conditions, and Williamson’s “knowledge first” view, according to which knowledge cannot be analysed and should instead serve as the starting point for explaining belief and evidence.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, @p_gettier, 257, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 公共选择学派: Buchanan
SET @zh = '布坎南的基本主张是把经济学的分析方法运用到政治决策上，即“没有浪漫的政治”。传统福利经济学在发现市场失灵之后，往往默认政府是一个全知而仁慈的纠正者；布坎南则认为，选民、政治家和官僚与市场中的人一样，都是追求自身利益的个人，只是面对的约束条件不同。因此，在用政府干预纠正市场失灵时，必须同时考虑“政府失灵”。
在与塔洛克合著的《同意的计算》（1962）中，他分析了集体决策规则的选择。一项规则的总成本由两部分组成：
C(N) = E(N) + D(N)
其中 N 为通过一项集体决策所需的同意人数，E(N) 为外部成本，即决策违背自己意愿时所承受的损失，随 N 的增加而下降；D(N) 为决策成本，即谈判和达成一致所需的时间和资源，随 N 的增加而上升；C(N) 为总成本。最优的表决规则 N* 使 C(N) 最小。性质不同的问题适合不同的规则：涉及基本权利的问题应当采用接近一致同意的规则，日常事务则可以采用简单多数。
这一分析导向他所说的“宪政经济学”：区分在既定规则下进行选择的“立宪后层面”，和选择规则本身的“立宪层面”。由于在制定规则时，人们不确定自己将来会处于什么位置，较容易就公平的规则达成一致。因此，改革的重点应在于约束政府的规则，例如平衡预算要求和税收限制等。
在与瓦格纳合著的《赤字中的民主》（1977）中，他批评凯恩斯主义政策在民主政治中的不对称性：政治家乐于在衰退时增加开支、减少税收，却很少在繁荣时削减开支、增加税收，长期结果是持续的赤字和政府规模的扩张。1986 年，布坎南因发展了经济与政治决策理论的契约和宪法基础而获得诺贝尔经济学奖。';
SET @en = 'Buchanan’s basic claim is that the analytical methods of economics should be applied to political decision-making, giving “politics without romance”. Traditional welfare economics, having identified market failures, tended to assume that government is an omniscient and benevolent corrector; Buchanan argued that voters, politicians and bureaucrats, like people in markets, are individuals pursuing their own interests under different constraints. Any proposal to correct market failure by government intervention must therefore also take “government failure” into account.
In The Calculus of Consent (1962), written with Tullock, he analysed the choice of rules for collective decisions. The total cost of a decision rule has two parts:
C(N) = E(N) + D(N)
where N is the number of people whose agreement is required to pass a collective decision; E(N) is the external cost, the loss a person suffers when a decision goes against his wishes, which falls as N rises; D(N) is the decision-making cost, the time and resources needed to bargain and reach agreement, which rises with N; and C(N) is the total cost. The optimal voting rule N* minimises C(N). Different kinds of issues call for different rules: matters touching basic rights call for rules close to unanimity, while routine matters can be settled by simple majority.
This analysis leads to what he called “constitutional economics”, which separates the post-constitutional level, where choices are made under given rules, from the constitutional level, where the rules themselves are chosen. Because people choosing rules are uncertain about their own future positions, they find it easier to agree on fair rules. Reform should therefore focus on rules that constrain government, such as balanced-budget requirements and limits on taxation.
In Democracy in Deficit (1977), written with Wagner, he criticised the asymmetry of Keynesian policy in democratic politics: politicians gladly raise spending and cut taxes in a recession but rarely cut spending and raise taxes in a boom, so the long-run result is persistent deficits and a growing state. In 1986 Buchanan received the Nobel Memorial Prize in Economic Sciences for his development of the contractual and constitutional bases for the theory of economic and political decision-making.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, @p_buchanan, 167, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 行为经济学: Thaler
SET @zh = '塞勒的研究从一系列与标准经济理论不符的“异象”出发，系统地把心理学引入经济学。他认为现实中的人与理论中的“经济人”不同，具有有限理性、有限意志力和有限自利。
“心理账户”是他最有代表性的概念：人们会把钱分配到不同的心理账户中，并按不同规则对待，而不是把所有财富看作可以完全相互替代的整体。例如，同样是 1000 元，意外得来的奖金往往比工资更容易被花掉；人们会一边保留低息存款，一边背负高息的信用卡债务。
“禀赋效应”指人们对已经拥有的东西估价更高。在他与卡尼曼、克内奇所做的马克杯实验中，随机得到杯子的学生所要求的卖价，大约是没有得到杯子的学生愿意支付的买价的两倍，而按照标准理论，两者应当大致相同。这一现象可以用损失厌恶来解释：放弃所有物被感受为损失，而损失的分量大于同等数量的收益。
在跨期选择上，塞勒与谢弗林提出了“计划者—执行者”模型：人的内部有一个着眼长远的计划者和一个只顾眼前的执行者，自我控制问题由此产生。在此基础上，他与贝纳茨设计了“明天储蓄更多”计划：员工事先承诺把未来加薪的一部分自动转入养老储蓄，从而避免当期收入减少带来的损失感，这一设计显著提高了储蓄率。
在与桑斯坦合著的《助推》（2008）中，他提出“自由意志家长主义”：在不禁止任何选项、也不显著改变经济激励的前提下，通过默认选项、信息呈现方式等“选择架构”的设计，帮助人们做出对自己更有利的决定。2017 年，塞勒因对行为经济学的贡献获得诺贝尔经济学奖。';
SET @en = 'Thaler’s research began from a series of “anomalies” that standard economic theory could not explain, and systematically brought psychology into economics. Real people, he argues, differ from the “economic man” of theory: they have bounded rationality, bounded willpower and bounded self-interest.
“Mental accounting” is his best-known concept. People assign money to different mental accounts and treat each by different rules, instead of regarding all their wealth as fully interchangeable. A windfall bonus, for example, is spent more readily than the same sum earned as salary, and people keep low-interest savings while carrying high-interest credit card debt.
The “endowment effect” is the tendency to value things more once one owns them. In the mug experiments he ran with Kahneman and Knetsch, students randomly given a mug asked about twice as much to sell it as students without a mug were willing to pay for one, although standard theory predicts the two amounts should be roughly equal. Loss aversion explains the gap: giving up a possession is felt as a loss, and losses weigh more than equal gains.
On choice over time, Thaler and Shefrin proposed a “planner–doer” model in which a far-sighted planner and a short-sighted doer coexist within one person, giving rise to problems of self-control. Building on this, he and Benartzi designed the “Save More Tomorrow” programme, in which employees commit in advance to channel part of future pay rises automatically into retirement saving, avoiding the felt loss of a cut in current pay; the scheme raised saving rates substantially.
In Nudge (2008), written with Sunstein, he advocates “libertarian paternalism”: without forbidding any option or significantly changing economic incentives, the design of “choice architecture”, such as default options and the way information is presented, can help people make decisions that are better for them. Thaler received the Nobel Memorial Prize in Economic Sciences in 2017 for his contributions to behavioural economics.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, @p_thaler, 163, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- 意识形态 / 自由主义: J. S. Mill
SET @zh = '密尔在《论自由》（1859）中讨论的不是意志自由，而是“社会所能合法施加于个人的权力的性质和限度”。他认为在民主时代，威胁自由的不仅是专制的政府，还有“多数的暴政”，即社会通过舆论和习俗对不同意见和生活方式施加的压制。
为此他提出“伤害原则”：人类之所以有理由个别地或集体地干涉任何成员的行动自由，唯一的目的是自我保护；在文明社会中，违背一个成员的意志而正当地对他行使权力，唯一的目的是防止对他人造成伤害。一个人自身的好处，无论是身体上的还是道德上的，都不足以构成干涉的正当理由。在只涉及自身的事务上，个人是自己的主权者。
在思想和讨论自由方面，他给出了几层论证：被压制的意见可能是正确的，压制它就等于假定自己不可能出错；即使它是错误的，也可能包含一部分真理；即使公认的意见完全正确，如果不经受反驳，它也会变成“僵死的教条”，人们既不理解它的根据，也感受不到它的意义。
在个性方面，密尔主张人不应当被动地按照习俗生活，而应当运用观察、推理、判断和自我控制等能力，自主地塑造自己的生活方式。个性的多样性和各种“生活实验”，对个人的幸福和社会的进步都是必要的。
他的自由主义以功利主义为基础，但他所说的功利是“最广义的功利，以人作为进步性存在的永久利益为根据”。这种对个人自由、言论自由和社会宽容的系统辩护，成为古典自由主义向现代自由主义过渡的重要文本。';
SET @en = 'In On Liberty (1859) Mill is concerned not with freedom of the will but with “the nature and limits of the power which can be legitimately exercised by society over the individual”. In a democratic age, he argues, liberty is threatened not only by despotic governments but by the “tyranny of the majority”, the pressure that society exerts through opinion and custom on dissenting views and ways of life.
He therefore proposes the “harm principle”: the sole end for which mankind are warranted, individually or collectively, in interfering with the liberty of action of any of their number is self-protection; the only purpose for which power can be rightfully exercised over any member of a civilised community, against his will, is to prevent harm to others. His own good, either physical or moral, is not a sufficient warrant. Over matters that concern only himself, the individual is sovereign.
On freedom of thought and discussion he gives several arguments. A silenced opinion may be true, and to suppress it is to assume one’s own infallibility; even if it is false, it may contain a portion of truth; and even if the received opinion is wholly true, unless it is contested it becomes a “dead dogma”, held without understanding of its grounds or feeling for its meaning.
On individuality, Mill holds that people should not live passively by custom but should use their powers of observation, reasoning, judgement and self-control to shape their own way of life. Diversity of character and “experiments of living” are necessary both for individual happiness and for social progress.
His liberalism rests on utilitarianism, but on “utility in the largest sense, grounded on the permanent interests of man as a progressive being”. This systematic defence of individual liberty, free speech and social toleration became a key text in the transition from classical to modern liberalism.';
INSERT INTO contents (content, content_en, created_at, updated_at, like_count, order_index, status, version, philosopher_id, school_id, user_id) VALUES (@zh, @en, NOW(6), NOW(6), 0, 0, 0, 1, 65, 29, 1);
INSERT INTO contents_translation (content_id, language_code, content_en, created_at, updated_at) VALUES (LAST_INSERT_ID(), 'en', @en, NOW(6), NOW(6));

-- =====================================================================
-- G. Consistency
-- =====================================================================

-- contents.content_en mirrors the translation table the API reads
UPDATE contents c
  JOIN contents_translation t ON t.content_id = c.id AND t.language_code = 'en'
   SET c.content_en = t.content_en
 WHERE NOT (c.content_en <=> t.content_en);

-- Visibility requires a philosopher_school link for every (philosopher, school) pair that has cards
DELETE FROM philosopher_school;
INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT philosopher_id, school_id FROM contents
 WHERE philosopher_id IS NOT NULL AND school_id IS NOT NULL;
COMMIT;
