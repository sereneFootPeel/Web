-- 卡片与流派对齐：改写答非所问的卡片，并把答的是邻桶问题的卡片挪到对应流派。
-- 已对 philosophy_db 执行过一次。
SET NAMES utf8mb4;
START TRANSACTION;
UPDATE contents SET content = '假如这一生要原样再过无数次，包括它的痛苦、琐碎和失败，你还肯点头吗？《快乐的科学》里的这个设想，不是在预测宇宙真的会循环，而是拿来审问一件事：生命的存在本身值不值得要。

虚无主义给出的答案是否定的。一旦“上帝死了”，生活不再被一个彼岸目的证明为有价值，存在就显得多出来、没有道理。尼采并不另找一个目的把这个空缺填上。他要问的是，人能不能在没有这种证明的情况下，仍然把生成中的生命当作值得肯定的东西。

永恒轮回把这个问题逼到极处。能够要这一生再来一遍的人，不是因为日子顺利，而是因为连已经发生的也愿意要。权力意志在这里不是对别人的支配，而是生命超出自身、给自己的经历赋予分量的那种活动。价值不是先于生命、从外面发给存在的许可证，而是这种肯定本身。

所以，存在并没有一个独立于生命的内在价值等着被发现，也不是因为没有用处就该被否定。生命的价值就在于它能否被如此这般地意愿。做不到的人感到的是重负；做得到的人，才算是把存在承担下来了。', content_en = 'Suppose this life, pains and trivia included, had to be lived again innumerable times. Would you still assent? The thought experiment in The Gay Science is not a cosmological prediction. It asks whether the existence of a life is something one can want.

Nihilism answers no. After the death of God, no beyond certifies that living is worth the trouble, and existence looks superfluous. Nietzsche does not replace the missing purpose with another one. He asks whether a life can be affirmed with no such certificate at all.

Eternal recurrence sharpens the test. The person who can will this life again does so not because it went well, but because what has already happened is also wanted. Will to power, in this setting, is not domination of others. It is the activity by which life gives weight to what it undergoes. Value is not a licence issued to existence from outside. It is that affirmation.

Existence therefore has no intrinsic worth waiting to be discovered apart from life, and it is not to be refused for serving no further end. A life is worth what it is according to whether it can be willed as it is. The person who cannot will it feels a burden. The person who can has taken existence on.', updated_at = NOW(6) WHERE id = 19;
UPDATE contents_translation SET content_en = 'Suppose this life, pains and trivia included, had to be lived again innumerable times. Would you still assent? The thought experiment in The Gay Science is not a cosmological prediction. It asks whether the existence of a life is something one can want.

Nihilism answers no. After the death of God, no beyond certifies that living is worth the trouble, and existence looks superfluous. Nietzsche does not replace the missing purpose with another one. He asks whether a life can be affirmed with no such certificate at all.

Eternal recurrence sharpens the test. The person who can will this life again does so not because it went well, but because what has already happened is also wanted. Will to power, in this setting, is not domination of others. It is the activity by which life gives weight to what it undergoes. Value is not a licence issued to existence from outside. It is that affirmation.

Existence therefore has no intrinsic worth waiting to be discovered apart from life, and it is not to be refused for serving no further end. A life is worth what it is according to whether it can be willed as it is. The person who cannot will it feels a burden. The person who can has taken existence on.', updated_at = NOW(6) WHERE content_id = 19 AND language_code = 'en';
UPDATE contents SET content = '观察刚出生的动物就够了：它们趋乐避苦，用不着人先教给它们一条道德原则。伊壁鸠鲁把这当作快乐具有价值的起点，而不是当作放纵的借口。

他随即把快乐拆成两种，免得“快乐是善”被理解成刺激越多越好。一种是变动中的快乐，吃东西时饥渴退去的那个过程；另一种是静止的快乐，痛苦已经不在、心灵也不再被惊扰的状态。前者有终点，吃饱就停；后者才是他所说的最高善，身体的无痛和灵魂的不扰。快乐的价值不在强度的叠加，而在于一种不再欠缺的安定能否成立。

德性因此仍要培养，但理由倒过来了。审慎、节制、正义之所以好，是因为没有它们，快乐保不住：纵欲带来更大的痛，不义带来恐惧。德性是可靠地获得快乐的手段，本身不是另外一种更高的善。这和把德性当作唯一内在价值的说法正相反对。

