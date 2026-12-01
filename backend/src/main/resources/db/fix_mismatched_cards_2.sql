-- 第二轮：按流派说明改写仍然答非所问的卡片，并把答在邻流派上的卡片挪过去。
SET NAMES utf8mb4;
START TRANSACTION;
UPDATE contents SET content = '看见太阳只有盘子那么大，是跟着感觉走，把显现当成了事物本身。斯宾诺莎用这一类错误来分档：我们究竟凭什么算是知道。
第一档是意见或想象，来自零散的感官和传闻。它能够应付眼前，下一眼却可以把它推翻。第二档是理性，抓住事物共有的性质和必然联系，由共同概念推出来，不再依赖这一次的视角。第三档是直观，直接把握一件事怎样从神或自然的本性里推出。
只有后两档配得上知识。第一档同时解释人为什么觉得自己在自由选择：人意识到欲望，看不到产生欲望的原因。知道一件事，就是把它放回那条必然的链条，而不是再堆积彼此无关的印象。', content_en = 'Seeing the sun as no larger than a dish is taking an appearance for the thing. Spinoza uses errors of that kind to sort the ways we count as knowing.
The first grade is opinion or imagination, drawn from scattered sensation and hearsay. It can handle the moment, and the next glance can overturn it. The second is reason, which grasps what things have in common and how they are necessarily connected, inferred from common notions and no longer tied to this particular viewpoint. The third is intuition, a direct grasp of how a thing follows from the nature of God or nature.
Only the latter two deserve the name of knowledge. The first also explains why people take themselves to choose freely: they are aware of the desire and not of the cause that produced it. To know something is to set it back into that necessary chain, rather than to pile up impressions that have nothing to do with one another.', updated_at = NOW(6) WHERE id = 4;
UPDATE contents_translation SET content_en = 'Seeing the sun as no larger than a dish is taking an appearance for the thing. Spinoza uses errors of that kind to sort the ways we count as knowing.
The first grade is opinion or imagination, drawn from scattered sensation and hearsay. It can handle the moment, and the next glance can overturn it. The second is reason, which grasps what things have in common and how they are necessarily connected, inferred from common notions and no longer tied to this particular viewpoint. The third is intuition, a direct grasp of how a thing follows from the nature of God or nature.
Only the latter two deserve the name of knowledge. The first also explains why people take themselves to choose freely: they are aware of the desire and not of the cause that produced it. To know something is to set it back into that necessary chain, rather than to pile up impressions that have nothing to do with one another.', updated_at = NOW(6) WHERE content_id = 4 AND language_code = 'en';
UPDATE contents SET content = '知识若只是心灵里的一幅图画，它和所画的世界就永远隔着一层。黑格尔把这层隔拆掉：知道，是精神在自己外化出去的东西里认出自己。
概念在逻辑中的运动、理念在自然中的外化、自由意识在历史中的进展，是同一次认识的三段，不是三门并列的学问。感性确定性以为眼前这个“这一个”最具体，一说出口就只剩下共相。意识因此被逼着往前走，直到概念不再是贴在事物上的标签，而是事物得以是其所是的形式。
知识不是后来加到一个已经完成的世界上的。世界展开到能够被理解，和理解展开到与世界重合，是一件事。绝对知识指的就是这个重合，不是一份关于一切事实的清单。', content_en = 'If knowledge were only a picture in the mind, it would remain separated from the world it pictures. Hegel removes that separation. To know is spirit recognising itself in what it has externalised.
The movement of concepts in logic, the externalisation of the idea in nature, and the advance of the consciousness of freedom in history are three stretches of one act of knowing, not three subjects taught side by side. Sense-certainty takes the this here and now to be the most concrete thing, and the moment it is said, only a universal is left. Consciousness is driven onward until the concept is no longer a label stuck onto things but the form by which they are what they are.
Knowledge is not added afterwards to a world already finished. The world becoming intelligible and understanding coming to coincide with the world are one happening. Absolute knowing is that coincidence, not an inventory of every fact.', updated_at = NOW(6) WHERE id = 6;
UPDATE contents_translation SET content_en = 'If knowledge were only a picture in the mind, it would remain separated from the world it pictures. Hegel removes that separation. To know is spirit recognising itself in what it has externalised.
The movement of concepts in logic, the externalisation of the idea in nature, and the advance of the consciousness of freedom in history are three stretches of one act of knowing, not three subjects taught side by side. Sense-certainty takes the this here and now to be the most concrete thing, and the moment it is said, only a universal is left. Consciousness is driven onward until the concept is no longer a label stuck onto things but the form by which they are what they are.
Knowledge is not added afterwards to a world already finished. The world becoming intelligible and understanding coming to coincide with the world are one happening. Absolute knowing is that coincidence, not an inventory of every fact.', updated_at = NOW(6) WHERE content_id = 6 AND language_code = 'en';
UPDATE contents SET content = '一堆还没被归到一起的感觉，还不是一个对象。冷、硬、前后相续，若没有办法把它们算成同一个东西的状态，就只是一阵一阵的刺激。康德说明的是，我们能够知道的对象是怎样成形的。
空间和时间先规定一切显现的格式：内感无不在时间中，外感无不在空间中。知性再用范畴去统摄这些材料，其中有实体、因果和量。没有范畴的直观是盲的，没有直观的概念是空的。因果不是从反复出现里再发现出来的一条规律，而是把前后相继认成同一个对象的变化时所必须使用的规则。
经验知识之所以对所有经验者成立，是因为这些形式是共同的，不是因为我们碰到了形式之外的物自身。物自身可以被想，不能被知道。知道一件事，就是它已经在这些形式里站成了一个现象。', content_en = 'A heap of sensation that has not yet been gathered is not yet an object. Cold, hardness, one moment after another, remain a series of stimuli unless there is a way to count them as states of one thing. What Kant sets out is how an object we can know gets its shape.
Space and time first fix the form of every appearance: nothing inner is outside time, nothing outer is outside space. The understanding then orders this material under categories, among them substance, cause and quantity. Intuitions without concepts are blind, and concepts without intuitions are empty. Causality is not an extra law noticed after repetitions have piled up. It is the rule that has to be used if succession is to be taken as change in one object.
Empirical knowledge holds for every subject of experience because these forms are shared, not because we reach a thing in itself beyond the forms. The thing in itself can be thought. It cannot be known. To know something is for it already to stand as an appearance within these forms.', updated_at = NOW(6) WHERE id = 106;
UPDATE contents_translation SET content_en = 'A heap of sensation that has not yet been gathered is not yet an object. Cold, hardness, one moment after another, remain a series of stimuli unless there is a way to count them as states of one thing. What Kant sets out is how an object we can know gets its shape.
Space and time first fix the form of every appearance: nothing inner is outside time, nothing outer is outside space. The understanding then orders this material under categories, among them substance, cause and quantity. Intuitions without concepts are blind, and concepts without intuitions are empty. Causality is not an extra law noticed after repetitions have piled up. It is the rule that has to be used if succession is to be taken as change in one object.
Empirical knowledge holds for every subject of experience because these forms are shared, not because we reach a thing in itself beyond the forms. The thing in itself can be thought. It cannot be known. To know something is for it already to stand as an appearance within these forms.', updated_at = NOW(6) WHERE content_id = 106 AND language_code = 'en';
UPDATE contents SET content = '医生写下“这是精神病”。这句话并不报告一个早就等在那里的自然种类。它在执行一套规则：谁有权开口，哪些行为算症状，哪些人因此被隔离开。福柯把谈论知识看成这种规则的实行。
一个时代里能被当作知识接受的说法，有它的形成条件。考古学描述这些条件，不去追问说话的人私下想表达什么。谱系学再看这些条件怎样在医院、监狱和学校的登记、检查里稳定下来。称一个人正常或不正常，是把人放进一份可以管理的分类，同时赋予这句话以真的地位。
所以谈论知识，表达的不是一条与权力无关的事实，而是一种已经被授权的划分。划分可以改，因为当初把它立起来的那些实践并不是唯一可能的实践。', content_en = 'A doctor writes, "this is mental illness". The sentence does not report a natural kind that was waiting to be found. It carries out a rule: who may speak, which acts count as symptoms, which people are then set apart. Foucault treats talk of knowledge as the exercise of such rules.
What can be accepted as knowledge in a given age has conditions of formation. Archaeology describes those conditions and does not ask what the speaker privately meant. Genealogy then looks at how the conditions settle into the registers and examinations of hospitals, prisons and schools. To call someone normal or abnormal is to place a person in a classification that can be administered, and at the same time to give the sentence the status of truth.
Talk of knowledge therefore expresses a division that has been authorised, not a fact with nothing to do with power. The division can be changed, because the practices that set it up were not the only practices possible.', updated_at = NOW(6) WHERE id = 107;
UPDATE contents_translation SET content_en = 'A doctor writes, "this is mental illness". The sentence does not report a natural kind that was waiting to be found. It carries out a rule: who may speak, which acts count as symptoms, which people are then set apart. Foucault treats talk of knowledge as the exercise of such rules.
What can be accepted as knowledge in a given age has conditions of formation. Archaeology describes those conditions and does not ask what the speaker privately meant. Genealogy then looks at how the conditions settle into the registers and examinations of hospitals, prisons and schools. To call someone normal or abnormal is to place a person in a classification that can be administered, and at the same time to give the sentence the status of truth.
Talk of knowledge therefore expresses a division that has been authorised, not a fact with nothing to do with power. The division can be changed, because the practices that set it up were not the only practices possible.', updated_at = NOW(6) WHERE content_id = 107 AND language_code = 'en';
UPDATE contents SET content = '同一段海岸，墨卡托投影和等积投影画出来的形状并不一样，两张图却都能用于航行或比较面积。古德曼用这种分歧追问：说一个描述是对的，说的究竟是什么。
对，不是与一个不带任何分类的世界相符合。符号系统先决定什么算一个对象、什么算同一种类。构成、加权、排序、省掉细节、换一种投影，都是在制作版本。绿蓝悖论把这一点压到归纳上：同样的观察，换一套谓词，就支持另一条规律。哪些谓词可以拿来投射，是在长期使用里定着的，不是世界单独发下来的。
因此“知道”或“说得对”只在一个版本内部有意义。内部要连贯，要经得起这个版本所承认的检验，并且能把事情做成。换一个版本，同一句话可以不再是知识。标准随符号系统一起被规定，并不是随便怎么说都算数。', content_en = 'The same stretch of coast has one shape on a Mercator chart and another on an equal-area chart, and both charts can be used, one for sailing and one for comparing areas. Goodman uses that divergence to ask what is being said when a description is called right.
Rightness is not a match with a world that carries no classification of its own. A symbol system first decides what counts as an object and what counts as one kind. Composing, weighting, ordering, dropping detail, changing the projection, are ways of making a version. The grue paradox presses the point onto induction: the same observations, under another set of predicates, support another regularity. Which predicates may be projected is entrenched by long use. It is not issued by the world alone.
"Knowing" or "getting it right" therefore has a sense only inside a version. The version has to cohere, to survive the tests it itself recognises, and to get things done. In another version the same sentence can fail to be knowledge. The standard is fixed together with the symbol system. Not every way of speaking counts.', updated_at = NOW(6) WHERE id = 123;
UPDATE contents_translation SET content_en = 'The same stretch of coast has one shape on a Mercator chart and another on an equal-area chart, and both charts can be used, one for sailing and one for comparing areas. Goodman uses that divergence to ask what is being said when a description is called right.
Rightness is not a match with a world that carries no classification of its own. A symbol system first decides what counts as an object and what counts as one kind. Composing, weighting, ordering, dropping detail, changing the projection, are ways of making a version. The grue paradox presses the point onto induction: the same observations, under another set of predicates, support another regularity. Which predicates may be projected is entrenched by long use. It is not issued by the world alone.
"Knowing" or "getting it right" therefore has a sense only inside a version. The version has to cohere, to survive the tests it itself recognises, and to get things done. In another version the same sentence can fail to be knowledge. The standard is fixed together with the symbol system. Not every way of speaking counts.', updated_at = NOW(6) WHERE content_id = 123 AND language_code = 'en';
UPDATE contents SET content = '《〈政治经济学批判〉序言》里有一句颠倒：不是人们的意识决定人们的存在，相反，是人们的社会存在决定人们的意识。马克思用它规定什么才算基本的存在。
意识不是一种可以脱离身体和生产、单独站着的实体。人在生产中结成的关系，使用什么工具、谁占有生产资料，才是社会生活站立于其上的那一层。法律、宗教和哲学是这一层的表现，会随着它改变。说物质第一性，在他这里主要不是一条关于粒子的物理学，而是说社会存在先于并且制约着观念。
人的本质因此也不是单个人身上的一种抽象物，而是社会关系的总和。存在的基本类型，在这套说法里是生产方式，以及由它划分开的阶级位置，而不是心灵与物体两个彼此独立的本体。', content_en = 'The preface to A Contribution to the Critique of Political Economy turns a sentence around: it is not people''s consciousness that determines their existence; their social existence determines their consciousness. Marx uses that reversal to fix what counts as basic existence.
Consciousness is not an entity that could stand apart from bodies and from production. The relations people enter in producing, which tools they use and who owns the means of production, are the level on which social life stands. Law, religion and philosophy are expressions of that level, and they change when it changes. The priority of matter, for him, is not chiefly a thesis about particles. It is the claim that social existence comes before ideas and constrains them.
Human essence is therefore not an abstraction seated in the single person. It is the ensemble of social relations. The basic kinds of existence, on this account, are modes of production and the class positions they mark off, not mind and body as two substances independent of each other.', updated_at = NOW(6) WHERE id = 148;
UPDATE contents_translation SET content_en = 'The preface to A Contribution to the Critique of Political Economy turns a sentence around: it is not people''s consciousness that determines their existence; their social existence determines their consciousness. Marx uses that reversal to fix what counts as basic existence.
Consciousness is not an entity that could stand apart from bodies and from production. The relations people enter in producing, which tools they use and who owns the means of production, are the level on which social life stands. Law, religion and philosophy are expressions of that level, and they change when it changes. The priority of matter, for him, is not chiefly a thesis about particles. It is the claim that social existence comes before ideas and constrains them.
Human essence is therefore not an abstraction seated in the single person. It is the ensemble of social relations. The basic kinds of existence, on this account, are modes of production and the class positions they mark off, not mind and body as two substances independent of each other.', updated_at = NOW(6) WHERE content_id = 148 AND language_code = 'en';
UPDATE contents SET content = '两个人争一句话算不算真，若只能比谁的嗓门大，争论就没有终点。哈贝马斯把终点放在一种话语里：所有相关的人都能发言、都能质疑、不受强制，而这句话仍然得到同意。
真理在这里不是语句贴上一个沉默的事实，而是这种同意所标明的地位。理想言谈情境在现实里到不了。它被当作检验：眼下的一致是不是靠把异议排除掉才换来的。若是，那一致还不算知道。真实性、真诚和正当是不同的有效性主张，不能互相顶替。其中关于事实的那一项，由这种无强制的同意来担保。
证明一个陈述为真的方式，就是把它交给还可以继续反驳的论证，而不是出示一份不再接受追问的权威。', content_en = 'Two people dispute whether a sentence is true. If the only comparison is who speaks loudest, the dispute has no end. Habermas places the end in a discourse where everyone concerned can speak, everyone can object, no one is coerced, and the sentence is still accepted.
Truth here is not a sentence stuck onto a silent fact. It is the status marked by that acceptance. The ideal speech situation is not reached in practice. It is used as a test: was the present agreement bought by shutting objections out? If it was, the agreement is not yet knowledge. Truth, truthfulness and rightness are different validity claims, and one cannot stand in for another. The claim about facts is warranted by acceptance free of coercion.
The way to show that a statement is true is to hand it to argument that can still be answered, not to produce an authority that no longer takes questions.', updated_at = NOW(6) WHERE id = 186;
UPDATE contents_translation SET content_en = 'Two people dispute whether a sentence is true. If the only comparison is who speaks loudest, the dispute has no end. Habermas places the end in a discourse where everyone concerned can speak, everyone can object, no one is coerced, and the sentence is still accepted.
Truth here is not a sentence stuck onto a silent fact. It is the status marked by that acceptance. The ideal speech situation is not reached in practice. It is used as a test: was the present agreement bought by shutting objections out? If it was, the agreement is not yet knowledge. Truth, truthfulness and rightness are different validity claims, and one cannot stand in for another. The claim about facts is warranted by acceptance free of coercion.
The way to show that a statement is true is to hand it to argument that can still be answered, not to produce an authority that no longer takes questions.', updated_at = NOW(6) WHERE content_id = 186 AND language_code = 'en';
UPDATE contents SET content = '苏格拉底必然属于集合{苏格拉底}，也必然不等于数字2。若本质就是在所有可能世界里都成立的性质，这两条都要算进他的本质。法因认为这样说把本质说宽了。
本质要回答的是一个东西何以是它自己。属于那个单例集，是跟着同一性带出来的结果，并不构成苏格拉底之所是。“由于”被用来划这条线：一种性质若是因该物的本性而具有，才算本质。仅仅必然为真，还不够。
模态因此不是更底层的东西。从本质可以推出，只要该物存在，这些性质就不会缺；从必然推不回本质。一个存在者的根本规定是它的“是什么”。可能世界只是把这种规定再讲一遍的工具。', content_en = 'Socrates necessarily belongs to the set whose only member is Socrates, and he is necessarily distinct from the number 2. If an essence were whatever holds in every possible world, both of these would belong to his essence. Fine holds that this makes essence too wide.
Essence has to say what makes a thing the thing it is. Belonging to that singleton follows from identity. It does not constitute what Socrates is. The line is drawn with "in virtue of": a property is essential when the thing has it in virtue of its nature. Being necessarily true is not enough.
Modality is therefore not the more basic item. From essence it follows that, so long as the thing exists, these properties are not missing. From necessity one cannot get back to essence. The fundamental determination of a being is what it is. Possible worlds are a device for saying that determination over again.', updated_at = NOW(6) WHERE id = 204;
UPDATE contents_translation SET content_en = 'Socrates necessarily belongs to the set whose only member is Socrates, and he is necessarily distinct from the number 2. If an essence were whatever holds in every possible world, both of these would belong to his essence. Fine holds that this makes essence too wide.
Essence has to say what makes a thing the thing it is. Belonging to that singleton follows from identity. It does not constitute what Socrates is. The line is drawn with "in virtue of": a property is essential when the thing has it in virtue of its nature. Being necessarily true is not enough.
Modality is therefore not the more basic item. From essence it follows that, so long as the thing exists, these properties are not missing. From necessity one cannot get back to essence. The fundamental determination of a being is what it is. Possible worlds are a device for saying that determination over again.', updated_at = NOW(6) WHERE content_id = 204 AND language_code = 'en';
UPDATE contents SET content = '“苏格拉底可能没有当哲学家。”若这句话里的苏格拉底只是另一个世界上某个长得像的人，我们说的就不是他。普兰丁格认为，模态判断的根据必须让同一个人进入不同的可能情形。
可能世界因此不是彼此隔离的具体宇宙，而是最大的可能事态：抽象的，对任何事态要么包含要么排斥。现实世界是其中被实现的那一个。同一个人能够出现在多个事态里，靠的是个体本质，也就是此性。只有他能具有此性，并且只要他存在就必然具有。偶然属性可以更换，此性不能更换。
模态陈述的真就建立在这些抽象事态和此性上。自由意志辩护和关于上帝存在的模态证明用的是同一套根据，并不是另外一种模态理论。', content_en = '"Socrates might not have been a philosopher." If the Socrates in that sentence were only someone similar in another world, we would not be speaking of him. Plantinga holds that the ground of a modal judgement has to let the same person enter different possible situations.
A possible world is therefore not an isolated concrete universe. It is a maximal possible state of affairs, abstract, and such that for any state of affairs it either includes it or excludes it. The actual world is the one among them that is actualised. The same person can figure in several states of affairs because of an individual essence, a haecceity. Only he can have it, and whenever he exists he has it of necessity. Accidental properties can be exchanged. The haecceity cannot.
The truth of modal statements rests on these abstract states and haecceities. The free-will defence and the modal argument for the existence of God use that same ground. They are not a second theory of modality.', updated_at = NOW(6) WHERE id = 228;
UPDATE contents_translation SET content_en = '"Socrates might not have been a philosopher." If the Socrates in that sentence were only someone similar in another world, we would not be speaking of him. Plantinga holds that the ground of a modal judgement has to let the same person enter different possible situations.
A possible world is therefore not an isolated concrete universe. It is a maximal possible state of affairs, abstract, and such that for any state of affairs it either includes it or excludes it. The actual world is the one among them that is actualised. The same person can figure in several states of affairs because of an individual essence, a haecceity. Only he can have it, and whenever he exists he has it of necessity. Accidental properties can be exchanged. The haecceity cannot.
The truth of modal statements rests on these abstract states and haecceities. The free-will defence and the modal argument for the existence of God use that same ground. They are not a second theory of modality.', updated_at = NOW(6) WHERE content_id = 228 AND language_code = 'en';
UPDATE contents SET content = '一张执照、一道学历门槛、一条只向内部晋升的规定，就可以把一批人挡在一项职业外面。蒂利把这种稳固的不平等看成范畴造成的，而不是个人能力的加总。
组织每天就靠这些范畴办事：招募谁，把谁分到哪里，谁的证书算数。性别、族群、国籍、职业身份一旦写进规则，边界两边的资源就一次次分开。他称之为范畴性不平等。行会、同乡、宗教团体这些信任网络，既能帮人绕过边界，也会被登记和执照收编，变成新的封闭手段。
机会因此不是只由市场出价或阶级位置来分配。组织用资格和身份边界把机会反复再生产出来。战争怎样造出国家，是另一条线上的问题。这里要看的是排除怎样变成日常制度。', content_en = 'A licence, a diploma threshold, a rule that promotion stays inside the house, is enough to keep a group of people out of an occupation. Tilly treats this durable inequality as something categories produce, not as the sum of individual abilities.
Organisations do their daily work with these categories: whom to recruit, where to assign people, whose certificate counts. Once gender, ethnicity, nationality or occupational status is written into the rules, resources on the two sides of the boundary are separated again and again. He calls this categorical inequality. Trust networks, guilds, native-place associations, religious groups, can help people around the boundary, and they can also be absorbed by registration and licensing and turned into a new means of closure.
Opportunity is therefore not allocated only by what the market bids or by class position. Organisations reproduce it through credentials and identity boundaries. How wars make states is a different line of argument. What is in view here is how exclusion becomes an ordinary institution.', updated_at = NOW(6) WHERE id = 125;
UPDATE contents_translation SET content_en = 'A licence, a diploma threshold, a rule that promotion stays inside the house, is enough to keep a group of people out of an occupation. Tilly treats this durable inequality as something categories produce, not as the sum of individual abilities.
Organisations do their daily work with these categories: whom to recruit, where to assign people, whose certificate counts. Once gender, ethnicity, nationality or occupational status is written into the rules, resources on the two sides of the boundary are separated again and again. He calls this categorical inequality. Trust networks, guilds, native-place associations, religious groups, can help people around the boundary, and they can also be absorbed by registration and licensing and turned into a new means of closure.
Opportunity is therefore not allocated only by what the market bids or by class position. Organisations reproduce it through credentials and identity boundaries. How wars make states is a different line of argument. What is in view here is how exclusion becomes an ordinary institution.', updated_at = NOW(6) WHERE content_id = 125 AND language_code = 'en';
UPDATE contents SET content = '一项养老金一旦发出去，就组织起一批会保卫它的人。斯考切波用这种政策反馈说明：国家先前的选择会改写后来的政治，社会偏好并不能单方面决定政策。
国家有自己的行政习惯、财政科目和信息限度。它做得到什么，取决于官僚能否贯彻、税收能否收上来，而不只取决于哪个阶级更想要这项政策。早期的制度把受益者组织起来，把预算固定下来。意见后来变了，路径仍然难掉头。
这和国家在战争里崩溃、从而给革命让出空隙，是不同的问题。这里的国家是一个有自身能力边界的组织，它留下的政策筛选着哪些要求进得了议程。', content_en = 'Once a pension is being paid, it organises a body of people who will defend it. Skocpol uses that policy feedback to show that a state''s earlier choices rewrite later politics. Social preferences do not decide policy by themselves.
The state has its own administrative habits, budget lines and limits of information. What it can do depends on whether the bureaucracy can carry a measure through and whether taxes can be collected, not only on which class wants the measure more. An early institution organises its beneficiaries and fixes the budget. Opinion may change later. The path is still hard to leave.
That is a different question from a state collapsing in war and thereby opening a space for revolution. Here the state is an organisation with its own limits of capacity, and the policies it leaves behind filter which demands can reach the agenda.', updated_at = NOW(6) WHERE id = 127;
UPDATE contents_translation SET content_en = 'Once a pension is being paid, it organises a body of people who will defend it. Skocpol uses that policy feedback to show that a state''s earlier choices rewrite later politics. Social preferences do not decide policy by themselves.
The state has its own administrative habits, budget lines and limits of information. What it can do depends on whether the bureaucracy can carry a measure through and whether taxes can be collected, not only on which class wants the measure more. An early institution organises its beneficiaries and fixes the budget. Opinion may change later. The path is still hard to leave.
That is a different question from a state collapsing in war and thereby opening a space for revolution. Here the state is an organisation with its own limits of capacity, and the policies it leaves behind filter which demands can reach the agenda.', updated_at = NOW(6) WHERE content_id = 127 AND language_code = 'en';
UPDATE contents SET content = '店主、职员和熟练工人多起来以后，政体往往不再靠土地贵族和贫农的对峙来运转。利普塞特把民主能否站稳，放在这种阶级形态的改变上。
人均收入、工业、城市和识字率上升，在他的比较里首先不是四项彼此无关的成绩，而是中间阶层得以扩大的条件。这个阶层担不起一场打断生意的暴力，于是更愿意用可以妥协的规则处理冲突，而不是把政权押在单一阶级的胜利上。下层若也能分到增长的一部分，阶级之间的仇恨就少了一部分燃料。
阶级力量的对比把国家带向哪一种政体，是这里要回答的问题。在他整理的数据里，民主维持得住的地方，是极端的两极被一个庞大的中间群体垫平的地方。教育的作用，是让这个群体形成可以谈判的公共习惯。', content_en = 'Once shopkeepers, clerks and skilled workers are numerous, a regime is less likely to run on the confrontation of landed aristocrats and poor peasants. Lipset places the stability of democracy in that change of class form.
A rise in income per head, industry, cities and literacy is not, in his comparisons, four unrelated scores. It is the condition under which a middle stratum can grow. That stratum cannot afford a violence that stops business, and so it prefers rules that allow compromise to staking the regime on the victory of a single class. If those at the bottom also receive a share of the growth, class hatred has less fuel.
The question is which kind of regime the balance of class forces carries a country toward. In the figures he assembled, democracy lasts where a large intermediate group has levelled the extremes. Education matters because it gives that group public habits in which bargaining is possible.', updated_at = NOW(6) WHERE id = 313;
UPDATE contents_translation SET content_en = 'Once shopkeepers, clerks and skilled workers are numerous, a regime is less likely to run on the confrontation of landed aristocrats and poor peasants. Lipset places the stability of democracy in that change of class form.
A rise in income per head, industry, cities and literacy is not, in his comparisons, four unrelated scores. It is the condition under which a middle stratum can grow. That stratum cannot afford a violence that stops business, and so it prefers rules that allow compromise to staking the regime on the victory of a single class. If those at the bottom also receive a share of the growth, class hatred has less fuel.
The question is which kind of regime the balance of class forces carries a country toward. In the figures he assembled, democracy lasts where a large intermediate group has levelled the extremes. Education matters because it gives that group public habits in which bargaining is possible.', updated_at = NOW(6) WHERE content_id = 313 AND language_code = 'en';
UPDATE contents SET content = '一个家庭曾经同时是作坊、学堂和礼拜的地方。帕森斯把走向现代看成这些事情从同一个单位里分离出去。
生产交给企业，教书交给学校，集体目标交给政治，冲突的协调交给法律。分开以后每一块更有效率，也留下重新接上的问题。若没有普遍规则和公民身份把各块连回来，系统就只是散开了。他把那些反复出现、使社会更能应付复杂环境的制度叫作进化的普遍项，市场、科层和普遍主义的法律都在此列。
功能在这里要问的是：原先一揽子承担的组织，怎样变成多个专门部分之后仍然能一起运转。', content_en = 'A household was once at the same time a workshop, a school and a place of worship. Parsons treats the passage to modernity as these tasks leaving that single unit.
Production goes to the firm, teaching to the school, collective goals to politics, the settling of conflict to law. Separation makes each part more effective, and it leaves the problem of joining them again. Without general rules and citizenship to connect the parts, the system has merely come apart. He calls the institutions that recur and let a society handle a more complex setting evolutionary universals. Markets, bureaucracies and universalistic law are among them.
Function, here, is the question of how an organisation that used to carry everything can become several specialised parts and still run as one.', updated_at = NOW(6) WHERE id = 315;
UPDATE contents_translation SET content_en = 'A household was once at the same time a workshop, a school and a place of worship. Parsons treats the passage to modernity as these tasks leaving that single unit.
Production goes to the firm, teaching to the school, collective goals to politics, the settling of conflict to law. Separation makes each part more effective, and it leaves the problem of joining them again. Without general rules and citizenship to connect the parts, the system has merely come apart. He calls the institutions that recur and let a society handle a more complex setting evolutionary universals. Markets, bureaucracies and universalistic law are among them.
Function, here, is the question of how an organisation that used to carry everything can become several specialised parts and still run as one.', updated_at = NOW(6) WHERE content_id = 315 AND language_code = 'en';
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '存在'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 117;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '存在'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 203;
UPDATE contents c
JOIN schools dest ON dest.name = '语言哲学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '语言'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 187;
UPDATE contents c
JOIN schools dest ON dest.name = '语言哲学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '逻辑'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 201;
UPDATE contents c
JOIN schools dest ON dest.name = '形而上学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '逻辑'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 200;
UPDATE contents c
JOIN schools dest ON dest.name = '形而上学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '逻辑'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 228;
UPDATE contents c
JOIN schools dest ON dest.name = '国家中心论'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '比较历史分析'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 126;
UPDATE contents c
JOIN schools dest ON dest.name = '国家中心论'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '比较历史分析'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 127;
UPDATE contents c
JOIN schools dest ON dest.name = '功能主义'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '宏观元理论范式'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 310;
UPDATE contents c
JOIN schools dest ON dest.name = '发展经济学'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '经济学流派'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 314;
UPDATE contents c
JOIN schools dest ON dest.name = '功能主义'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '宏观元理论范式'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 315;
UPDATE contents c
JOIN schools dest ON dest.name = '历史制度主义'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '比较历史分析'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 318;
UPDATE contents c
JOIN schools dest ON dest.name = '发展经济学'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '经济学流派'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 172;
UPDATE contents c
JOIN schools dest ON dest.name = '权力与冲突传统'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '社会理论'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 46;
UPDATE contents c
JOIN schools dest ON dest.name = '自由主义'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '意识形态'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 63;
UPDATE contents c
JOIN schools dest ON dest.name = '权力与冲突传统'
JOIN schools parent ON parent.id = dest.parent_id AND parent.name = '社会理论'
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 149;
INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id FROM contents c
WHERE c.philosopher_id IS NOT NULL AND c.school_id IS NOT NULL
AND NOT EXISTS (
  SELECT 1 FROM philosopher_school x
  WHERE x.philosopher_id = c.philosopher_id AND x.school_id = c.school_id
);
DELETE ps FROM philosopher_school ps
WHERE NOT EXISTS (
  SELECT 1 FROM contents c
  WHERE c.philosopher_id = ps.philosopher_id AND c.school_id = ps.school_id
);
COMMIT;