死亡、神罚、无尽的名声，在这套算法里都不是快乐的对手，而是快乐的贼。它们要么无法被感受，要么没有止境。值得要的，是那些真能止住痛苦、又不把人重新抛回焦虑的状态。', content_en = 'Watch a newborn animal. It seeks pleasure and shuns pain before anyone has taught it a moral rule. Epicurus takes that as the starting point for the value of pleasure, not as a licence for excess.

He then splits pleasure in two, so that "pleasure is the good" cannot mean "the more stimulation, the better". One kind is in motion: the fading of hunger as one eats. The other is at rest: pain already gone, and the mind no longer shaken. The first comes to an end when one is full. The second, the painless body and the untroubled mind, is what he treats as the highest good. Pleasure is not valuable by the piling up of intensities. It is valuable when a condition of no longer lacking can hold.

Virtue is still to be cultivated, but the reason runs the other way. Prudence, temperance and justice matter because without them pleasure does not last: excess brings a greater pain, injustice brings fear. Virtue is a reliable means to pleasure, not a higher good set above it. That is the opposite of treating virtue as the only thing with intrinsic worth.

Death, divine punishment and endless fame are not rivals of pleasure in this reckoning. They are thieves of it. They either cannot be felt, or they have no limit. What is worth wanting is a state that actually stops pain without throwing a person back into anxiety.', updated_at = NOW(6) WHERE id = 84;
UPDATE contents_translation SET content_en = 'Watch a newborn animal. It seeks pleasure and shuns pain before anyone has taught it a moral rule. Epicurus takes that as the starting point for the value of pleasure, not as a licence for excess.

He then splits pleasure in two, so that "pleasure is the good" cannot mean "the more stimulation, the better". One kind is in motion: the fading of hunger as one eats. The other is at rest: pain already gone, and the mind no longer shaken. The first comes to an end when one is full. The second, the painless body and the untroubled mind, is what he treats as the highest good. Pleasure is not valuable by the piling up of intensities. It is valuable when a condition of no longer lacking can hold.

Virtue is still to be cultivated, but the reason runs the other way. Prudence, temperance and justice matter because without them pleasure does not last: excess brings a greater pain, injustice brings fear. Virtue is a reliable means to pleasure, not a higher good set above it. That is the opposite of treating virtue as the only thing with intrinsic worth.

Death, divine punishment and endless fame are not rivals of pleasure in this reckoning. They are thieves of it. They either cannot be felt, or they have no limit. What is worth wanting is a state that actually stops pain without throwing a person back into anxiety.', updated_at = NOW(6) WHERE content_id = 84 AND language_code = 'en';
UPDATE contents SET content = '愤怒发作的时候，人往往觉得那一阵痛快是实实在在的：对方受了挫，自己出了气。菲洛德摩斯在罗马的伊壁鸠鲁圈子里专门写过愤怒，要处理的正是这种痛快算不算善。

他不否认有些怒气是自然的。受到伤害而当下反感，和饥饿时想吃东西一样，是生物的反应，短暂，也能过去。败坏宁静的是另一种：为了面子、报复和“绝不能显得软弱”而把怒气养着。后一种的快乐真实存在，却依附在一种没有尽头的比较上。你出了这口气，下一桩轻慢已经在等着。

于是快乐是否值得追求，不能看它发不发生，要看它离开之后灵魂还剩什么。能留下来的，是友爱、安全感和把事情看清楚之后的松弛；必须靠不断压过别人来维持的，就算当下很甜，也在掏空那个被当作目的的状态。名誉在罗马政坛里尤其会干这件事。人们追逐它，常常不是因为得到了快乐，而是因为怕被看轻。

菲洛德摩斯因此把“快乐是目的”收紧了。目的不是任何一阵愉悦，而是不扰能否保住。自然的感受可以留下，空心的痛快应当拆掉。拆的办法不是装出没有情绪，而是看清这阵情绪靠的是哪一种信念：对伤害的夸大，还是对神罚和名声的幻想。', content_en = 'Anger often feels like a genuine pleasure: the other person is set back, and one has had one''s say. Philodemus, writing on anger for an Epicurean circle in Rome, asks whether that sweetness counts as a good.

Some anger he leaves standing. A flash of resentment at being harmed is like hunger. It is a creature''s response, brief, and it passes. What wrecks tranquillity is the other kind, the anger kept alive for face, revenge and the refusal to look weak. Its pleasure is real, and it feeds on a comparison that never finishes. Settle this slight, and the next one is already waiting.

Whether a pleasure is worth pursuing is therefore not settled by its occurring. It is settled by what the soul still has when it is over. Friendship, a sense of safety, and the ease that follows seeing a thing clearly can remain. A sweetness that has to be renewed by getting the better of someone else is hollowing out the very condition it was supposed to serve. Public honour in Roman politics does this with particular efficiency. People chase it less because they have gained a pleasure than because they fear being slighted.

Philodemus tightens the claim that pleasure is the end. The end is not just any episode of enjoyment. It is whether untroubledness can be kept. Natural feeling may stay. Empty sweetness should be taken apart, not by pretending to feel nothing, but by seeing which belief the feeling depends on: an exaggerated injury, or a fantasy of divine punishment and reputation.', updated_at = NOW(6) WHERE id = 85;
UPDATE contents_translation SET content_en = 'Anger often feels like a genuine pleasure: the other person is set back, and one has had one''s say. Philodemus, writing on anger for an Epicurean circle in Rome, asks whether that sweetness counts as a good.

Some anger he leaves standing. A flash of resentment at being harmed is like hunger. It is a creature''s response, brief, and it passes. What wrecks tranquillity is the other kind, the anger kept alive for face, revenge and the refusal to look weak. Its pleasure is real, and it feeds on a comparison that never finishes. Settle this slight, and the next one is already waiting.

Whether a pleasure is worth pursuing is therefore not settled by its occurring. It is settled by what the soul still has when it is over. Friendship, a sense of safety, and the ease that follows seeing a thing clearly can remain. A sweetness that has to be renewed by getting the better of someone else is hollowing out the very condition it was supposed to serve. Public honour in Roman politics does this with particular efficiency. People chase it less because they have gained a pleasure than because they fear being slighted.

Philodemus tightens the claim that pleasure is the end. The end is not just any episode of enjoyment. It is whether untroubledness can be kept. Natural feeling may stay. Empty sweetness should be taken apart, not by pretending to feel nothing, but by seeing which belief the feeling depends on: an exaggerated injury, or a fantasy of divine punishment and reputation.', updated_at = NOW(6) WHERE content_id = 85 AND language_code = 'en';
UPDATE contents SET content = '一条生活称得上好，在芝诺那里只有一个尺度：它是否顺着理性、顺畅地展开。他给幸福下的定义很短，幸福是生活的顺流。顺流靠的不是事情顺心，而是灵魂的状态本身没有拧着。

由此推出一个很硬的价值判断。德性是唯一的善，邪恶是唯一的恶。健康、财富、名声，甚至活着，都可以被坏人拥有，也可以被好人失去，所以它们既不是善也不是恶，只是无差别的东西。若一件东西的有无并不决定生活是否顺流，它就没有道德上的价值。

赞美和责备也随之收窄。值得称道的不是一个人得了什么，而是他有没有按理性来用自己的灵魂。外在的得失可以说明运气，说明不了一个人好不好。芝诺把道德的价值全部放进品格，外面的世界不再担任裁判。', content_en = 'A life counts as good, for Zeno, by one measure: whether it runs smoothly along with reason. His definition of happiness is short. Happiness is a good flow of life. The flow does not depend on events going one''s way. It depends on the soul itself not being twisted.

From that comes a hard claim about value. Virtue is the only good, and vice the only bad. Health, wealth, reputation, even being alive, can belong to a bad person and can be lost by a good one. They are therefore neither good nor bad, only indifferent. If having or lacking a thing does not decide whether a life flows well, that thing has no moral worth.

Praise and blame narrow with it. What is creditable is not what a person has acquired, but whether the soul has been used according to reason. External gains and losses can show luck. They cannot show whether a person is good. Zeno places the whole worth of morality inside character, and the outside world stops being the judge.', updated_at = NOW(6) WHERE id = 67;
UPDATE contents_translation SET content_en = 'A life counts as good, for Zeno, by one measure: whether it runs smoothly along with reason. His definition of happiness is short. Happiness is a good flow of life. The flow does not depend on events going one''s way. It depends on the soul itself not being twisted.

From that comes a hard claim about value. Virtue is the only good, and vice the only bad. Health, wealth, reputation, even being alive, can belong to a bad person and can be lost by a good one. They are therefore neither good nor bad, only indifferent. If having or lacking a thing does not decide whether a life flows well, that thing has no moral worth.

Praise and blame narrow with it. What is creditable is not what a person has acquired, but whether the soul has been used according to reason. External gains and losses can show luck. They cannot show whether a person is good. Zeno places the whole worth of morality inside character, and the outside world stops being the judge.', updated_at = NOW(6) WHERE content_id = 67 AND language_code = 'en';
UPDATE contents SET content = '把一个有德的人放在刑架上，把一个愚蠢的人放在安乐里。若健康和舒适本身就是善，后一种生活更好。克律西波斯不接受这个结论。斯多亚的价值理论却必须解释：为什么智者仍然会伸手去拿健康，而健康依然不是善。

他的办法是把“选取”和“善”拆开。有些事情符合自然的构成，健康、完好的感官、适度的财产，理性会优先选取它们，称为可取的无差别之物；与之相反的，疾病、残损，则是应加拒绝的。选取只是说，在其他条件相同的时候，要这个比要那个更说得通。它不给这些东西加上“使生活成为好生活”的力量。

好生活仍然只由德性构成，也就是理性选择本身是否正确。同一次选择，在智者那里是善，因为它出自完善的理性；在愚人那里即使选中了健康，选择的方式仍可能是恶的。对象没有变，价值变了。所以道德的内在价值不在被选中的事物上，而在选择是否符合理性。

这不是把芝诺的立场放软。可取之物解释了智者为什么还要吃饭、治病、履行城邦里的角色。它不解释幸福。幸福只跟那一个条件走。', content_en = 'Put a virtuous person on the rack and a fool in comfort. If health and ease were themselves good, the second life would be the better one. Chrysippus will not accept that. Stoic theory of value still has to explain why the sage reaches for health while health remains not good.

He separates selection from goodness. Some things agree with a creature''s constitution: health, intact senses, a moderate competence. Reason prefers them. They are preferred indifferents. Their opposites, disease and maiming, are dispreferred. To prefer something is only to say that, other things equal, taking it makes more sense than taking the other. It does not give the thing the power to make a life a good life.

A good life is still constituted by virtue alone, that is, by whether the rational selection itself is right. The same selection is good in the sage, because it comes from perfected reason, and can be bad in the fool even when health is what gets chosen. The object has not changed. The value has. Moral worth sits in the rightness of the selection, not in the thing selected.

This does not soften Zeno. Preferred indifferents explain why the sage still eats, seeks treatment and plays a role in the city. They do not explain happiness. Happiness follows one condition only.', updated_at = NOW(6) WHERE id = 68;
UPDATE contents_translation SET content_en = 'Put a virtuous person on the rack and a fool in comfort. If health and ease were themselves good, the second life would be the better one. Chrysippus will not accept that. Stoic theory of value still has to explain why the sage reaches for health while health remains not good.

He separates selection from goodness. Some things agree with a creature''s constitution: health, intact senses, a moderate competence. Reason prefers them. They are preferred indifferents. Their opposites, disease and maiming, are dispreferred. To prefer something is only to say that, other things equal, taking it makes more sense than taking the other. It does not give the thing the power to make a life a good life.

A good life is still constituted by virtue alone, that is, by whether the rational selection itself is right. The same selection is good in the sage, because it comes from perfected reason, and can be bad in the fool even when health is what gets chosen. The object has not changed. The value has. Moral worth sits in the rightness of the selection, not in the thing selected.

This does not soften Zeno. Preferred indifferents explain why the sage still eats, seeks treatment and plays a role in the city. They do not explain happiness. Happiness follows one condition only.', updated_at = NOW(6) WHERE content_id = 68 AND language_code = 'en';
UPDATE contents SET content = '清晨醒来，先碰到的不是一条原理，而是今天要见的人：好管闲事的、忘恩的、傲慢的。《沉思录》反复从这种早晨开始。奥勒留要自己记住，这些人如此，是因为他们分不清善和恶；而自己手里真正算数的，只有灵魂如何对待眼前这一件事。

宫廷里的赞誉、身体的不适、别人的无礼，都会来，也都会走。它们可以妨碍行动，却进不了那个做判断的部分，除非自己把它们放进来，当成好或坏。一旦放进来，一天的价值就交给了自己控制不了的东西。他因此把“合乎自然地生活”收成一个很窄的检验：这一刻的主导能力有没有保持公正、节制，有没有把眼前的人当作同一种理性的亲属。

道德的价值在这种用法里不靠结果来结算。一件事做成了，若主导能力被虚荣带着走，仍然一无所获；一件事失败了，若判断没有出卖自己，损失也不在善恶的账上。皇帝和任何别人的差别，在这里消失。能被称作善的，只是那一部分能力是否被用对了。', content_en = 'What meets him on waking is not a principle but the people he will see today: the meddler, the ungrateful, the arrogant. The Meditations begin again and again from that morning. Aurelius tells himself that they are like this because they cannot tell good from bad, and that the only thing which counts in his own hands is how the soul meets the matter in front of it.

Praise at court, bodily pain, another person''s rudeness, all arrive and all leave. They can obstruct an action. They do not enter the part that judges, unless he lets them in and calls them good or bad. Once they are let in, the worth of the day is handed to what he does not control. Living according to nature becomes a narrow test: has the ruling faculty, at this moment, stayed just and temperate, and has it treated the person in front of it as kin in the same reason.

Moral worth is not settled by the outcome in this practice. A thing accomplished while the ruling faculty is dragged by vanity is still a loss. A thing that fails, if the judgement has not betrayed itself, does not register on the ledger of good and bad. The difference between an emperor and anyone else drops out. What can be called good is only whether that faculty has been used rightly.', updated_at = NOW(6) WHERE id = 69;
UPDATE contents_translation SET content_en = 'What meets him on waking is not a principle but the people he will see today: the meddler, the ungrateful, the arrogant. The Meditations begin again and again from that morning. Aurelius tells himself that they are like this because they cannot tell good from bad, and that the only thing which counts in his own hands is how the soul meets the matter in front of it.

Praise at court, bodily pain, another person''s rudeness, all arrive and all leave. They can obstruct an action. They do not enter the part that judges, unless he lets them in and calls them good or bad. Once they are let in, the worth of the day is handed to what he does not control. Living according to nature becomes a narrow test: has the ruling faculty, at this moment, stayed just and temperate, and has it treated the person in front of it as kin in the same reason.

Moral worth is not settled by the outcome in this practice. A thing accomplished while the ruling faculty is dragged by vanity is still a loss. A thing that fails, if the judgement has not betrayed itself, does not register on the ledger of good and bad. The difference between an emperor and anyone else drops out. What can be called good is only whether that faculty has been used rightly.', updated_at = NOW(6) WHERE content_id = 69 AND language_code = 'en';
UPDATE contents SET content = '用十八世纪的“开明”去量中世纪，量出来的往往只是一团黑暗。赫尔德认为这种算法的错误不在史料不够，而在认识的方向反了：理解一个过去的民族，不能先问它离我们的标准还有多远。

他要求的是移情。研究者要进到那个时代自己的语言、歌谣、礼仪和恐惧里面，看一件事在他们那里意味着什么，而不是先把它翻译成后来的进步或落后。语言在这里不是传达已有思想的管子。一种语言怎样划分世界，那里的人就怎样经验他们的历史。不懂这一点，引文再多也是在读自己。

移情有它的限度。人无法脱掉自己的世纪，设身处地始终掺着现在的习惯。赫尔德并不因此退回“过去不可知”。他把认识历史看成一次次往返：带着自己的前见进去，被那个民族的表达挡回来，再改自己的问题。历史知识就是这种被挡住之后还肯改口的理解，不是一条可以脱离说话者而成立的规律。', content_en = 'Measure the Middle Ages by the eighteenth century''s idea of being enlightened, and what comes back is mostly a stretch of darkness. Herder takes the error to lie in the direction of inquiry, not in a shortage of sources. To know a past people, one does not begin by asking how far they stand from one''s own standard.

What he asks for is a feeling of one''s way in. The inquirer has to enter that age''s language, songs, rites and fears, and see what an event meant there, before translating it into a later vocabulary of progress or backwardness. Language is not a pipe for thoughts already formed. The way a language divides the world is the way its speakers undergo their history. Without that, a heap of quotations is still a reading of oneself.

Empathy has a limit. Nobody steps out of his own century, and every attempt to stand in another''s place is mixed with present habits. Herder does not retreat from this into the claim that the past cannot be known. Knowing history is a repeated going and returning: one enters with a prejudice, is checked by that people''s way of speaking, and changes the question. Historical knowledge is the understanding that is still willing to correct itself after being checked. It is not a law that holds apart from the one who speaks.', updated_at = NOW(6) WHERE id = 58;
UPDATE contents_translation SET content_en = 'Measure the Middle Ages by the eighteenth century''s idea of being enlightened, and what comes back is mostly a stretch of darkness. Herder takes the error to lie in the direction of inquiry, not in a shortage of sources. To know a past people, one does not begin by asking how far they stand from one''s own standard.

What he asks for is a feeling of one''s way in. The inquirer has to enter that age''s language, songs, rites and fears, and see what an event meant there, before translating it into a later vocabulary of progress or backwardness. Language is not a pipe for thoughts already formed. The way a language divides the world is the way its speakers undergo their history. Without that, a heap of quotations is still a reading of oneself.

Empathy has a limit. Nobody steps out of his own century, and every attempt to stand in another''s place is mixed with present habits. Herder does not retreat from this into the claim that the past cannot be known. Knowing history is a repeated going and returning: one enters with a prejudice, is checked by that people''s way of speaking, and changes the question. Historical knowledge is the understanding that is still willing to correct itself after being checked. It is not a law that holds apart from the one who speaks.', updated_at = NOW(6) WHERE content_id = 58 AND language_code = 'en';
UPDATE contents SET content = '一株植物不会因为还没长成另一株植物就缺少自己的完满。赫尔德拿这个来挡启蒙史观里那把单一的尺子：历史若只是通往“理性成年”的阶梯，那么每一个还没走到顶端的民族，价值就只在于它为后面的人垫了脚。

他拒绝这种垫脚的算法。一个时代、一个民族的生活，语言、信仰、劳作和歌声合在一起，本身就是一个目的，不是别的目的的原料。它的好坏要在它自己的形态里看，不能用后来的制度当分数。中世纪不是近代的不及格，荷马的世界也不是雅典哲学的预备班。

人道仍然是他心里的方向，但人道不是一个给各民族打分的总分。它靠各种彼此不能互换的形态都长出来，而不是靠它们被改造成同一种。历史因此有价值，价值却不在一条进步线的末端，而在这些形态各自得以存在。抹掉一种形态去成全“更高的阶段”，损失的不是手段，是历史里一种不可替代的好。', content_en = 'A plant is not incomplete merely because it has not turned into a different plant. Herder uses that against the single ruler of an Enlightenment history in which every age is a step toward rational adulthood. On that ruler, a people who have not reached the top are worth only what they contribute to those who come after.

He refuses the bookkeeping. The life of an age or a people, language, belief, work and song taken together, is an end, not raw material for another end. It is to be judged in its own shape, not scored by a later set of institutions. The Middle Ages are not a failed modernity, and Homer''s world is not a preparatory class for Athenian philosophy.

Humanity remains the direction he cares about, but humanity is not a total mark awarded to peoples. It comes about by forms that cannot be exchanged for one another, not by their being remade into one form. History has worth, and the worth is not stored at the end of a line of progress. It lies in these forms getting to exist. To erase one of them for the sake of a higher stage is not to spend a means. It is to lose a good that history does not replace.', updated_at = NOW(6) WHERE id = 237;
UPDATE contents_translation SET content_en = 'A plant is not incomplete merely because it has not turned into a different plant. Herder uses that against the single ruler of an Enlightenment history in which every age is a step toward rational adulthood. On that ruler, a people who have not reached the top are worth only what they contribute to those who come after.

He refuses the bookkeeping. The life of an age or a people, language, belief, work and song taken together, is an end, not raw material for another end. It is to be judged in its own shape, not scored by a later set of institutions. The Middle Ages are not a failed modernity, and Homer''s world is not a preparatory class for Athenian philosophy.

Humanity remains the direction he cares about, but humanity is not a total mark awarded to peoples. It comes about by forms that cannot be exchanged for one another, not by their being remade into one form. History has worth, and the worth is not stored at the end of a line of progress. It lies in these forms getting to exist. To erase one of them for the sake of a higher stage is not to spend a means. It is to lose a good that history does not replace.', updated_at = NOW(6) WHERE content_id = 237 AND language_code = 'en';
UPDATE contents SET content = '苏西扔出的石头击中瓶子，瓶子碎了。若她没有扔，最近的那种情形里瓶子还在。刘易斯把这种“要是没有前者就没有后者”当作因果关系的定义，而不是当作因果关系的一个附带迹象。

定义需要一个比较的范围。他说的最近情形，是历史尽量与实际世界重合、只在投掷这一刻出现一处很小的偏离、此后仍按原来的规律演变的世界。c 是 e 的原因，就是 e 反事实地依赖于 c：c 不发生的那些最近世界里，e 也不发生。依赖可以沿链条传递。石头依赖手指的动作，碎裂依赖石头，于是手指的动作也是碎裂的原因，哪怕碎裂并不直接反事实地依赖那一下动作。

先占立刻给这个定义找麻烦。比利也在扔，只是苏西的石头先到了。苏西若不扔，瓶子仍会被比利打碎，简单的依赖测试会说苏西不是原因。后来的修改不再只问有没有发生，而问原因的方式、时间和程度怎样带动结果的方式、时间和程度。苏西的石头改变了碎裂的时刻和位置，比利的石头没有。这种“影响”被用来保住一个想法：原因就是造成了差别的那件事。

因果在这套说法里没有剩下一种观察不到的力量。它就是事件之间的反事实依赖，以及依赖所组成的链。依赖本身再用可能世界之间的相似来赋值，那是这套定义的语义，不是另一种因果。', content_en = 'Suzy throws a rock and the bottle breaks. Had she not thrown, the bottle would still be there in the nearest such case. Lewis takes this "no first event, no second" as the definition of causation, not as a symptom that trails along after it.

The definition needs a range of comparison. The nearest case is a world whose history matches the actual world as far as possible, which diverges by a small departure at the moment of the throw, and which then runs on under the same laws. Event c causes event e when e counterfactually depends on c: in the nearest worlds where c does not occur, e does not occur either. Dependence can be passed along a chain. The rock depends on the movement of the hand, the shattering depends on the rock, and so the movement causes the shattering even when the shattering does not depend on that movement directly.

Preemption puts the definition under pressure at once. Billy is throwing too, but Suzy''s rock arrives first. Had Suzy not thrown, Billy''s rock would still have broken the bottle, and the simple test says Suzy is not a cause. The later revision stops asking only whether the effect occurs. It asks how the manner, timing and degree of the cause shift the manner, timing and degree of the effect. Suzy''s rock changes when and where the bottle breaks. Billy''s does not. That influence is what keeps the idea that a cause is the event which made a difference.

Nothing like an unobservable force remains in this account. Causation is counterfactual dependence among events, and the chains built out of it. Dependence is evaluated by similarity among possible worlds. That is the semantics of the definition, not a second kind of causation.', updated_at = NOW(6) WHERE id = 217;
UPDATE contents_translation SET content_en = 'Suzy throws a rock and the bottle breaks. Had she not thrown, the bottle would still be there in the nearest such case. Lewis takes this "no first event, no second" as the definition of causation, not as a symptom that trails along after it.

The definition needs a range of comparison. The nearest case is a world whose history matches the actual world as far as possible, which diverges by a small departure at the moment of the throw, and which then runs on under the same laws. Event c causes event e when e counterfactually depends on c: in the nearest worlds where c does not occur, e does not occur either. Dependence can be passed along a chain. The rock depends on the movement of the hand, the shattering depends on the rock, and so the movement causes the shattering even when the shattering does not depend on that movement directly.

Preemption puts the definition under pressure at once. Billy is throwing too, but Suzy''s rock arrives first. Had Suzy not thrown, Billy''s rock would still have broken the bottle, and the simple test says Suzy is not a cause. The later revision stops asking only whether the effect occurs. It asks how the manner, timing and degree of the cause shift the manner, timing and degree of the effect. Suzy''s rock changes when and where the bottle breaks. Billy''s does not. That influence is what keeps the idea that a cause is the event which made a difference.

Nothing like an unobservable force remains in this account. Causation is counterfactual dependence among events, and the chains built out of it. Dependence is evaluated by similarity among possible worlds. That is the semantics of the definition, not a second kind of causation.', updated_at = NOW(6) WHERE content_id = 217 AND language_code = 'en';
UPDATE contents SET content = '“历史终结”若是指从此不再有战争、发明和政府换届，黑格尔并没有这个主张。他用这个说法指的是另一件事：自由这个概念，终于碰到了一种配得上它的现实形式，精神不必再靠整套文明的倾覆来理解自己。

在此之前，历史的运动是有方向的，因为既有的制度总是比概念窄，冲突就把更宽的形式逼出来。终结意味着这种不配称告一段落。主观的意愿和公共的法律能够互相承认，个人的自由不再只能以反对国家的方式存在。事件当然还在发生，法律也会改，技术也会变。缺掉的是另一种变化：整个历史还要再为自己找一个全新的原则。

这和报纸上的“历史到头了”不是同一个句子。报纸预告以后不会再有大事。黑格尔说的是，大事若还发生，它们不再承担那个任务，即把自由第一次实现为普遍的自觉。目的已经到达的意思是，根据已经找到了与它相称的形态，不是日历停止翻页。', content_en = 'If the end of history meant that wars, inventions and changes of government would now cease, Hegel is not saying that. The phrase names something else. The concept of freedom has at last met a form of life adequate to it, and spirit no longer has to understand itself by the overthrow of a whole civilisation.

Until then, history moves with a direction because existing institutions are narrower than the concept, and conflict forces a wider form into existence. The end means that this inadequacy has run its course. Subjective willing and public law can recognise each other, and a person''s freedom no longer exists only as opposition to the state. Events go on, laws are amended, techniques change. What drops out is a further kind of change: history having to find itself an entirely new principle.

That is not the newspaper sentence which forecasts that nothing large will happen again. Hegel''s claim is that if large things still happen, they no longer carry the task of bringing freedom, for the first time, to universal self-awareness. A purpose''s having been reached means that the ground has found a shape which fits it. It does not mean that the calendar stops.', updated_at = NOW(6) WHERE id = 233;
UPDATE contents_translation SET content_en = 'If the end of history meant that wars, inventions and changes of government would now cease, Hegel is not saying that. The phrase names something else. The concept of freedom has at last met a form of life adequate to it, and spirit no longer has to understand itself by the overthrow of a whole civilisation.

Until then, history moves with a direction because existing institutions are narrower than the concept, and conflict forces a wider form into existence. The end means that this inadequacy has run its course. Subjective willing and public law can recognise each other, and a person''s freedom no longer exists only as opposition to the state. Events go on, laws are amended, techniques change. What drops out is a further kind of change: history having to find itself an entirely new principle.

That is not the newspaper sentence which forecasts that nothing large will happen again. Hegel''s claim is that if large things still happen, they no longer carry the task of bringing freedom, for the first time, to universal self-awareness. A purpose''s having been reached means that the ground has found a shape which fits it. It does not mean that the calendar stops.', updated_at = NOW(6) WHERE content_id = 233 AND language_code = 'en';
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '存在'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 28;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '存在'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 15;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 216;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 217;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 218;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 219;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 221;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 222;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '因果'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 223;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '真理'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 178;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '道德'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 95;
UPDATE contents c
JOIN schools dest ON dest.name = '形而上学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '自由'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 17;
UPDATE contents c
JOIN schools dest ON dest.name = '形而上学'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '历史'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 247;
UPDATE contents c
JOIN schools dest ON dest.name = '本体论'
JOIN schools concept ON concept.id = dest.parent_id AND concept.name = '历史'
JOIN schools root ON root.id = concept.parent_id AND root.name = '哲学' AND root.parent_id IS NULL
SET c.school_id = dest.id, c.updated_at = NOW(6)
WHERE c.id = 235;
INSERT INTO philosopher_school (philosopher_id, school_id)
SELECT DISTINCT c.philosopher_id, c.school_id
FROM contents c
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
