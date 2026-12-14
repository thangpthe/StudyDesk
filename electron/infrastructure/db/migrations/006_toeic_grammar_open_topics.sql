-- Source: EnglishCue Grammar Mistakes by CEFR Level

-- License: Creative Commons Attribution 4.0 International

-- Attribution: https://englishcue.app/datasets/english-grammar-mistakes-by-cefr-level

DELETE FROM learning_materials WHERE id LIKE 'mat-toeic-grammar-open-%';

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-01', id, 'toeic', 'grammar', 'Grammar — Động từ be và there is', 'Sai: I is from Canada.
Đúng: I am from Canada.
Giải thích: With I, always am.
Cấp độ: A1\n\nSai: Is a designer.
Đúng: She is a designer.
Giải thích: The sentence needs a subject: she.
Cấp độ: A1\n\nSai: They is in the kitchen.
Đúng: They are in the kitchen.
Giải thích: They takes are.
Cấp độ: A1\n\nSai: I have 29 years.
Đúng: I am 29.
Giải thích: English uses be for age.
Cấp độ: A1\n\nSai: He is engineer.
Đúng: He is an engineer.
Giải thích: One job takes a or an.
Cấp độ: A1\n\nSai: You are Daniel?
Đúng: Are you Daniel?
Giải thích: In a question, be comes before the subject.
Cấp độ: A1\n\nSai: Where you are from?
Đúng: Where are you from?
Giải thích: After the question word: be, then the subject.
Cấp độ: A1\n\nSai: Yes, I’m.
Đúng: Yes, I am.
Giải thích: No short form at the end of a yes answer.
Cấp độ: A1\n\nSai: She no is the teacher.
Đúng: She isn’t the teacher.
Giải thích: The negative is be + not: is not, isn’t.
Cấp độ: A1\n\nSai: I amn’t late.
Đúng: I’m not late.
Giải thích: With I, the short form is I’m not.
Cấp độ: A1\n\nSai: There are a bank near here.
Đúng: There is a bank near here.
Giải thích: One bank: there is.
Cấp độ: A1\n\nSai: It has two cafés in this street.
Đúng: There are two cafés in this street.
Giải thích: To say what exists in a place: there are.
Cấp độ: A1\n\nSai: There isn’t any shops.
Đúng: There aren’t any shops.
Giải thích: Shops is plural: there aren’t.
Cấp độ: A1\n\nSai: “Is there a lift?” “Yes, it is.”
Đúng: “Is there a lift?” “Yes, there is.”
Giải thích: Answer with there.
Cấp độ: A1\n\nSai: How many rooms there are?
Đúng: How many rooms are there?
Giải thích: In a question: are there.
Cấp độ: A1\n\nSai: She have a tent.
Đúng: She has a tent.
Giải thích: He, she, it: has.
Cấp độ: A1\n\nSai: Do you have got a map?
Đúng: Do you have a map? / Have you got a map?
Giải thích: Do not mix the two systems.
Cấp độ: A1\n\nSai: He doesn’t has a car.
Đúng: He doesn’t have a car.
Giải thích: After doesn’t: have.
Cấp độ: A1\n\nSai: I haven’t a torch.
Đúng: I haven’t got a torch. / I don’t have a torch.
Giải thích: In modern English the negative needs got or do.
Cấp độ: A1\n\nSai: I have 25 years.
Đúng: I am 25.
Giải thích: Age uses be.
Cấp độ: A1\n\nSai: “Have you got a pen?” “Yes, I do.”
Đúng: “Have you got a pen?” “Yes, I have.”
Giải thích: Answer in the same system as the question.
Cấp độ: A1\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 40
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-02', id, 'toeic', 'grammar', 'Grammar — Pronouns and relative clauses', 'Sai: She is with his brother. (her own brother)
Đúng: She is with her brother.
Giải thích: The owner is she: her.
Cấp độ: A1\n\nSai: This is the my room.
Đúng: This is my room.
Giải thích: No article before a possessive.
Cấp độ: A1\n\nSai: They love they city.
Đúng: They love their city.
Giải thích: Before a noun: their.
Cấp độ: A1\n\nSai: Me name is Lena.
Đúng: My name is Lena.
Giải thích: Before a noun: my.
Cấp độ: A1\n\nSai: Their from Poland.
Đúng: They’re from Poland.
Giải thích: They are from Poland: they’re.
Cấp độ: A1\n\nSai: My sisters are with theirs friends.
Đúng: My sisters are with their friends.
Giải thích: The possessive has no plural form.
Cấp độ: A1\n\nSai: Call I tonight.
Đúng: Call me tonight.
Giải thích: After the verb: me.
Cấp độ: A1\n\nSai: I go to the cinema with she.
Đúng: I go to the cinema with her.
Giải thích: After a preposition: her.
Cấp độ: A1\n\nSai: Me and Sam buy the food.
Đúng: Sam and I buy the food.
Giải thích: Before the verb: I.
Cấp độ: A1\n\nSai: The cake, I love it the cake.
Đúng: I love the cake. / I love it.
Giải thích: The pronoun replaces the noun.
Cấp độ: A1\n\nSai: Leo? I don’t see he today.
Đúng: Leo? I don’t see him today.
Giải thích: After the verb: him.
Cấp độ: A1\n\nSai: The flowers are nice. I like it.
Đúng: The flowers are nice. I like them.
Giải thích: Plural: them.
Cấp độ: A1\n\nSai: This is mine bag.
Đúng: This is my bag.
Giải thích: Before a noun: my.
Cấp độ: A2\n\nSai: The book is my.
Đúng: The book is mine.
Giải thích: Alone: mine.
Cấp độ: A2\n\nSai: Is this pen your’s?
Đúng: Is this pen yours?
Giải thích: No apostrophe in yours.
Cấp độ: A2\n\nSai: Who’s keys are these?
Đúng: Whose keys are these?
Giải thích: Possession: whose.
Cấp độ: A2\n\nSai: He’s a friend of me.
Đúng: He’s a friend of mine.
Giải thích: A friend of mine.
Cấp độ: A2\n\nSai: The dog wagged it’s tail.
Đúng: The dog wagged its tail.
Giải thích: Its (possessive) has no apostrophe; it’s = it is.
Cấp độ: A2\n\nSai: I don’t know nobody here.
Đúng: I don’t know anybody here.
Giải thích: One negative only.
Cấp độ: A2\n\nSai: Everybody are ready.
Đúng: Everybody is ready.
Giải thích: Singular verb.
Cấp độ: A2\n\nSai: There isn’t nothing in the fridge.
Đúng: There isn’t anything in the fridge. / There’s nothing in the fridge.
Giải thích: One negative only.
Cấp độ: A2\n\nSai: Let’s go to warm somewhere.
Đúng: Let’s go somewhere warm.
Giải thích: Adjective after.
Cấp độ: A2\n\nSai: Nobody didn’t come.
Đúng: Nobody came.
Giải thích: Nobody + positive verb.
Cấp độ: A2\n\nSai: Is there somebody in the bathroom? (a normal question)
Đúng: Is there anybody in the bathroom?
Giải thích: Questions usually take any-.
Cấp độ: A2\n\nSai: She’s the woman which lives upstairs.
Đúng: She’s the woman who lives upstairs.
Giải thích: People: who.
Cấp độ: A2\n\nSai: I lost the ring who my mum gave me.
Đúng: I lost the ring which / that my mum gave me.
Giải thích: Things: which or that.
Cấp độ: A2\n\nSai: The man who he called you is my boss.
Đúng: The man who called you is my boss.
Giải thích: No extra pronoun.
Cấp độ: A2\n\nSai: This is the restaurant which we had dinner.
Đúng: This is the restaurant where we had dinner.
Giải thích: Place + subject + verb: where.
Cấp độ: A2\n\nSai: I have a dog who is very lazy.
Đúng: I have a dog which / that is very lazy.
Giải thích: Animals usually take which or that.
Cấp độ: A2\n\nSai: A dentist is a person who look after teeth.
Đúng: A dentist is a person who looks after teeth.
Giải thích: A person → looks.
Cấp độ: A2\n\nSai: My mother that is a teacher lives in York.
Đúng: My mother, who is a teacher, lives in York.
Giải thích: One mother: non-defining with commas, no that.
Cấp độ: B1\n\nSai: London, that is very big, is expensive.
Đúng: London, which is very big, is expensive.
Giải thích: No that in non-defining clauses.
Cấp độ: B1\n\nSai: That’s the man who his car was stolen.
Đúng: That’s the man whose car was stolen.
Giải thích: Possession: whose.
Cấp độ: B1\n\nSai: The man lives next door is a pilot.
Đúng: The man who lives next door is a pilot.
Giải thích: Subject pronoun can’t be left out.
Cấp độ: B1\n\nSai: My brother, lives in Paris, is a chef.
Đúng: My brother, who lives in Paris, is a chef.
Giải thích: Never leave out the pronoun in non-defining.
Cấp độ: B1\n\nSai: He was late, what annoyed everyone.
Đúng: He was late, which annoyed everyone.
Giải thích: Whole sentence: which.
Cấp độ: B1\n\nSai: I got up and dressed myself quickly.
Đúng: I got up and got dressed quickly.
Giải thích: Get dressed: not reflexive.
Cấp độ: B1\n\nSai: We met ourselves at the station.
Đúng: We met at the station.
Giải thích: Meet: not reflexive.
Cấp độ: B1\n\nSai: They enjoyed theirselves.
Đúng: They enjoyed themselves.
Giải thích: Themselves.
Cấp độ: B1\n\nSai: Sara and Tom write to themselves every week. (to the other)
Đúng: Sara and Tom write to each other every week.
Giải thích: Two-way: each other.
Cấp độ: B1\n\nSai: I feel myself tired.
Đúng: I feel tired.
Giải thích: Feel: not reflexive.
Cấp độ: B1\n\nSai: He lives by his own.
Đúng: He lives by himself. / He lives on his own.
Giải thích: By himself or on his own.
Cấp độ: B1\n\nSai: My brother, that lives in Leeds, is a doctor.
Đúng: My brother, who lives in Leeds, is a doctor.
Giải thích: No that in non-defining clauses.
Cấp độ: B2\n\nSai: I have two sisters, both of them are teachers.
Đúng: I have two sisters, both of whom are teachers.
Giải thích: Join with whom (or use a full stop).
Cấp độ: B2\n\nSai: The man to who I spoke was rude.
Đúng: The man to whom I spoke was rude.
Giải thích: Preposition + whom.
Cấp độ: B2\n\nSai: She arrived late, what annoyed the boss.
Đúng: She arrived late, which annoyed the boss.
Giải thích: …, which for the whole idea.
Cấp độ: B2\n\nSai: The writer who''s books I love is coming.
Đúng: The writer whose books I love is coming.
Giải thích: whose (possession), not who''s (who is).
Cấp độ: B2\n\nSai: The city in which I live in is small.
Đúng: The city in which I live is small.
Giải thích: Only one preposition.
Cấp độ: B2\n\nSai: He lost his job, that was a shock.
Đúng: He lost his job, which was a shock.
Giải thích: Sentence relative: which.
Cấp độ: C1\n\nSai: I have two brothers, both of them are doctors.
Đúng: I have two brothers, both of whom are doctors.
Giải thích: Join with whom.
Cấp độ: C1\n\nSai: She wrote five novels, most of whom were translated.
Đúng: She wrote five novels, most of which were translated.
Giải thích: Things: which.
Cấp độ: C1\n\nSai: He was the last person who leave the office.
Đúng: He was the last person to leave the office.
Giải thích: the last + to + base.
Cấp độ: C1\n\nSai: Whoever will win gets a prize.
Đúng: Whoever wins gets a prize.
Giải thích: Present for future.
Cấp độ: C1\n\nSai: It might snow, in that case we’ll stay home. (formal writing)
Đúng: It might snow, in which case we’ll stay home.
Giải thích: Relative linker: in which case.
Cấp độ: C1\n\nSai: Is important to sleep well.
Đúng: It’s important to sleep well.
Giải thích: Subject needed.
Cấp độ: C1\n\nSai: I find difficult to speak in public.
Đúng: I find it difficult to speak in public.
Giải thích: Preparatory it.
Cấp độ: C1\n\nSai: It has many people in the park.
Đúng: There are many people in the park.
Giải thích: Existence: there.
Cấp độ: C1\n\nSai: It’s no use to complain.
Đúng: It’s no use complaining.
Giải thích: No use + -ing.
Cấp độ: C1\n\nSai: There’s no point to wait.
Đúng: There’s no point (in) waiting.
Giải thích: No point + -ing.
Cấp độ: C1\n\nSai: I would appreciate if you called.
Đúng: I would appreciate it if you called.
Giải thích: Appreciate it if.
Cấp độ: C1\n\nSai: The population of Tokyo is larger than London.
Đúng: The population of Tokyo is larger than that of London.
Giải thích: Like with like.
Cấp độ: C2\n\nSai: The prices in Paris are higher than that in Lyon.
Đúng: The prices in Paris are higher than those in Lyon.
Giải thích: Plural: those.
Cấp độ: C2\n\nSai: They who arrive late will not be admitted.
Đúng: Those who arrive late will not be admitted.
Giải thích: Those who.
Cấp độ: C2\n\nSai: The manager criticised the report, which was unfair. (ambiguous)
Đúng: The manager criticised the report, a criticism that was unfair. / The manager’s criticism of the report was unfair.
Giải thích: Clarify the referent.
Cấp độ: C2\n\nSai: Sales fell and costs rose. This was a disaster. It worried everyone. That…
Đúng: Sales fell and costs rose. This combination worried everyone.
Giải thích: Label the idea.
Cấp độ: C2\n\nSai: Madrid, Rome and Paris: the latter is the oldest.
Đúng: Madrid, Rome and Paris: Rome is the oldest.
Giải thích: Latter: only two items.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 41
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-03', id, 'toeic', 'grammar', 'Grammar — Articles and determiners', 'Sai: It is a old flat.
Đúng: It is an old flat.
Giải thích: Old starts with a vowel sound: an.
Cấp độ: A1\n\nSai: She is teacher.
Đúng: She is a teacher.
Giải thích: One job takes a or an.
Cấp độ: A1\n\nSai: It has a two bedrooms.
Đúng: It has two bedrooms.
Giải thích: A means one. With a number or a plural: no a.
Cấp độ: A1\n\nSai: I have a cat. A cat is black.
Đúng: I have a cat. The cat is black.
Giải thích: Second mention: the cat.
Cấp độ: A1\n\nSai: The flat is a hour from here.
Đúng: The flat is an hour from here.
Giải thích: Silent h: an hour.
Cấp độ: A1\n\nSai: This shoes are nice.
Đúng: These shoes are nice.
Giải thích: Plural noun: these.
Cấp độ: A1\n\nSai: How much is those boots?
Đúng: How much are those boots?
Giải thích: Those is plural: are.
Cấp độ: A1\n\nSai: That are my keys.
Đúng: Those are my keys.
Giải thích: More than one: those are.
Cấp độ: A1\n\nSai: “Is that your car?” “Yes, that is.”
Đúng: “Is that your car?” “Yes, it is.”
Giải thích: Short answers use it or they.
Cấp độ: A1\n\nSai: I like these jacket.
Đúng: I like this jacket.
Giải thích: One jacket: this.
Cấp độ: A1\n\nSai: My sister is teacher.
Đúng: My sister is a teacher.
Giải thích: Jobs: a / an.
Cấp độ: A2\n\nSai: The money doesn’t make you happy.
Đúng: Money doesn’t make you happy.
Giải thích: In general: no article.
Cấp độ: A2\n\nSai: I play the basketball on Fridays.
Đúng: I play basketball on Fridays.
Giải thích: Sports: no article.
Cấp độ: A2\n\nSai: I go to the bed at eleven.
Đúng: I go to bed at eleven.
Giải thích: Fixed expression.
Cấp độ: A2\n\nSai: She lives in United States.
Đúng: She lives in the United States.
Giải thích: The USA / the UK.
Cấp độ: A2\n\nSai: It’s a best film of the year.
Đúng: It’s the best film of the year.
Giải thích: Superlatives: the.
Cấp độ: A2\n\nSai: The life is beautiful.
Đúng: Life is beautiful.
Giải thích: General idea.
Cấp độ: B1\n\nSai: I go to the bed at eleven.
Đúng: I go to bed at eleven.
Giải thích: Fixed expression.
Cấp độ: B1\n\nSai: Let’s go to home.
Đúng: Let’s go home.
Giải thích: Go home (no to).
Cấp độ: B1\n\nSai: She lives in the France.
Đúng: She lives in France.
Giải thích: Most countries: no article.
Cấp độ: B1\n\nSai: We sailed across Atlantic.
Đúng: We sailed across the Atlantic.
Giải thích: Oceans: the.
Cấp độ: B1\n\nSai: He studies at the university of Leeds (as a student, general).
Đúng: He’s at university in Leeds. / He studies at the University of Leeds.
Giải thích: Main purpose vs the full name.
Cấp độ: B1\n\nSai: The life is short.
Đúng: Life is short.
Giải thích: General uncountable: no article.
Cấp độ: B2\n\nSai: The cats are independent animals. (in general)
Đúng: Cats are independent animals.
Giải thích: General plural.
Cấp độ: B2\n\nSai: We should protect environment.
Đúng: We should protect the environment.
Giải thích: Unique thing: the environment.
Cấp độ: B2\n\nSai: I usually go to the bed at 11.
Đúng: I usually go to bed at 11.
Giải thích: Fixed phrase.
Cấp độ: B2\n\nSai: She lives in the Spain, near Pyrenees.
Đúng: She lives in Spain, near the Pyrenees.
Giải thích: Countries: no article; mountain ranges: the.
Cấp độ: B2\n\nSai: The rich people should pay more taxes.
Đúng: The rich should pay more taxes.
Giải thích: The + adjective (no people), or rich people.
Cấp độ: B2\n\nSai: I lost the whole money.
Đúng: I lost all the money.
Giải thích: Uncountable: all.
Cấp độ: C1\n\nSai: Every of the students has a laptop.
Đúng: Each of the students has a laptop. / Every student has a laptop.
Giải thích: Each of / every + noun.
Cấp độ: C1\n\nSai: Can I have an other piece?
Đúng: Can I have another piece?
Giải thích: One word.
Cấp độ: C1\n\nSai: Some people agree; others people disagree.
Đúng: Some people agree; other people / others disagree.
Giải thích: Other + noun / others alone.
Cấp độ: C1\n\nSai: It was so a good party.
Đúng: It was such a good party.
Giải thích: Such a + noun.
Cấp độ: C1\n\nSai: None students came.
Đúng: No students came. / None of the students came.
Giải thích: No + noun / none of.
Cấp độ: C1\n\nSai: The life is too short.
Đúng: Life is too short.
Giải thích: General abstract.
Cấp độ: C2\n\nSai: She has good knowledge of Italian. (with adjective, formal)
Đúng: She has a good knowledge of Italian.
Giải thích: a + adj + knowledge.
Cấp độ: C2\n\nSai: He’s in the hospital. (BrE, as a patient)
Đúng: He’s in hospital. (BrE) / in the hospital (AmE)
Giải thích: BrE institution use.
Cấp độ: C2\n\nSai: They bought Van Gogh for $50 million.
Đúng: They bought a Van Gogh for $50 million.
Giải thích: A work by.
Cấp độ: C2\n\nSai: The poors need more help.
Đúng: The poor need more help.
Giải thích: the + adjective (no -s).
Cấp độ: C2\n\nSai: I have the cold.
Đúng: I have a cold.
Giải thích: a cold.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 42
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-04', id, 'toeic', 'grammar', 'Grammar — Nouns and agreement', 'Sai: They have two childs.
Đúng: They have two children.
Giải thích: Irregular: children.
Cấp độ: A1\n\nSai: There are five persons in my family.
Đúng: There are five people in my family.
Giải thích: The everyday plural of person is people.
Cấp độ: A1\n\nSai: I have three news boxes.
Đúng: I have three new boxes.
Giải thích: The adjective never takes -s.
Cấp độ: A1\n\nSai: My jeans is in the box.
Đúng: My jeans are in the box.
Giải thích: Jeans is plural: are.
Cấp độ: A1\n\nSai: two knifes
Đúng: two knives
Giải thích: fe → ves.
Cấp độ: A1\n\nSai: This is the car of my father.
Đúng: This is my father’s car.
Giải thích: A person is the owner: owner + ’s.
Cấp độ: A1\n\nSai: Who’s phone is this?
Đúng: Whose phone is this?
Giải thích: Possession: whose.
Cấp độ: A1\n\nSai: These are my parent’s bikes. (two parents)
Đúng: These are my parents’ bikes.
Giải thích: Regular plural owners: s’.
Cấp độ: A1\n\nSai: It’s Annas bag.
Đúng: It’s Anna’s bag.
Giải thích: The possessive needs an apostrophe.
Cấp độ: A1\n\nSai: The childrens’ room is upstairs.
Đúng: The children’s room is upstairs.
Giải thích: Children is an irregular plural: ’s.
Cấp độ: A1\n\nSai: I have a car red.
Đúng: I have a red car.
Giải thích: Adjective before the noun.
Cấp độ: A1\n\nSai: They are very nices people.
Đúng: They are very nice people.
Giải thích: Adjectives don’t change.
Cấp độ: A1\n\nSai: It’s a black small bag.
Đúng: It’s a small black bag.
Giải thích: Size before colour.
Cấp độ: A1\n\nSai: It’s a old bag.
Đúng: It’s an old bag.
Giải thích: Old: vowel sound, an.
Cấp độ: A1\n\nSai: The hotel is beautiful very.
Đúng: The hotel is very beautiful.
Giải thích: Very before the adjective.
Cấp độ: A1\n\nSai: You look tiredly.
Đúng: You look tired.
Giải thích: After look: an adjective.
Cấp độ: A1\n\nSai: I’m boring. Let’s do something!
Đúng: I’m bored. Let’s do something!
Giải thích: Your feeling: bored.
Cấp độ: A2\n\nSai: The trip was very tired.
Đúng: The trip was very tiring.
Giải thích: The trip causes it.
Cấp độ: A2\n\nSai: I’m very interesting in music.
Đúng: I’m very interested in music.
Giải thích: Your feeling: interested.
Cấp độ: A2\n\nSai: She’s excited for the concert. (A2 standard)
Đúng: She’s excited about the concert.
Giải thích: Excited about (for is also used in American English).
Cấp độ: A2\n\nSai: It was a very amazing day.
Đúng: It was a really amazing day.
Giải thích: Strong adjectives: really, not very.
Cấp độ: A2\n\nSai: We were disappointing with the food.
Đúng: We were disappointed with the food.
Giải thích: Your feeling: disappointed.
Cấp độ: A2\n\nSai: I bought it in a toys shop.
Đúng: I bought it in a toy shop.
Giải thích: First noun singular.
Cấp độ: B2\n\nSai: It’s a three-hours flight.
Đúng: It’s a three-hour flight.
Giải thích: Singular in compounds.
Cấp độ: B2\n\nSai: Where are the keys of the car?
Đúng: Where are the car keys?
Giải thích: Noun + noun is more natural.
Cấp độ: B2\n\nSai: I read the book’s end.
Đúng: I read the end of the book.
Giải thích: Parts of things: of.
Cấp độ: B2\n\nSai: He’s a five years old boy.
Đúng: He’s a five-year-old boy.
Giải thích: Hyphens, singular.
Cấp độ: B2\n\nSai: Pass me the cup coffee.
Đúng: Pass me the coffee cup.
Giải thích: The main noun goes last.
Cấp độ: B2\n\nSai: Can you give me an information?
Đúng: Can you give me some information?
Giải thích: Information: uncountable.
Cấp độ: B2\n\nSai: I bought new furnitures.
Đúng: I bought some new furniture.
Giải thích: No plural.
Cấp độ: B2\n\nSai: The police is investigating.
Đúng: The police are investigating.
Giải thích: Police: plural.
Cấp độ: B2\n\nSai: Everyone know the rules.
Đúng: Everyone knows the rules.
Giải thích: Singular verb.
Cấp độ: B2\n\nSai: My trousers is dirty.
Đúng: My trousers are dirty.
Giải thích: Plural-only.
Cấp độ: B2\n\nSai: One of my friends live in Paris.
Đúng: One of my friends lives in Paris.
Giải thích: One … lives.
Cấp độ: B2\n\nSai: She is a known well author.
Đúng: She is a well-known author.
Giải thích: Compound adjective order.
Cấp độ: C1\n\nSai: We need a plan long-term.
Đúng: We need a long-term plan.
Giải thích: Before the noun.
Cấp độ: C1\n\nSai: a five-years contract
Đúng: a five-year contract
Giải thích: Singular.
Cấp độ: C1\n\nSai: People who living near airports complain.
Đúng: People living near airports complain.
Giải thích: Reduced relative.
Cấp độ: C1\n\nSai: The decision of closing the factory…
Đúng: The decision to close the factory…
Giải thích: Decision + to.
Cấp độ: C1\n\nSai: a wooden old big table
Đúng: a big old wooden table
Giải thích: Size – age – material.
Cấp độ: C1\n\nSai: the national health service waiting list reduction strategy document
Đúng: the document setting out the strategy to reduce NHS waiting lists
Giải thích: Too many nouns.
Cấp độ: C2\n\nSai: the decision’s of the board
Đúng: the board’s decision / the decision of the board
Giải thích: ’s or of, not both.
Cấp độ: C2\n\nSai: the leg of the table’s
Đúng: the table leg / the leg of the table
Giải thích: Things: noun + noun or of.
Cấp độ: C2\n\nSai: We discussed about the implementation of the introduction of the policy.
Đúng: We discussed how to introduce the policy.
Giải thích: Over-nominalisation.
Cấp độ: C2\n\nSai: a five-years plan
Đúng: a five-year plan
Giải thích: Singular in compounds.
Cấp độ: C2\n\nSai: Minister resigns over school meals scandal. (in a casual chat)
Đúng: The minister’s resigned because of that school meals scandal.
Giải thích: Headline style in speech sounds odd.
Cấp độ: C2\n\nSai: The quality of the products are excellent.
Đúng: The quality of the products is excellent.
Giải thích: Head noun: quality.
Cấp độ: C2\n\nSai: A number of students has complained.
Đúng: A number of students have complained.
Giải thích: A number of = several: plural.
Cấp độ: C2\n\nSai: Neither the manager nor the employees was informed.
Đúng: Neither the manager nor the employees were informed.
Giải thích: Proximity.
Cấp độ: C2\n\nSai: The team is happy with their result. (formal, consistent)
Đúng: The team is happy with its result. / The team are happy with their result.
Giải thích: Consistency.
Cấp độ: C2\n\nSai: Ten years are a long time.
Đúng: Ten years is a long time.
Giải thích: Amount as a unit.
Cấp độ: C2\n\nSai: Physics are my favourite subject.
Đúng: Physics is my favourite subject.
Giải thích: Subjects: singular.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 43
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-05', id, 'toeic', 'grammar', 'Grammar — Các thì trong tiếng Anh', 'Sai: Sam work in a bakery.
Đúng: Sam works in a bakery.
Giải thích: Sam = he: works.
Cấp độ: A1\n\nSai: I gets up at seven.
Đúng: I get up at seven.
Giải thích: With I: no -s.
Cấp độ: A1\n\nSai: She haves lunch at one.
Đúng: She has lunch at one.
Giải thích: Have → has.
Cấp độ: A1\n\nSai: My brothers lives in Canada.
Đúng: My brothers live in Canada.
Giải thích: My brothers = they: live.
Cấp độ: A1\n\nSai: He is work on Saturdays.
Đúng: He works on Saturdays.
Giải thích: No be before the verb in the present simple.
Cấp độ: A1\n\nSai: She gos to bed early.
Đúng: She goes to bed early.
Giải thích: go → goes.
Cấp độ: A1\n\nSai: She doesn’t works at night.
Đúng: She doesn’t work at night.
Giải thích: No -s after doesn’t.
Cấp độ: A1\n\nSai: Do he like his job?
Đúng: Does he like his job?
Giải thích: He: does.
Cấp độ: A1\n\nSai: Where you live?
Đúng: Where do you live?
Giải thích: The question needs do.
Cấp độ: A1\n\nSai: I don’t am a nurse.
Đúng: I’m not a nurse.
Giải thích: Be never takes do.
Cấp độ: A1\n\nSai: “Do you like tea?” “Yes, I like.”
Đúng: “Do you like tea?” “Yes, I do.”
Giải thích: Short answers use do.
Cấp độ: A1\n\nSai: I cooking dinner now.
Đúng: I’m cooking dinner now.
Giải thích: You need be.
Cấp độ: A1\n\nSai: She is cook dinner.
Đúng: She is cooking dinner.
Giải thích: After be: -ing.
Cấp độ: A1\n\nSai: Do you watching TV?
Đúng: Are you watching TV?
Giải thích: Questions use be.
Cấp độ: A1\n\nSai: They is playing football.
Đúng: They are playing football.
Giải thích: They: are.
Cấp độ: A1\n\nSai: He’s siting in the garden.
Đúng: He’s sitting in the garden.
Giải thích: sit → sitting.
Cấp độ: A1\n\nSai: It rains now.
Đúng: It’s raining now.
Giải thích: Now, in progress: present continuous.
Cấp độ: A1\n\nSai: I were at home last night.
Đúng: I was at home last night.
Giải thích: I: was.
Cấp độ: A1\n\nSai: My parents was in Italy.
Đúng: My parents were in Italy.
Giải thích: They: were.
Cấp độ: A1\n\nSai: Did you be tired?
Đúng: Were you tired?
Giải thích: No did with be.
Cấp độ: A1\n\nSai: I was in London in last week.
Đúng: I was in London last week.
Giải thích: No preposition before last.
Cấp độ: A1\n\nSai: There was many people.
Đúng: There were a lot of people.
Giải thích: Plural: there were.
Cấp độ: A1\n\nSai: It no was cold.
Đúng: It wasn’t cold.
Giải thích: Negative: wasn’t.
Cấp độ: A1\n\nSai: She workeds in a bank.
Đúng: She worked in a bank.
Giải thích: No -s in the past.
Cấp độ: A1\n\nSai: I didn’t liked it.
Đúng: I didn’t like it.
Giải thích: After didn’t: base form.
Cấp độ: A1\n\nSai: Did you visited London?
Đúng: Did you visit London?
Giải thích: After did: base form.
Cấp độ: A1\n\nSai: We studyed English.
Đúng: We studied English.
Giải thích: y → ied.
Cấp độ: A1\n\nSai: They stoped at the station.
Đúng: They stopped at the station.
Giải thích: Double the p.
Cấp độ: A1\n\nSai: I no watched the match.
Đúng: I didn’t watch the match.
Giải thích: Negative: didn’t + base form.
Cấp độ: A1\n\nSai: I goed to the cinema.
Đúng: I went to the cinema.
Giải thích: go → went.
Cấp độ: A1\n\nSai: She didn’t went to school.
Đúng: She didn’t go to school.
Giải thích: After didn’t: base form.
Cấp độ: A1\n\nSai: Did you saw my message?
Đúng: Did you see my message?
Giải thích: After did: base form.
Cấp độ: A1\n\nSai: We buyed some bread.
Đúng: We bought some bread.
Giải thích: buy → bought.
Cấp độ: A1\n\nSai: He thinked it was easy.
Đúng: He thought it was easy.
Giải thích: think → thought.
Cấp độ: A1\n\nSai: I eated a pizza.
Đúng: I ate a pizza.
Giải thích: eat → ate.
Cấp độ: A1\n\nSai: I going to study tonight.
Đúng: I’m going to study tonight.
Giải thích: You need be.
Cấp độ: A1\n\nSai: She is going to buys a bike.
Đúng: She is going to buy a bike.
Giải thích: After going to: base form.
Cấp độ: A1\n\nSai: Do you going to come?
Đúng: Are you going to come?
Giải thích: Questions with be.
Cấp độ: A1\n\nSai: They is going to travel.
Đúng: They are going to travel.
Giải thích: They: are.
Cấp độ: A1\n\nSai: I’m going to visit my aunt in next week.
Đúng: I’m going to visit my aunt next week.
Giải thích: No preposition before next.
Cấp độ: A1\n\nSai: We not going to stay.
Đúng: We aren’t going to stay.
Giải thích: Negative: aren’t going to.
Cấp độ: A1\n\nSai: Where you went yesterday?
Đúng: Where did you go yesterday?
Giải thích: Past question: did + base form.
Cấp độ: A2\n\nSai: What did you saw?
Đúng: What did you see?
Giải thích: After did: base form.
Cấp độ: A2\n\nSai: Who did call the police?
Đúng: Who called the police?
Giải thích: Who is the subject: no did.
Cấp độ: A2\n\nSai: I saw him ago ten minutes.
Đúng: I saw him ten minutes ago.
Giải thích: Ago goes after the time.
Cấp độ: A2\n\nSai: I met her in last summer.
Đúng: I met her last summer.
Giải thích: No preposition before last.
Cấp độ: A2\n\nSai: Yesterday night I went out.
Đúng: Last night I went out.
Giải thích: Say last night.
Cấp độ: A2\n\nSai: I was cook at eight.
Đúng: I was cooking at eight.
Giải thích: Was + -ing.
Cấp độ: A2\n\nSai: We was watching a film.
Đúng: We were watching a film.
Giải thích: We: were.
Cấp độ: A2\n\nSai: What did you doing?
Đúng: What were you doing?
Giải thích: Questions with was / were.
Cấp độ: A2\n\nSai: I cooking when the lights went out.
Đúng: I was cooking when the lights went out.
Giải thích: You need was.
Cấp độ: A2\n\nSai: I was wanting a coffee.
Đúng: I wanted a coffee.
Giải thích: Want: not continuous.
Cấp độ: A2\n\nSai: She wasn’t sleep.
Đúng: She wasn’t sleeping.
Giải thích: Wasn’t + -ing.
Cấp độ: A2\n\nSai: I walked home when it was starting to rain.
Đúng: I was walking home when it started to rain.
Giải thích: Walking is the long action.
Cấp độ: A2\n\nSai: While I saw her, I was waiting.
Đúng: While I was waiting, I saw her.
Giải thích: While goes with the long action.
Cấp độ: A2\n\nSai: When I was arriving, they left.
Đúng: When I arrived, they left.
Giải thích: Two short actions: past simple.
Cấp độ: A2\n\nSai: I was knowing her when we were at school.
Đúng: I knew her when we were at school.
Giải thích: Know: not continuous.
Cấp độ: A2\n\nSai: While I was cooking I burned my hand, I screamed.
Đúng: While I was cooking, I burned my hand and screamed.
Giải thích: One while, one long action, short actions after.
Cấp độ: A2\n\nSai: Have you ever went to London?
Đúng: Have you ever been to London?
Giải thích: Past participle: been.
Cấp độ: A2\n\nSai: I have been to Rome last summer.
Đúng: I went to Rome last summer.
Giải thích: With a finished time: past simple.
Cấp độ: A2\n\nSai: I haven’t never eaten sushi.
Đúng: I’ve never eaten sushi.
Giải thích: One negative.
Cấp độ: A2\n\nSai: She have travelled a lot.
Đúng: She has travelled a lot.
Giải thích: She: has.
Cấp độ: A2\n\nSai: Did you ever see a whale?
Đúng: Have you ever seen a whale?
Giải thích: Life experience question: present perfect.
Cấp độ: A2\n\nSai: I’ve eat octopus.
Đúng: I’ve eaten octopus.
Giải thích: Participle: eaten.
Cấp độ: A2\n\nSai: I’ve finished just.
Đúng: I’ve just finished.
Giải thích: Just before the participle.
Cấp độ: A2\n\nSai: I haven’t yet called her.
Đúng: I haven’t called her yet.
Giải thích: Yet at the end.
Cấp độ: A2\n\nSai: I’ve already sent it yesterday.
Đúng: I sent it yesterday.
Giải thích: With yesterday: past simple.
Cấp độ: A2\n\nSai: Have you finished already yet?
Đúng: Have you finished yet?
Giải thích: One word.
Cấp độ: A2\n\nSai: She has just went home.
Đúng: She has just gone home.
Giải thích: Participle: gone.
Cấp độ: A2\n\nSai: I’ve yet done it.
Đúng: I’ve already done it.
Giải thích: Affirmative: already, not yet.
Cấp độ: A2\n\nSai: I have worked there in 2020.
Đúng: I worked there in 2020.
Giải thích: In 2020 is finished.
Cấp độ: A2\n\nSai: When have you arrived?
Đúng: When did you arrive?
Giải thích: When: past simple.
Cấp độ: A2\n\nSai: I live here since 2019.
Đúng: I’ve lived here since 2019.
Giải thích: Since: present perfect.
Cấp độ: A2\n\nSai: Did you ever go to Japan?
Đúng: Have you ever been to Japan?
Giải thích: Life experience: present perfect (British English).
Cấp độ: A2\n\nSai: Yesterday I’ve seen a great film.
Đúng: Yesterday I saw a great film.
Giải thích: Yesterday: past simple.
Cấp độ: A2\n\nSai: Picasso has painted many pictures.
Đúng: Picasso painted many pictures.
Giải thích: He is dead: his life is a finished period.
Cấp độ: A2\n\nSai: I will to call you later.
Đúng: I’ll call you later.
Giải thích: No to after will.
Cấp độ: A2\n\nSai: He wills be late.
Đúng: He’ll be late.
Giải thích: Will never takes -s.
Cấp độ: A2\n\nSai: I think it won’t rain.
Đúng: I don’t think it’ll rain.
Giải thích: Natural English puts the negative on think.
Cấp độ: A2\n\nSai: Will I make you a coffee?
Đúng: Shall I make you a coffee?
Giải thích: Offers as questions: Shall I…?
Cấp độ: A2\n\nSai: It will probably not to snow.
Đúng: It probably won’t snow.
Giải thích: Probably + won’t + base form.
Cấp độ: A2\n\nSai: I don’t will forget.
Đúng: I won’t forget.
Giải thích: Negative: won’t, not don’t will.
Cấp độ: A2\n\nSai: What do you do this weekend?
Đúng: What are you doing this weekend?
Giải thích: Plans: present continuous.
Cấp độ: A2\n\nSai: I meet Sara tomorrow at six.
Đúng: I’m meeting Sara tomorrow at six.
Giải thích: An arrangement with a person.
Cấp độ: A2\n\nSai: She coming on Friday.
Đúng: She’s coming on Friday.
Giải thích: Don’t forget am / is / are.
Cấp độ: A2\n\nSai: Are you do anything tonight?
Đúng: Are you doing anything tonight?
Giải thích: Be + -ing.
Cấp độ: A2\n\nSai: I’m having a coffee. (deciding now in a café)
Đúng: I’ll have a coffee.
Giải thích: A decision now: will.
Cấp độ: A2\n\nSai: We’re going to the cinema on the next Saturday.
Đúng: We’re going to the cinema next Saturday.
Giải thích: No the or on before next.
Cấp độ: A2\n\nSai: I’ll see the dentist at 4 tomorrow. (appointment)
Đúng: I’m seeing the dentist at 4 tomorrow.
Giải thích: Arrangement: present continuous.
Cấp độ: B1\n\nSai: Look at that car! It will crash!
Đúng: Look at that car! It’s going to crash!
Giải thích: Evidence: going to.
Cấp độ: B1\n\nSai: The film is starting at 8 every evening.
Đúng: The film starts at 8 every evening.
Giải thích: Timetable: present simple.
Cấp độ: B1\n\nSai: When I will finish, I’ll call you.
Đúng: When I finish, I’ll call you.
Giải thích: Time clause: present simple.
Cấp độ: B1\n\nSai: “There’s no milk.” “I’m going to buy some.” (decided now)
Đúng: “There’s no milk.” “I’ll buy some.”
Giải thích: Decision now: will.
Cấp độ: B1\n\nSai: I’m going to will travel next week.
Đúng: I’m going to travel next week.
Giải thích: One future form only.
Cấp độ: B1\n\nSai: I’m living here for five years.
Đúng: I’ve been living here for five years.
Giải thích: From the past to now.
Cấp độ: B1\n\nSai: How long are you waiting?
Đúng: How long have you been waiting?
Giải thích: How long…? up to now.
Cấp độ: B1\n\nSai: She’s been knowing him since 2010.
Đúng: She’s known him since 2010.
Giải thích: Know is stative.
Cấp độ: B1\n\nSai: I’ve been work all day.
Đúng: I’ve been working all day.
Giải thích: Been + -ing.
Cấp độ: B1\n\nSai: We’ve been studying since three hours.
Đúng: We’ve been studying for three hours.
Giải thích: Period: for.
Cấp độ: B1\n\nSai: He have been playing tennis.
Đúng: He has been playing tennis.
Giải thích: He has.
Cấp độ: B1\n\nSai: I’ve been drinking four coffees today.
Đúng: I’ve drunk four coffees today.
Giải thích: How many: simple.
Cấp độ: B1\n\nSai: I’ve cleaned the house all day. I’m exhausted.
Đúng: I’ve been cleaning the house all day.
Giải thích: Activity and how long: continuous.
Cấp độ: B1\n\nSai: How long have you been knowing Ruth?
Đúng: How long have you known Ruth?
Giải thích: Know is stative.
Cấp độ: B1\n\nSai: I’ve been finishing the book. Do you want to read it?
Đúng: I’ve finished the book. Do you want to read it?
Giải thích: Completed result: simple.
Cấp độ: B1\n\nSai: She’s been visiting Paris three times.
Đúng: She’s visited Paris three times.
Giải thích: How many times: simple.
Cấp độ: B1\n\nSai: Have you ever been seeing a ghost?
Đúng: Have you ever seen a ghost?
Giải thích: Ever: simple.
Cấp độ: B1\n\nSai: When I got home, my brother already ate all the pizza.
Đúng: When I got home, my brother had already eaten all the pizza.
Giải thích: Earlier action: past perfect.
Cấp độ: B1\n\nSai: I had went to bed when you called.
Đúng: I had gone to bed when you called.
Giải thích: Participle: gone.
Cấp độ: B1\n\nSai: I have never seen snow before I moved to Canada.
Đúng: I had never seen snow before I moved to Canada.
Giải thích: Before a past moment: past perfect.
Cấp độ: B1\n\nSai: She was tired because she has worked all night.
Đúng: She was tired because she had worked all night.
Giải thích: Past explanation: past perfect.
Cấp độ: B1\n\nSai: Did you had finished before he arrived?
Đúng: Had you finished before he arrived?
Giải thích: Question: Had you…?
Cấp độ: B1\n\nSai: By the time we arrived, the shop closed.
Đúng: By the time we arrived, the shop had closed.
Giải thích: By the time: past perfect.
Cấp độ: B1\n\nSai: I walked home when it started to rain.
Đúng: I was walking home when it started to rain.
Giải thích: Background action in progress: continuous.
Cấp độ: B1\n\nSai: While I was driving, I was seeing an accident.
Đúng: While I was driving, I saw an accident.
Giải thích: Short event: past simple.
Cấp độ: B1\n\nSai: When we arrived, the party already finished.
Đúng: When we arrived, the party had already finished.
Giải thích: Earlier event: past perfect.
Cấp độ: B1\n\nSai: It rained and I was walking in the park suddenly.
Đúng: It was raining and I was walking in the park. Suddenly…
Giải thích: Background first, then the event.
Cấp độ: B1\n\nSai: At the end, we found the hotel.
Đúng: In the end, we found the hotel.
Giải thích: In the end = finally.
Cấp độ: B1\n\nSai: I was knowing the answer.
Đúng: I knew the answer.
Giải thích: Know is stative: no continuous.
Cấp độ: B1\n\nSai: By 2030, I will finish my studies.
Đúng: By 2030, I will have finished my studies.
Giải thích: Completed by then: future perfect.
Cấp độ: B2\n\nSai: This time next week, I will lie on a beach.
Đúng: This time next week, I will be lying on a beach.
Giải thích: In progress then: continuous.
Cấp độ: B2\n\nSai: By the time you will come, I’ll have left.
Đúng: By the time you come, I’ll have left.
Giải thích: Present after by the time.
Cấp độ: B2\n\nSai: I’ll have finish it by six.
Đúng: I’ll have finished it by six.
Giải thích: Past participle.
Cấp độ: B2\n\nSai: In June, I’ll have work here for five years.
Đúng: In June, I’ll have been working here for five years. / I’ll have worked here for five years.
Giải thích: Duration: have been + -ing (or have + participle).
Cấp độ: B2\n\nSai: Will you use the car tonight? (very direct)
Đúng: Will you be using the car tonight?
Giải thích: More polite: continuous.
Cấp độ: B2\n\nSai: I was waiting for two hours when the bus came.
Đúng: I had been waiting for two hours when the bus came.
Giải thích: Duration up to a past moment.
Cấp độ: B2\n\nSai: She had been knowing him since school.
Đúng: She had known him since school.
Giải thích: Know is stative.
Cấp độ: B2\n\nSai: He had been written five books by 1990.
Đúng: He had written five books by 1990.
Giải thích: How many: simple.
Cấp độ: B2\n\nSai: They had been work all day.
Đúng: They had been working all day.
Giải thích: Been + -ing.
Cấp độ: B2\n\nSai: I have been waiting for an hour when she arrived.
Đúng: I had been waiting for an hour when she arrived.
Giải thích: Past reference: had been.
Cấp độ: B2\n\nSai: Had you being sleeping?
Đúng: Had you been sleeping?
Giải thích: Been, not being.
Cấp độ: B2\n\nSai: I will call you yesterday, but I forgot.
Đúng: I was going to call you yesterday, but I forgot.
Giải thích: Past plan.
Cấp độ: B2\n\nSai: I knew she will say yes.
Đúng: I knew she would say yes.
Giải thích: Prediction from the past: would.
Cấp độ: B2\n\nSai: I was about leaving when he came.
Đúng: I was about to leave when he came.
Giải thích: About to + base form.
Cấp độ: B2\n\nSai: We were going to went to Rome.
Đúng: We were going to go to Rome.
Giải thích: Going to + base form.
Cấp độ: B2\n\nSai: They was going to buy a house.
Đúng: They were going to buy a house.
Giải thích: They were.
Cấp độ: B2\n\nSai: I thought it is going to rain.
Đúng: I thought it was going to rain.
Giải thích: Past reporting verb: was going to.
Cấp độ: B2\n\nSai: I’m knowing her for years.
Đúng: I’ve known her for years.
Giải thích: Know is a state.
Cấp độ: B2\n\nSai: I’m not believing you!
Đúng: I don’t believe you!
Giải thích: Believe is a state.
Cấp độ: B2\n\nSai: She’s having a big house.
Đúng: She has a big house.
Giải thích: Possession: state.
Cấp độ: B2\n\nSai: What do you think about? You look worried.
Đúng: What are you thinking about?
Giải thích: Mental activity now.
Cấp độ: B2\n\nSai: This cake is tasting amazing.
Đúng: This cake tastes amazing.
Giải thích: Quality: state.
Cấp độ: B2\n\nSai: He is being tall.
Đúng: He is tall.
Giải thích: Be being is only for behaviour.
Cấp độ: B2\n\nSai: I’ve been writing three emails today.
Đúng: I’ve written three emails today.
Giải thích: Numbers / completed: perfect simple.
Cấp độ: C1\n\nSai: She is knowing the answer.
Đúng: She knows the answer.
Giải thích: Know: state verb.
Cấp độ: C1\n\nSai: He always loses his keys! (annoyed)
Đúng: He’s always losing his keys!
Giải thích: Irritation: always + continuous.
Cấp độ: C1\n\nSai: I live with my aunt this month.
Đúng: I’m living with my aunt this month.
Giải thích: Temporary: continuous.
Cấp độ: C1\n\nSai: I think of moving to Spain. (considering)
Đúng: I’m thinking of moving to Spain.
Giải thích: Dynamic meaning: continuous.
Cấp độ: C1\n\nSai: How long do you study English?
Đúng: How long have you been studying English?
Giải thích: Duration to now: perfect continuous.
Cấp độ: C1\n\nSai: The bus is due to arriving at 8.
Đúng: The bus is due to arrive at 8.
Giải thích: Due to + base.
Cấp độ: C1\n\nSai: He was on the verge to quit.
Đúng: He was on the verge of quitting.
Giải thích: Of + -ing.
Cấp độ: C1\n\nSai: Hurry, the train is about leaving!
Đúng: Hurry, the train is about to leave!
Giải thích: About to + base.
Cấp độ: C1\n\nSai: The minister will to visit Paris. (headline)
Đúng: Minister to visit Paris.
Giải thích: Headline: to + base.
Cấp độ: C1\n\nSai: I was going to calling you.
Đúng: I was going to call you.
Giải thích: Going to + base.
Cấp độ: C1\n\nSai: The baby is due on May.
Đúng: The baby is due in May.
Giải thích: In + month.
Cấp độ: C1\n\nSai: In his essay, Orwell argued that… (essay about the text)
Đúng: In his essay, Orwell argues that…
Giải thích: Reporting present for texts.
Cấp độ: C2\n\nSai: I was wondering if you can help me.
Đúng: I was wondering if you could help me.
Giải thích: Keep the distance: could.
Cấp độ: C2\n\nSai: Police arrested a man. (breaking news headline, first line)
Đúng: Police have arrested a man.
Giải thích: News: present perfect first.
Cấp độ: C2\n\nSai: So I was walking home and then this dog comes and bit me.
Đúng: So I’m walking home and this dog comes up and bites me.
Giải thích: Be consistent within the switch.
Cấp độ: C2\n\nSai: The film told the story of a young chef. (review)
Đúng: The film tells the story of a young chef.
Giải thích: Summary present.
Cấp độ: C2\n\nSai: I wanted asking you something.
Đúng: I wanted to ask you something.
Giải thích: Want + to.
Cấp độ: C2\n\nSai: Last month she said she will call me tomorrow.
Đúng: Last month she said she would call me the next day.
Giải thích: Changed situation.
Cấp độ: C2\n\nSai: He says he would come later. (said just now)
Đúng: He says he’ll come later.
Giải thích: Present reporting: no shift.
Cấp độ: C2\n\nSai: When I arrived, I had seen that the door had been open and had called the police.
Đúng: When I arrived, I saw that the door was open and called the police.
Giải thích: Too much past perfect.
Cấp độ: C2\n\nSai: She said me that she was tired.
Đúng: She told me / said that she was tired.
Giải thích: Said + that / told + person.
Cấp độ: C2\n\nSai: The teacher said that the Earth went round the Sun.
Đúng: The teacher said that the Earth goes round the Sun. (preferred)
Giải thích: General truth.
Cấp độ: C2\n\nSai: He said he can’t come here tomorrow. (reported a week later, in another city)
Đúng: He said he couldn’t come there the next day.
Giải thích: Context changed.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 44
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-06', id, 'toeic', 'grammar', 'Grammar — Adverbs of place, time and focus', 'Sai: I go always to work by bus.
Đúng: I always go to work by bus.
Giải thích: Before the main verb.
Cấp độ: A1\n\nSai: She always is happy.
Đúng: She is always happy.
Giải thích: After be.
Cấp độ: A1\n\nSai: I don’t never eat meat.
Đúng: I never eat meat.
Giải thích: One negative: never + affirmative verb.
Cấp độ: A1\n\nSai: He usually walk to school.
Đúng: He usually walks to school.
Giải thích: The verb keeps its -s.
Cấp độ: A1\n\nSai: I every day have coffee.
Đúng: I have coffee every day.
Giải thích: Every day goes at the end.
Cấp độ: A1\n\nSai: I go to the gym two times a week.
Đúng: I go to the gym twice a week.
Giải thích: Twice, not two times.
Cấp độ: A1\n\nSai: He drives very careful.
Đúng: He drives very carefully.
Giải thích: Describes drives: adverb.
Cấp độ: A2\n\nSai: She speaks English very good.
Đúng: She speaks English very well.
Giải thích: good → well.
Cấp độ: A2\n\nSai: I work hardly every day.
Đúng: I work hard every day.
Giải thích: Hardly = almost not.
Cấp độ: A2\n\nSai: He speaks fluently Spanish.
Đúng: He speaks Spanish fluently.
Giải thích: Adverb after the object.
Cấp độ: A2\n\nSai: You look tiredly.
Đúng: You look tired.
Giải thích: After look: adjective.
Cấp độ: A2\n\nSai: The bus goes very fastly.
Đúng: The bus goes very fast.
Giải thích: fast → fast.
Cấp độ: A2\n\nSai: The room isn’t enough big.
Đúng: The room isn’t big enough.
Giải thích: Adjective + enough.
Cấp độ: B1\n\nSai: It’s too much expensive.
Đúng: It’s too expensive. / It’s much too expensive.
Giải thích: Too + adjective.
Cấp độ: B1\n\nSai: There is too many traffic.
Đúng: There is too much traffic.
Giải thích: Uncountable: too much.
Cấp độ: B1\n\nSai: We don’t have money enough.
Đúng: We don’t have enough money.
Giải thích: Enough + noun.
Cấp độ: B1\n\nSai: It’s a quite good idea.
Đúng: It’s quite a good idea.
Giải thích: Quite a + noun.
Cấp độ: B1\n\nSai: The cake is too delicious! (positive)
Đúng: The cake is so delicious! / really delicious!
Giải thích: Too = a problem.
Cấp độ: B1\n\nSai: I like very much chocolate.
Đúng: I like chocolate very much.
Giải thích: Verb + object together.
Cấp độ: B2\n\nSai: She is going always to the gym.
Đúng: She is always going to the gym.
Giải thích: After the first auxiliary.
Cấp độ: B2\n\nSai: I have finished already my homework.
Đúng: I have already finished my homework. / I have finished my homework already.
Giải thích: Not between verb and object.
Cấp độ: B2\n\nSai: He drives very carefully his car.
Đúng: He drives his car very carefully.
Giải thích: Manner at the end.
Cấp độ: B2\n\nSai: I yet haven’t decided.
Đúng: I haven’t decided yet. / I still haven’t decided.
Giải thích: Yet at the end.
Cấp độ: B2\n\nSai: Always I drink coffee in the morning.
Đúng: I always drink coffee in the morning.
Giải thích: Mid position (not at the start for always).
Cấp độ: B2\n\nSai: Surprising, nobody complained.
Đúng: Surprisingly, nobody complained.
Giải thích: Adverb form.
Cấp độ: C1\n\nSai: Arguable, this is the best pizza in town.
Đúng: Arguably, this is the best pizza in town.
Giải thích: Adverb form.
Cấp độ: C1\n\nSai: He has resigned apparently from his job.
Đúng: He has apparently resigned from his job.
Giải thích: Mid position: before the main verb.
Cấp độ: C1\n\nSai: Presumably, the earth is round.
Đúng: Clearly / Undoubtedly, the earth is round.
Giải thích: Presumably = a guess.
Cấp độ: C1\n\nSai: Ironically, it rained a lot in London. (normal)
Đúng: Unsurprisingly, it rained a lot in London.
Giải thích: Ironic = the opposite of what you expect.
Cấp độ: C1\n\nSai: Hopefully the rain stops tomorrow. (no comma, very formal text)
Đúng: Hopefully, the rain will stop tomorrow.
Giải thích: Comma + future.
Cấp độ: C1\n\nSai: I was highly disappointed with the result.
Đúng: I was bitterly / deeply disappointed with the result.
Giải thích: Natural collocation.
Cấp độ: C1\n\nSai: This hotel is deeply recommended.
Đúng: This hotel is highly recommended.
Giải thích: Highly recommended.
Cấp độ: C1\n\nSai: I am strongly aware of the problem.
Đúng: I am fully / well aware of the problem.
Giải thích: Fully aware.
Cấp độ: C1\n\nSai: It’s highly impossible.
Đúng: It’s completely impossible.
Giải thích: Extreme adjective.
Cấp độ: C1\n\nSai: He was badly ill for weeks.
Đúng: He was seriously ill for weeks.
Giải thích: Seriously ill.
Cấp độ: C1\n\nSai: The service was hardly slow.
Đúng: The service was painfully slow.
Giải thích: Hardly = almost not.
Cấp độ: C1\n\nSai: She speaks fluently Japanese.
Đúng: She speaks Japanese fluently.
Giải thích: Verb + object together.
Cấp độ: C2\n\nSai: He last night at the party sang beautifully.
Đúng: He sang beautifully at the party last night.
Giải thích: Manner → place → time at the end.
Cấp độ: C2\n\nSai: Suddenly the phone rang, and suddenly the lights went out, and suddenly…
Đúng: Suddenly, the phone rang. Seconds later, the lights went out.
Giải thích: Vary adverbials.
Cấp độ: C2\n\nSai: The agreement was reached after twelve hours of tense talks between both governments in Geneva.
Đúng: After twelve hours of tense talks in Geneva, the two governments reached an agreement.
Giải thích: Balance.
Cấp độ: C2\n\nSai: I always have hated mornings.
Đúng: I have always hated mornings.
Giải thích: Mid position after the first auxiliary.
Cấp độ: C2\n\nSai: Slowly the door opened (in fiction, for effect).
Đúng: Slowly, the door opened.
Giải thích: Comma helps the pause.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 45
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-07', id, 'toeic', 'grammar', 'Grammar — Câu, câu hỏi và liên từ', 'Sai: Where you live?
Đúng: Where do you live?
Giải thích: The question needs do.
Cấp độ: A1\n\nSai: What time the bus leaves?
Đúng: What time does the bus leave?
Giải thích: does + subject + base form.
Cấp độ: A1\n\nSai: How many is the rent?
Đúng: How much is the rent?
Giải thích: A price: how much.
Cấp độ: A1\n\nSai: How much rooms are there?
Đúng: How many rooms are there?
Giải thích: Rooms can be counted: how many.
Cấp độ: A1\n\nSai: How is called the street?
Đúng: What is the street called? / What’s the name of the street?
Giải thích: To ask for a name, use what.
Cấp độ: A1\n\nSai: Why you are late?
Đúng: Why are you late?
Giải thích: With be: be before the subject.
Cấp độ: A1\n\nSai: Because I was tired, so I went to bed.
Đúng: I was tired, so I went to bed. / Because I was tired, I went to bed.
Giải thích: One connector only.
Cấp độ: A1\n\nSai: I don’t like tea and coffee.
Đúng: I don’t like tea or coffee.
Giải thích: Negative: or.
Cấp độ: A1\n\nSai: I like the city but, it’s expensive.
Đúng: I like the city, but it’s expensive.
Giải thích: The comma goes before but.
Cấp độ: A1\n\nSai: I’m learning English so I want a new job.
Đúng: I’m learning English because I want a new job.
Giải thích: The second part is the reason: because.
Cấp độ: A1\n\nSai: She’s nice and but shy.
Đúng: She’s nice but shy.
Giải thích: Choose one: but.
Cấp độ: A1\n\nSai: Who did call you last night?
Đúng: Who called you last night?
Giải thích: Who is the subject: no did.
Cấp độ: A2\n\nSai: What did happen at the party?
Đúng: What happened at the party?
Giải thích: What is the subject.
Cấp độ: A2\n\nSai: Who you met at the party?
Đúng: Who did you meet at the party?
Giải thích: Object question: did.
Cấp độ: A2\n\nSai: Who live in that house?
Đúng: Who lives in that house?
Giải thích: Present subject: -s.
Cấp độ: A2\n\nSai: Which team did win?
Đúng: Which team won?
Giải thích: Subject: no did.
Cấp độ: A2\n\nSai: “Who made this cake?” “Anna made.”
Đúng: “Who made this cake?” “Anna did.”
Giải thích: Short answer: subject + did.
Cấp độ: A2\n\nSai: Because I was hungry, so I ate a sandwich.
Đúng: Because I was hungry, I ate a sandwich. / I was hungry, so I ate a sandwich.
Giải thích: One connector only.
Cấp độ: A2\n\nSai: Although it was late, but we continued.
Đúng: Although it was late, we continued.
Giải thích: Although or but, not both.
Cấp độ: A2\n\nSai: I like the city, however it’s expensive.
Đúng: I like the city. However, it’s expensive.
Giải thích: However starts a new sentence.
Cấp độ: A2\n\nSai: I stayed at home so I was ill.
Đúng: I stayed at home because I was ill.
Giải thích: Reason: because.
Cấp độ: A2\n\nSai: It was expensive. Although, we bought it.
Đúng: It was expensive. However, we bought it.
Giải thích: Between sentences: however.
Cấp độ: A2\n\nSai: I didn’t go because of I was tired.
Đúng: I didn’t go because I was tired.
Giải thích: Because + clause (because of + noun).
Cấp độ: A2\n\nSai: You like jazz, isn’t it?
Đúng: You like jazz, don’t you?
Giải thích: No auxiliary: do.
Cấp độ: B1\n\nSai: She can drive, doesn’t she?
Đúng: She can drive, can’t she?
Giải thích: Repeat the modal.
Cấp độ: B1\n\nSai: They went to Spain, didn’t it?
Đúng: They went to Spain, didn’t they?
Giải thích: Pronoun: they.
Cấp độ: B1\n\nSai: I’m late, amn’t I?
Đúng: I’m late, aren’t I?
Giải thích: Special form.
Cấp độ: B1\n\nSai: He never calls, doesn’t he?
Đúng: He never calls, does he?
Giải thích: Never → positive tag.
Cấp độ: B1\n\nSai: You haven’t finished, haven’t you?
Đúng: You haven’t finished, have you?
Giải thích: Negative → positive tag.
Cấp độ: B1\n\nSai: Could you tell me where is the post office?
Đúng: Could you tell me where the post office is?
Giải thích: Statement order.
Cấp độ: B1\n\nSai: Do you know what time does the shop close?
Đúng: Do you know what time the shop closes?
Giải thích: No does; closes.
Cấp độ: B1\n\nSai: Can you tell me does this bus go to the airport?
Đúng: Can you tell me if this bus goes to the airport?
Giải thích: If + statement.
Cấp độ: B1\n\nSai: I wonder where did she go?
Đúng: I wonder where she went.
Giải thích: Statement order, full stop.
Cấp độ: B1\n\nSai: Do you know how much costs this?
Đúng: Do you know how much this costs?
Giải thích: Subject + verb.
Cấp độ: B1\n\nSai: Could you tell me that if there is a lift?
Đúng: Could you tell me if there is a lift?
Giải thích: No that before if.
Cấp độ: B1\n\nSai: “I love tennis.” “So I do.”
Đúng: “I love tennis.” “So do I.”
Giải thích: So + auxiliary + subject.
Cấp độ: B1\n\nSai: “I don’t eat meat.” “So don’t I.”
Đúng: “I don’t eat meat.” “Neither do I.”
Giải thích: Negative: neither.
Cấp độ: B1\n\nSai: “I’m from Spain.” “So do I.”
Đúng: “I’m from Spain.” “So am I.”
Giải thích: Match the auxiliary.
Cấp độ: B1\n\nSai: “I went to the party.” “So do I.”
Đúng: “I went to the party.” “So did I.”
Giải thích: Past: did.
Cấp độ: B1\n\nSai: “I can’t swim.” “Neither I can.”
Đúng: “I can’t swim.” “Neither can I.”
Giải thích: Word order.
Cấp độ: B1\n\nSai: “I didn’t like it.” “Me too.” (agreeing)
Đúng: “I didn’t like it.” “Me neither.”
Giải thích: Negative: me neither.
Cấp độ: B1\n\nSai: Despite it was late, we continued.
Đúng: Although it was late, we continued. / Despite the late hour, we continued.
Giải thích: Despite + noun / -ing.
Cấp độ: B1\n\nSai: Although the rain, we played.
Đúng: Despite the rain, we played. / Although it was raining, we played.
Giải thích: Although + clause.
Cấp độ: B1\n\nSai: Despite of the cost, they bought it.
Đúng: Despite the cost, they bought it.
Giải thích: Despite (no of).
Cấp độ: B1\n\nSai: In spite the noise, I slept well.
Đúng: In spite of the noise, I slept well.
Giải thích: In spite of.
Cấp độ: B1\n\nSai: Although she was tired, but she worked.
Đúng: Although she was tired, she worked.
Giải thích: No but after although.
Cấp độ: B1\n\nSai: Despite feel ill, he went to work.
Đúng: Despite feeling ill, he went to work.
Giải thích: Despite + -ing.
Cấp độ: B1\n\nSai: I study hard for pass the exam.
Đúng: I study hard to pass the exam. / in order to pass
Giải thích: Purpose + verb: to.
Cấp độ: B1\n\nSai: It was such cold that we stayed home.
Đúng: It was so cold that we stayed home.
Giải thích: So + adjective.
Cấp độ: B1\n\nSai: She is so a kind person.
Đúng: She is such a kind person.
Giải thích: Such a + adjective + noun.
Cấp độ: B1\n\nSai: I left early so that not to miss the bus.
Đúng: I left early so that I wouldn’t miss the bus. / so as not to miss the bus.
Giải thích: So that + clause.
Cấp độ: B1\n\nSai: There was so many noise that I couldn’t sleep.
Đúng: There was so much noise that I couldn’t sleep.
Giải thích: Uncountable: so much.
Cấp độ: B1\n\nSai: He speaks slowly in order that everyone understand.
Đúng: He speaks slowly so that everyone can understand.
Giải thích: So that + subject + can.
Cấp độ: B1\n\nSai: Driving to work, the radio played my favourite song.
Đúng: Driving to work, I heard my favourite song on the radio.
Giải thích: Same subject: I was driving.
Cấp độ: B2\n\nSai: Finished my homework, I went out.
Đúng: Having finished my homework, I went out.
Giải thích: Earlier action: having + past participle.
Cấp độ: B2\n\nSai: Writing in 1605, the book is still popular.
Đúng: Written in 1605, the book is still popular.
Giải thích: Passive: written.
Cấp độ: B2\n\nSai: Not having money, so I stayed home.
Đúng: Not having any money, I stayed home.
Giải thích: No so: the participle already shows the reason.
Cấp độ: B2\n\nSai: The people waited outside were angry.
Đúng: The people waiting outside were angry.
Giải thích: Active: who were waiting → waiting.
Cấp độ: B2\n\nSai: After to finish, we had dinner.
Đúng: After finishing, we had dinner.
Giải thích: Conjunction + -ing.
Cấp độ: B2\n\nSai: What I need it is a holiday.
Đúng: What I need is a holiday.
Giải thích: No it after the What-clause.
Cấp độ: B2\n\nSai: It was my sister which told me.
Đúng: It was my sister who told me.
Giải thích: People: who (or that).
Cấp độ: B2\n\nSai: What she did was phoned her lawyer.
Đúng: What she did was phone her lawyer.
Giải thích: Base form after What … did was.
Cấp độ: B2\n\nSai: All what I want is peace.
Đúng: All I want is peace.
Giải thích: All + clause (no what).
Cấp độ: B2\n\nSai: The thing what worries me is money.
Đúng: The thing that worries me is money.
Giải thích: The thing that / which.
Cấp độ: B2\n\nSai: Is the price that I don’t like.
Đúng: It’s the price that I don’t like.
Giải thích: It-clefts need it.
Cấp độ: B2\n\nSai: Despite it was late, we continued.
Đúng: Although it was late, we continued. / Despite the late hour, we continued.
Giải thích: Despite + noun / -ing, not a clause.
Cấp độ: B2\n\nSai: The plan is good, however it is expensive.
Đúng: The plan is good. However, it is expensive.
Giải thích: However links sentences: full stop or semicolon before.
Cấp độ: B2\n\nSai: In spite of to be tired, she went out.
Đúng: In spite of being tired, she went out.
Giải thích: In spite of + -ing.
Cấp độ: B2\n\nSai: Moreover of the price, the quality is poor.
Đúng: In addition to the price, the quality is poor.
Giải thích: Moreover stands alone; use in addition to + noun.
Cấp độ: B2\n\nSai: Although it was cheap, but it broke.
Đúng: Although it was cheap, it broke.
Giải thích: Not although … but.
Cấp độ: B2\n\nSai: On the other side, it is risky.
Đúng: On the other hand, it is risky.
Giải thích: Fixed phrase: on the other hand.
Cấp độ: B2\n\nSai: Actually I work in a bank. (meaning now)
Đúng: At the moment / Currently, I work in a bank.
Giải thích: Actually = in fact, not now.
Cấp độ: B2\n\nSai: The food was bad. Although, the view was nice.
Đúng: The food was bad. The view was nice, though.
Giải thích: Although needs a clause; though at the end.
Cấp độ: B2\n\nSai: By the way, as I said, the hotel was awful.
Đúng: Anyway, as I was saying, the hotel was awful.
Giải thích: Return to the topic: anyway / as I was saying.
Cấp độ: B2\n\nSai: In my honest, it was boring.
Đúng: To be honest, it was boring.
Giải thích: Fixed phrase: to be honest.
Cấp độ: B2\n\nSai: Moreover, did you see the match? (with a friend)
Đúng: By the way, did you see the match?
Giải thích: Moreover is formal writing.
Cấp độ: B2\n\nSai: Mind you that it’s cheap.
Đúng: Mind you, it’s cheap.
Giải thích: Mind you + comma, no that.
Cấp độ: B2\n\nSai: “Is it raining?” “I think yes.”
Đúng: “I think so.”
Giải thích: Think so.
Cấp độ: B2\n\nSai: “Will it hurt?” “I hope no.”
Đúng: “I hope not.”
Giải thích: Hope not.
Cấp độ: B2\n\nSai: “I love pizza.” “So I do.”
Đúng: “So do I.”
Giải thích: So + auxiliary + subject.
Cấp độ: B2\n\nSai: “I can’t swim.” “Neither I can.”
Đúng: “Neither can I.”
Giải thích: Inversion.
Cấp độ: B2\n\nSai: I like the blue shoes, not the red.
Đúng: I like the blue shoes, not the red ones.
Giải thích: Use ones.
Cấp độ: B2\n\nSai: “Do you want to come?” “I’d love.”
Đúng: “I’d love to.”
Giải thích: Keep to.
Cấp độ: B2\n\nSai: Never I have tasted anything like it.
Đúng: Never have I tasted anything like it.
Giải thích: Invert the auxiliary.
Cấp độ: C1\n\nSai: Not only she plays the piano, but she also sings.
Đúng: Not only does she play the piano, but she also sings.
Giải thích: Do-support.
Cấp độ: C1\n\nSai: No sooner had he left when she arrived.
Đúng: No sooner had he left than she arrived.
Giải thích: No sooner… than.
Cấp độ: C1\n\nSai: Only when did I arrive I understood.
Đúng: Only when I arrived did I understand.
Giải thích: Invert the main clause.
Cấp độ: C1\n\nSai: Rarely we see such talent.
Đúng: Rarely do we see such talent.
Giải thích: Do-support.
Cấp độ: C1\n\nSai: Hardly I had sat down than the bell rang.
Đúng: Hardly had I sat down when the bell rang.
Giải thích: Hardly had… when.
Cấp độ: C1\n\nSai: So tired she was that she fell asleep.
Đúng: So tired was she that she fell asleep.
Giải thích: Invert after So + adjective.
Cấp độ: C1\n\nSai: Such the noise was that nobody slept.
Đúng: Such was the noise that nobody slept.
Giải thích: Such was + noun.
Cấp độ: C1\n\nSai: Here comes it!
Đúng: Here it comes!
Giải thích: Pronoun: no inversion.
Cấp độ: C1\n\nSai: I did called you yesterday.
Đúng: I did call you yesterday.
Giải thích: Did + base form.
Cấp độ: C1\n\nSai: Gone is the days when we were young.
Đúng: Gone are the days when we were young.
Giải thích: Plural: are.
Cấp độ: C1\n\nSai: Strange as may it seem, I agree.
Đúng: Strange as it may seem, I agree.
Giải thích: Adjective + as + subject + verb.
Cấp độ: C1\n\nSai: There was a significantly increase in sales.
Đúng: There was a significant increase in sales.
Giải thích: Adjective before a noun.
Cấp độ: C1\n\nSai: The decide of the board surprised everyone.
Đúng: The decision of the board / The board’s decision surprised everyone.
Giải thích: Noun form.
Cấp độ: C1\n\nSai: They made a research on climate change.
Đúng: They carried out research on climate change.
Giải thích: Collocation; research is uncountable.
Cấp độ: C1\n\nSai: The bad weather resulted the delay.
Đúng: The bad weather resulted in the delay.
Giải thích: Result in.
Cấp độ: C1\n\nSai: The grow of the city has been fast.
Đúng: The growth of the city has been fast.
Giải thích: Noun: growth.
Cấp độ: C1\n\nSai: They reached to an agreement.
Đúng: They reached an agreement.
Giải thích: Reach + object.
Cấp độ: C1\n\nSai: Once opening, the bottle must be kept cold.
Đúng: Once opened, the bottle must be kept cold.
Giải thích: Passive: opened.
Cấp độ: C1\n\nSai: While in London, my wallet was stolen.
Đúng: While I was in London, my wallet was stolen.
Giải thích: Different subjects (I / my wallet): use a full clause.
Cấp độ: C1\n\nSai: If necessary you, call me.
Đúng: If necessary, call me.
Giải thích: No extra subject.
Cấp độ: C1\n\nSai: With prices rise, people save less.
Đúng: With prices rising, people save less.
Giải thích: With + noun + -ing.
Cấp độ: C1\n\nSai: The meeting was over, we left.
Đúng: The meeting over, we left. / When the meeting was over, we left.
Giải thích: Absolute clause has no finite verb.
Cấp độ: C1\n\nSai: Although tiring, she continued. (she was tired)
Đúng: Although tired, she continued.
Giải thích: Tired = how she felt.
Cấp độ: C1\n\nSai: However I try hard, I can’t do it.
Đúng: However hard I try, I can’t do it.
Giải thích: However + adjective / adverb together.
Cấp độ: C1\n\nSai: Much as I like her, but I can’t work with her.
Đúng: Much as I like her, I can’t work with her.
Giải thích: No but.
Cấp độ: C1\n\nSai: Whatever you will decide, tell me.
Đúng: Whatever you decide, tell me.
Giải thích: Present for future.
Cấp độ: C1\n\nSai: No matter how much tired she is, she studies.
Đúng: No matter how tired she is, she studies.
Giải thích: How + adjective.
Cấp độ: C1\n\nSai: Hard as was it, we continued.
Đúng: Hard as it was, we continued.
Giải thích: Subject + verb.
Cấp độ: C1\n\nSai: Even if it’s raining now, we’re going.
Đúng: Even though it’s raining now, we’re going.
Giải thích: Fact: even though.
Cấp độ: C1\n\nSai: Such a changes are difficult.
Đúng: Such changes are difficult.
Giải thích: Plural: no a.
Cấp độ: C1\n\nSai: Cats, dogs and birds: the latter are my favourite.
Đúng: Cats, dogs and birds: birds are my favourite.
Giải thích: Former / latter: only two items.
Cấp độ: C1\n\nSai: They promised to help but didn’t do it so.
Đúng: They promised to help but didn’t do so.
Giải thích: Do so.
Cấp độ: C1\n\nSai: Prices rose. This rise of prices of the products…
Đúng: Prices rose. This increase…
Giải thích: Avoid heavy repetition.
Cấp độ: C1\n\nSai: The city banned cars. This was criticised. This was a mistake. (unclear)
Đúng: The city banned cars. This decision was criticised. Many saw it as a mistake.
Giải thích: Clear reference.
Cấp độ: C1\n\nSai: I prefer the red shoes than the blue one.
Đúng: I prefer the red shoes to the blue ones.
Giải thích: Ones for plural.
Cấp độ: C1\n\nSai: Dear Sir, the product was kind of broken and stuff.
Đúng: Dear Sir, the product arrived damaged.
Giải thích: Too informal for a formal letter.
Cấp độ: C1\n\nSai: My brother, is really tall.
Đúng: My brother, he’s really tall. / My brother is really tall.
Giải thích: A header needs a pronoun.
Cấp độ: C1\n\nSai: It’s great that film.
Đúng: It’s great, that film.
Giải thích: A comma before the tail (pause in speech).
Cấp độ: C1\n\nSai: Sounds good it.
Đúng: Sounds good. / That sounds good.
Giải thích: Ellipsis drops the subject; don’t add it at the end.
Cấp độ: C1\n\nSai: There were twenty-odds people.
Đúng: There were twenty-odd people.
Giải thích: Twenty-odd (no s).
Cấp độ: C1\n\nSai: Approximately ish 50 people came. (to a friend)
Đúng: About 50 people came. / Fifty-ish people came.
Giải thích: Don’t mix formal and vague.
Cấp độ: C1\n\nSai: He never lied, nor he cheated.
Đúng: He never lied, nor did he cheat.
Giải thích: Invert after nor.
Cấp độ: C2\n\nSai: “Hello,” said she.
Đúng: “Hello,” she said.
Giải thích: Pronoun: no inversion (in modern English).
Cấp độ: C2\n\nSai: Even more impressive the final scene was.
Đúng: Even more impressive was the final scene.
Giải thích: Fronted complement + be + subject.
Cấp độ: C2\n\nSai: She worked harder than did.
Đúng: She worked harder than did her colleagues.
Giải thích: Needs a subject after the auxiliary.
Cấp độ: C2\n\nSai: I love jazz, and so love my parents.
Đúng: I love jazz, and so do my parents.
Giải thích: So + auxiliary + subject.
Cấp độ: C2\n\nSai: Kept in the safe were the jewel.
Đúng: Kept in the safe was the jewel.
Giải thích: Agreement with the subject (the jewel).
Cấp độ: C2\n\nSai: That the government would cancel the project after spending millions surprised nobody.
Đúng: It surprised nobody that the government cancelled the project after spending millions.
Giải thích: Heavy subject → extraposition.
Cấp độ: C2\n\nSai: I explained the new rules that the manager had sent us on Monday to them.
Đúng: I explained to them the new rules that the manager had sent us on Monday.
Giải thích: Heavy object last.
Cấp độ: C2\n\nSai: A farmer found the treasure. The treasure was in a field. A field near York.
Đúng: The treasure was found by a farmer in a field near York.
Giải thích: One flowing sentence.
Cấp độ: C2\n\nSai: Please switch the lights in the kitchen and the bathroom off.
Đúng: Please switch off the lights in the kitchen and the bathroom.
Giải thích: Long object after particle.
Cấp độ: C2\n\nSai: Our new product is popular. Young people mostly buy our new product.
Đúng: Our new product is popular, especially with young people.
Giải thích: Avoid repeating; new info at end.
Cấp độ: C2\n\nSai: A new café opened. Delicious cakes the café sells.
Đúng: A new café has opened. It sells delicious cakes.
Giải thích: Given (it) → new.
Cấp độ: C2\n\nSai: It was until midnight that he arrived.
Đúng: It was not until midnight that he arrived.
Giải thích: Not until.
Cấp độ: C2\n\nSai: That’s what I mean it.
Đúng: That’s what I mean.
Giải thích: No extra it.
Cấp độ: C2\n\nSai: Where we went wrong it was the budget.
Đúng: Where we went wrong was the budget.
Giải thích: No it.
Cấp độ: C2\n\nSai: It is this reason why we failed.
Đúng: It is for this reason that we failed. / This is why we failed.
Giải thích: Cleft form.
Cấp độ: C2\n\nSai: The thing is is that I’m tired.
Đúng: The thing is, I’m tired. / The thing is that I’m tired.
Giải thích: Avoid double is in writing.
Cấp độ: C2\n\nSai: How does it work is simple.
Đúng: How it works is simple.
Giải thích: No question order.
Cấp độ: C2\n\nSai: Having finished the report, the computer crashed.
Đúng: Having finished the report, I found that the computer had crashed. / Just after I had finished the report, the computer crashed.
Giải thích: Dangling modifier.
Cấp độ: C2\n\nSai: The aims are to reduce costs, improving quality and the training of staff.
Đúng: The aims are to reduce costs, improve quality and train staff.
Giải thích: Parallel structure.
Cấp độ: C2\n\nSai: Given that, prices are rising, we should act.
Đúng: Given that prices are rising, we should act.
Giải thích: No comma after given that.
Cấp độ: C2\n\nSai: The manager who, because the team, which was new, had made mistakes, was angry, called a meeting.
Đúng: The manager was angry because the new team had made mistakes, so she called a meeting.
Giải thích: Too much nesting.
Cấp độ: C2\n\nSai: Once that you arrive, call me.
Đúng: Once you arrive, call me.
Giải thích: Once + clause (no that).
Cấp độ: C2\n\nSai: Whereas the plan is good. It is expensive.
Đúng: Whereas the plan is good, it is expensive. / The plan is good; however, it is expensive.
Giải thích: A subordinate clause is not a sentence.
Cấp độ: C2\n\nSai: Many people left early. Because the music was bad. (essay)
Đúng: Many people left early because the music was bad.
Giải thích: Fragment in formal writing.
Cấp độ: C2\n\nSai: “Will you come?” “I’d love.”
Đúng: “I’d love to.”
Giải thích: Keep to.
Cấp độ: C2\n\nSai: I would help you if I could help.
Đúng: I would help you if I could.
Giải thích: Repetition: use ellipsis.
Cấp độ: C2\n\nSai: She speaks French and I speak French too and Tom speaks French.
Đúng: She speaks French, and so do Tom and I.
Giải thích: Too repetitive.
Cấp độ: C2\n\nSai: He is older than me am.
Đúng: He is older than me / than I am.
Giải thích: Choose one.
Cấp độ: C2\n\nSai: Dear Sir, received your letter. Will reply soon.
Đúng: Dear Sir, I have received your letter and will reply soon.
Giải thích: Note style is too informal for a formal letter.
Cấp độ: C2\n\nSai: The manager told the employee that he would be promoted.
Đúng: The manager told the employee, “You will be promoted.”
Giải thích: Unclear he.
Cấp độ: C2\n\nSai: We need more experienced teachers.
Đúng: We need more teachers with experience. / We need teachers who are more experienced.
Giải thích: More + adjective or more + noun?
Cấp độ: C2\n\nSai: All the trains didn’t stop at Leeds.
Đúng: None of the trains stopped at Leeds. / Not all of the trains stopped at Leeds.
Giải thích: Scope of not.
Cấp độ: C2\n\nSai: Visiting relatives can be boring.
Đúng: Going to visit relatives can be boring. / Relatives who visit can be boring.
Giải thích: -ing ambiguity.
Cấp độ: C2\n\nSai: I only eat fish on Fridays.
Đúng: I eat fish only on Fridays. / On Fridays I eat only fish.
Giải thích: Scope of only.
Cấp độ: C2\n\nSai: The police shot the man with the knife.
Đúng: The police shot the man who was holding a knife.
Giải thích: Attachment.
Cấp độ: C2\n\nSai: Dear Sir, we totally messed up your order, sorry!!
Đúng: Dear Sir, we sincerely apologise for the error in your order.
Giải thích: Too informal for a client.
Cấp độ: C2\n\nSai: Hey Tom! It has been ascertained that pizza is available.
Đúng: Hey Tom! Found out there’s pizza!
Giải thích: Too formal for a friend.
Cấp độ: C2\n\nSai: We regret to inform you that the meeting is gonna be postponed.
Đúng: We regret to inform you that the meeting has been postponed.
Giải thích: Mixed register.
Cấp độ: C2\n\nSai: Could you possibly be so kind as to pass the salt, mate?
Đúng: Could you pass the salt?
Giải thích: Over-formal in context.
Cấp độ: C2\n\nSai: The postponement of the event was decided because we wanted it.
Đúng: It has been decided to postpone the event.
Giải thích: Inconsistent: formal noun + personal reason.
Cấp độ: C2\n\nSai: Consequently, lol, we’re late.
Đúng: So we’re late. / Consequently, the delivery will be late.
Giải thích: Linker clashes with tone.
Cấp độ: C2\n\nSai: We want to listen, learning and to act.
Đúng: We want to listen, to learn and to act.
Giải thích: Parallel infinitives.
Cấp độ: C2\n\nSai: He is smart, kind and has a lot of patience.
Đúng: He is smart, kind and patient.
Giải thích: Three adjectives.
Cấp độ: C2\n\nSai: Not because it is easy, but hard.
Đúng: Not because it is easy, but because it is hard.
Giải thích: Parallel clauses.
Cấp độ: C2\n\nSai: The more you practise, you improve more.
Đúng: The more you practise, the more you improve.
Giải thích: Fixed frame.
Cấp độ: C2\n\nSai: She is admired not only for her talent but also because she works hard.
Đúng: She is admired not only for her talent but also for her hard work.
Giải thích: for + noun twice.
Cấp độ: C2\n\nSai: We will build, we teach, and we will lead.
Đúng: We will build, we will teach and we will lead.
Giải thích: Keep the anaphora.
Cấp độ: C2\n\nSai: “Gotten” is incorrect English.
Đúng: Gotten is standard American English.
Giải thích: Variety, not error.
Cấp độ: C2\n\nSai: Do you have got a pen?
Đúng: Have you got a pen? (BrE) / Do you have a pen? (both)
Giải thích: Never mix do + have got.
Cấp độ: C2\n\nSai: I suggest that he goes. (marked wrong in an American text)
Đúng: I suggest that he go. (AmE) / he goes / he should go (BrE)
Giải thích: Both are acceptable in their variety.
Cấp độ: C2\n\nSai: He needn’t to come.
Đúng: He needn’t come. / He doesn’t need to come.
Giải thích: needn’t + base form.
Cấp độ: C2\n\nSai: See you at the weekend, Monday through Friday I’m busy, y’all.
Đúng: Keep one variety: See you at the weekend; Monday to Friday I’m busy.
Giải thích: Avoid mixing in one text.
Cấp độ: C2\n\nSai: The family are (only American).
Đúng: The family are is typically British; AmE prefers The family is.
Giải thích: Know which is which.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 46
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-08', id, 'toeic', 'grammar', 'Grammar — Giới từ', 'Sai: See you in Monday.
Đúng: See you on Monday.
Giải thích: Days: on.
Cấp độ: A1\n\nSai: The film starts in 8 o’clock.
Đúng: The film starts at 8 o’clock.
Giải thích: Clock times: at.
Cấp độ: A1\n\nSai: My birthday is on July.
Đúng: My birthday is in July.
Giải thích: Months: in.
Cấp độ: A1\n\nSai: I work at the morning.
Đúng: I work in the morning.
Giải thích: Parts of the day: in the morning.
Cấp độ: A1\n\nSai: We go to Spain on next month.
Đúng: We go to Spain next month.
Giải thích: No preposition before next.
Cấp độ: A1\n\nSai: I sleep in the night.
Đúng: I sleep at night.
Giải thích: Night: at night.
Cấp độ: A1\n\nSai: The printer is next the window.
Đúng: The printer is next to the window.
Giải thích: Next to: two words.
Cấp độ: A1\n\nSai: The phone is in the table.
Đúng: The phone is on the table.
Giải thích: On a surface: on.
Cấp độ: A1\n\nSai: I’m in home.
Đúng: I’m at home.
Giải thích: At home.
Cấp độ: A1\n\nSai: There’s a car in front the house.
Đúng: There’s a car in front of the house.
Giải thích: In front of: three words.
Cấp độ: A1\n\nSai: The office is in the second floor.
Đúng: The office is on the second floor.
Giải thích: Floors: on.
Cấp độ: A1\n\nSai: The picture is in the wall.
Đúng: The picture is on the wall.
Giải thích: On a surface: on the wall.
Cấp độ: A1\n\nSai: She ran in the room.
Đúng: She ran into the room.
Giải thích: Movement: into.
Cấp độ: A2\n\nSai: We walked across the beach for an hour (following it).
Đúng: We walked along the beach for an hour.
Giải thích: Following a line: along.
Cấp độ: A2\n\nSai: The train goes across the tunnel.
Đúng: The train goes through the tunnel.
Giải thích: In and out: through.
Cấp độ: A2\n\nSai: Get out the car, please.
Đúng: Get out of the car, please.
Giải thích: Out of.
Cấp độ: A2\n\nSai: I got off the taxi.
Đúng: I got out of the taxi.
Giải thích: Cars and taxis: get out of.
Cấp độ: A2\n\nSai: The cat jumped on the wall and then over.
Đúng: The cat jumped onto the wall and then over it.
Giải thích: Movement to a surface: onto.
Cấp độ: A2\n\nSai: I’m interested on photography.
Đúng: I’m interested in photography.
Giải thích: Interested in.
Cấp độ: B1\n\nSai: It depends of you.
Đúng: It depends on you.
Giải thích: Depend on.
Cấp độ: B1\n\nSai: I’m good at cook.
Đúng: I’m good at cooking.
Giải thích: Preposition + -ing.
Cấp độ: B1\n\nSai: I’m waiting the bus.
Đúng: I’m waiting for the bus.
Giải thích: Wait for.
Cấp độ: B1\n\nSai: Listen me!
Đúng: Listen to me!
Giải thích: Listen to.
Cấp độ: B1\n\nSai: This is different of my old job.
Đúng: This is different from my old job.
Giải thích: Different from.
Cấp độ: B1\n\nSai: Who are you waiting?
Đúng: Who are you waiting for?
Giải thích: Wait for.
Cấp độ: B2\n\nSai: This is the house I grew.
Đúng: This is the house I grew up in.
Giải thích: Grow up in.
Cấp độ: B2\n\nSai: I need a pen to write.
Đúng: I need a pen to write with.
Giải thích: Write with a pen.
Cấp độ: B2\n\nSai: The baby was looked by her aunt.
Đúng: The baby was looked after by her aunt.
Giải thích: Look after.
Cấp độ: B2\n\nSai: The city in which I live in is big.
Đúng: The city in which I live is big. / The city I live in is big.
Giải thích: Only one preposition.
Cấp độ: B2\n\nSai: To who did you give it?
Đúng: Who did you give it to? / To whom did you give it?
Giải thích: Who … to? or To whom?
Cấp độ: B2\n\nSai: Despite of the cost, we bought it.
Đúng: Despite the cost / In spite of the cost, we bought it.
Giải thích: No of after despite.
Cấp độ: C1\n\nSai: Due to it was raining, we stayed in.
Đúng: Due to the rain / Because it was raining, we stayed in.
Giải thích: Due to + noun.
Cấp độ: C1\n\nSai: In terms that price, it’s cheap.
Đúng: In terms of price, it’s cheap.
Giải thích: In terms of.
Cấp độ: C1\n\nSai: On behalf to the company, welcome.
Đúng: On behalf of the company, welcome.
Giải thích: On behalf of.
Cấp độ: C1\n\nSai: In addition to speak French, she speaks Italian.
Đúng: In addition to speaking French, she speaks Italian.
Giải thích: -ing after a preposition.
Cấp độ: C1\n\nSai: With regards of your email…
Đúng: With regard to your email… / Regarding your email…
Giải thích: Fixed form.
Cấp độ: C1\n\nSai: With regards to your letter, …
Đúng: With regard to your letter, …
Giải thích: No -s (or: As regards…).
Cấp độ: C2\n\nSai: In the light of the meeting was cancelled.
Đúng: In the light of the delay, the meeting was cancelled.
Giải thích: Needs a noun phrase.
Cấp độ: C2\n\nSai: On behalf of me, thank you.
Đúng: On my behalf / Personally, thank you.
Giải thích: on behalf of = for someone else.
Cấp độ: C2\n\nSai: Dear Sir, it’s up to you if you refund me.
Đúng: Dear Sir, I leave the decision to you regarding a refund.
Giải thích: Register mismatch.
Cấp độ: C2\n\nSai: In accordance to the rules, …
Đúng: In accordance with the rules, …
Giải thích: Fixed: with.
Cấp độ: C2\n\nSai: Please reply at your earliest convenient.
Đúng: Please reply at your earliest convenience.
Giải thích: Noun.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 47
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-09', id, 'toeic', 'grammar', 'Grammar — Động từ khuyết thiếu và giả định', 'Sai: She cans play the piano.
Đúng: She can play the piano.
Giải thích: Can never takes -s.
Cấp độ: A1\n\nSai: I can to speak English.
Đúng: I can speak English.
Giải thích: No to after can.
Cấp độ: A1\n\nSai: Do you can help me?
Đúng: Can you help me?
Giải thích: No do with can.
Cấp độ: A1\n\nSai: He can drives.
Đúng: He can drive.
Giải thích: After can: the base form.
Cấp độ: A1\n\nSai: I don’t can swim.
Đúng: I can’t swim.
Giải thích: The negative is can’t.
Cấp độ: A1\n\nSai: “Can you cook?” “Yes, I can cook it.”
Đúng: “Can you cook?” “Yes, I can.”
Giải thích: Short answer: Yes, I can.
Cấp độ: A1\n\nSai: He have to get up early.
Đúng: He has to get up early.
Giải thích: Third person: has to.
Cấp độ: A2\n\nSai: You mustn’t come if you don’t want.
Đúng: You don’t have to come if you don’t want.
Giải thích: It’s optional: don’t have to.
Cấp độ: A2\n\nSai: I must to finish this.
Đúng: I must finish this.
Giải thích: No to after must.
Cấp độ: A2\n\nSai: Yesterday I must work late.
Đúng: Yesterday I had to work late.
Giải thích: Past: had to.
Cấp độ: A2\n\nSai: Have I to wear a tie?
Đúng: Do I have to wear a tie?
Giải thích: Questions with do.
Cấp độ: A2\n\nSai: She doesn’t has to pay.
Đúng: She doesn’t have to pay.
Giải thích: After doesn’t: have.
Cấp độ: A2\n\nSai: You should to see a doctor.
Đúng: You should see a doctor.
Giải thích: No to after should.
Cấp độ: A2\n\nSai: She shoulds study more.
Đúng: She should study more.
Giải thích: Should never changes.
Cấp độ: A2\n\nSai: Do I should call her?
Đúng: Should I call her?
Giải thích: Questions: Should I…?
Cấp độ: A2\n\nSai: I think you shouldn’t go.
Đúng: I don’t think you should go.
Giải thích: Natural English puts the negative on think.
Cấp độ: A2\n\nSai: Why you don’t ask the teacher?
Đúng: Why don’t you ask the teacher?
Giải thích: Why don’t you + base form?
Cấp độ: A2\n\nSai: You don’t should worry.
Đúng: You shouldn’t worry.
Giải thích: Negative: shouldn’t.
Cấp độ: A2\n\nSai: I could to read at four.
Đúng: I could read at four.
Giải thích: No to after could.
Cấp độ: A2\n\nSai: He didn’t could come.
Đúng: He couldn’t come.
Giải thích: Negative: couldn’t.
Cấp độ: A2\n\nSai: Did you could swim?
Đúng: Could you swim?
Giải thích: Questions: Could you…?
Cấp độ: A2\n\nSai: The bus was late, but we could catch the train.
Đúng: The bus was late, but we were able to catch the train.
Giải thích: One success: were able to.
Cấp độ: A2\n\nSai: She coulds play the piano.
Đúng: She could play the piano.
Giải thích: Could never changes.
Cấp độ: A2\n\nSai: I was able swim.
Đúng: I was able to swim.
Giải thích: Was able + to.
Cấp độ: A2\n\nSai: It might to snow tomorrow.
Đúng: It might snow tomorrow.
Giải thích: No to after might.
Cấp độ: A2\n\nSai: She mights be late.
Đúng: She might be late.
Giải thích: Might never changes.
Cấp độ: A2\n\nSai: I don’t might go.
Đúng: I might not go.
Giải thích: Negative: might not.
Cấp độ: A2\n\nSai: May be I’ll visit you.
Đúng: Maybe I’ll visit you.
Giải thích: Maybe = perhaps (one word).
Cấp độ: A2\n\nSai: Might it rain tomorrow?
Đúng: Do you think it’ll rain tomorrow?
Giải thích: Natural questions: Do you think…?
Cấp độ: A2\n\nSai: Maybe I might go.
Đúng: Maybe I’ll go. / I might go.
Giải thích: Don’t use maybe and might together.
Cấp độ: A2\n\nSai: She mustn’t be at home. Her car isn’t there.
Đúng: She can’t be at home. Her car isn’t there.
Giải thích: Negative deduction: can’t.
Cấp độ: B1\n\nSai: He must to be very rich.
Đúng: He must be very rich.
Giải thích: No to.
Cấp độ: B1\n\nSai: They might are on holiday.
Đúng: They might be on holiday.
Giải thích: Modal + base form.
Cấp độ: B1\n\nSai: She’s not answering. She must drive.
Đúng: She’s not answering. She must be driving.
Giải thích: Action now: be + -ing.
Cấp độ: B1\n\nSai: It can be true! (I’m sure it isn’t)
Đúng: It can’t be true!
Giải thích: Sure it isn’t: can’t.
Cấp độ: B1\n\nSai: Maybe he might be ill.
Đúng: He might be ill. / Maybe he’s ill.
Giải thích: Don’t use maybe and might together.
Cấp độ: B1\n\nSai: We don’t allow to use phones here.
Đúng: We aren’t allowed to use phones here.
Giải thích: Passive: be allowed to.
Cấp độ: B1\n\nSai: You are supposed wear a uniform.
Đúng: You are supposed to wear a uniform.
Giải thích: Supposed to.
Cấp độ: B1\n\nSai: You don’t need bring anything.
Đúng: You don’t need to bring anything.
Giải thích: Need to + base form.
Cấp độ: B1\n\nSai: I’m not allowed going out.
Đúng: I’m not allowed to go out.
Giải thích: Allowed to + base form.
Cấp độ: B1\n\nSai: You mustn’t pay. It’s free.
Đúng: You don’t need to pay. It’s free.
Giải thích: Not necessary ≠ prohibited.
Cấp độ: B1\n\nSai: We were suppose to meet at six.
Đúng: We were supposed to meet at six.
Giải thích: Supposed (with -d).
Cấp độ: B1\n\nSai: Would you mind to help me?
Đúng: Would you mind helping me?
Giải thích: Mind + -ing.
Cấp độ: B1\n\nSai: “Would you mind waiting?” “Yes, sure.” (I’ll wait)
Đúng: “Would you mind waiting?” “Not at all.”
Giải thích: Answer no to say yes.
Cấp độ: B1\n\nSai: Do you mind if I will open the window?
Đúng: Do you mind if I open the window?
Giải thích: If I + present.
Cấp độ: B1\n\nSai: Will I make you a coffee?
Đúng: Shall I make you a coffee?
Giải thích: Offers: Shall I…?
Cấp độ: B1\n\nSai: Would you like that I call a taxi?
Đúng: Would you like me to call a taxi?
Giải thích: Would you like me to…
Cấp độ: B1\n\nSai: Could you to send me the file?
Đúng: Could you send me the file?
Giải thích: No to after could.
Cấp độ: B1\n\nSai: He must went home early.
Đúng: He must have gone home early.
Giải thích: Modal + have + participle.
Cấp độ: B2\n\nSai: She mustn’t have heard me. (I’m sure she didn’t)
Đúng: She can’t have heard me.
Giải thích: Negative deduction: can’t have.
Cấp độ: B2\n\nSai: They might have came yesterday.
Đúng: They might have come yesterday.
Giải thích: Participle: come.
Cấp độ: B2\n\nSai: It must be raining last night.
Đúng: It must have been raining last night.
Giải thích: Past: have been.
Cấp độ: B2\n\nSai: You can’t have see him. He’s in Spain.
Đúng: You can’t have seen him. He’s in Spain.
Giải thích: Participle: seen.
Cấp độ: B2\n\nSai: He could has forgotten.
Đúng: He could have forgotten.
Giải thích: Always have (not has).
Cấp độ: B2\n\nSai: You should told me earlier.
Đúng: You should have told me earlier.
Giải thích: Should have + participle.
Cấp độ: B2\n\nSai: I shouldn’t have went to bed so late.
Đúng: I shouldn’t have gone to bed so late.
Giải thích: Participle: gone.
Cấp độ: B2\n\nSai: You could have call me!
Đúng: You could have called me!
Giải thích: Participle: called.
Cấp độ: B2\n\nSai: I needn’t to have bought it.
Đúng: I needn’t have bought it.
Giải thích: Needn’t have (no to).
Cấp độ: B2\n\nSai: We didn’t need to booked a table.
Đúng: We didn’t need to book a table.
Giải thích: Didn’t need to + base form.
Cấp độ: B2\n\nSai: She should has listened to me.
Đúng: She should have listened to me.
Giải thích: Always have.
Cấp độ: B2\n\nSai: After hours of trying, I could open the door.
Đúng: After hours of trying, I managed to open the door.
Giải thích: One success: managed to.
Cấp độ: B2\n\nSai: She succeeded to win the race.
Đúng: She succeeded in winning the race.
Giải thích: Succeed in + -ing.
Cấp độ: B2\n\nSai: I will can help you tomorrow.
Đúng: I will be able to help you tomorrow.
Giải thích: Future: be able to.
Cấp độ: B2\n\nSai: He managed opening the window.
Đúng: He managed to open the window.
Giải thích: Manage to + base form.
Cấp độ: B2\n\nSai: I have never could swim.
Đúng: I have never been able to swim.
Giải thích: Perfect: been able to.
Cấp độ: B2\n\nSai: We didn’t managed to finish.
Đúng: We didn’t manage to finish.
Giải thích: Didn’t + base form.
Cấp độ: B2\n\nSai: People are tend to work longer hours.
Đúng: People tend to work longer hours.
Giải thích: Tend is a verb.
Cấp độ: B2\n\nSai: He seems being happy.
Đúng: He seems to be happy.
Giải thích: Seem + to + base.
Cấp độ: B2\n\nSai: It is likely rain tomorrow.
Đúng: It is likely to rain tomorrow.
Giải thích: Likely + to.
Cấp độ: B2\n\nSai: She seems to forget yesterday.
Đúng: She seems to have forgotten yesterday.
Giải thích: Past: to have + pp.
Cấp độ: B2\n\nSai: Apparently that it’s closed.
Đúng: Apparently, it’s closed.
Giải thích: Apparently + comma, no that.
Cấp độ: B2\n\nSai: There is a good chance it rains tomorrow for sure.
Đúng: There is a good chance it will rain tomorrow.
Giải thích: Hedging: don’t add for sure.
Cấp độ: B2\n\nSai: I suggest him to see a lawyer.
Đúng: I suggest that he see a lawyer. / I suggest seeing a lawyer.
Giải thích: Suggest + that + base, not + person + to.
Cấp độ: C1\n\nSai: It is vital that he arrives early. (formal)
Đúng: It is vital that he arrive early.
Giải thích: Subjunctive: base form.
Cấp độ: C1\n\nSai: They insisted that she doesn’t pay.
Đúng: They insisted that she not pay.
Giải thích: Not + base.
Cấp độ: C1\n\nSai: I wish I can speak Chinese.
Đúng: I wish I could speak Chinese.
Giải thích: Wish + past (could).
Cấp độ: C1\n\nSai: If only I didn’t say that yesterday.
Đúng: If only I hadn’t said that yesterday.
Giải thích: Past regret: past perfect.
Cấp độ: C1\n\nSai: He acts as if he is the owner. (he isn’t)
Đúng: He acts as if he were the owner.
Giải thích: Unreal: were.
Cấp độ: C1\n\nSai: When I was young, I would have long hair.
Đúng: When I was young, I used to have long hair.
Giải thích: State: used to.
Cấp độ: C1\n\nSai: Will I help you with your bags?
Đúng: Shall I help you with your bags?
Giải thích: Offer: shall.
Cấp độ: C1\n\nSai: The window doesn’t want to open.
Đúng: The window won’t open.
Giải thích: Refusal of objects: won’t.
Cấp độ: C1\n\nSai: My grandmother would to bake bread on Sundays.
Đúng: My grandmother would bake bread on Sundays.
Giải thích: Would + base.
Cấp độ: C1\n\nSai: He didn’t want to listen to me. (refused again and again)
Đúng: He wouldn’t listen to me.
Giải thích: Natural refusal: wouldn’t.
Cấp độ: C1\n\nSai: Shall you come to the party?
Đúng: Will you come to the party? / Are you coming to the party?
Giải thích: Shall is for I / we.
Cấp độ: C1\n\nSai: He mustn’t have heard the alarm. (deduction)
Đúng: He can’t have heard the alarm.
Giải thích: Negative deduction: can’t.
Cấp độ: C1\n\nSai: She may well to arrive late.
Đúng: She may well arrive late.
Giải thích: May well + base.
Cấp độ: C1\n\nSai: It will probably not rain.
Đúng: It probably won’t rain.
Giải thích: Probably before won’t.
Cấp độ: C1\n\nSai: He must have be tired.
Đúng: He must have been tired.
Giải thích: Have + past participle.
Cấp độ: C1\n\nSai: They’re bound to winning.
Đúng: They’re bound to win.
Giải thích: Bound to + base.
Cấp độ: C1\n\nSai: I doubt that she will not come.
Đúng: I doubt that she will come.
Giải thích: Doubt is already negative.
Cấp độ: C1\n\nSai: You needn’t to bring anything.
Đúng: You needn’t bring anything. / You don’t need to bring anything.
Giải thích: Needn’t + base (no to).
Cấp độ: C2\n\nSai: I needn’t have gone, so I stayed home.
Đúng: I didn’t need to go, so I stayed home.
Giải thích: Not done: didn’t need to.
Cấp độ: C2\n\nSai: You might tell me yesterday!
Đúng: You might have told me yesterday!
Giải thích: Past criticism.
Cấp độ: C2\n\nSai: We are supposed wear a tie.
Đúng: We are supposed to wear a tie.
Giải thích: Supposed to.
Cấp độ: C2\n\nSai: It mustn’t be true! (I’m sure it isn’t)
Đúng: It can’t be true!
Giải thích: Negative deduction: can’t.
Cấp độ: C2\n\nSai: The printer doesn’t want to work.
Đúng: The printer won’t work.
Giải thích: Objects refuse with won’t.
Cấp độ: C2\n\nSai: Be it as it may, we must continue.
Đúng: Be that as it may, we must continue.
Giải thích: Fixed form.
Cấp độ: C2\n\nSai: Come what will, I’ll be there.
Đúng: Come what may, I’ll be there.
Giải thích: Fixed form.
Cấp độ: C2\n\nSai: Far it be from me to judge.
Đúng: Far be it from me to judge.
Giải thích: Word order.
Cấp độ: C2\n\nSai: If needs be, we’ll stay. (very formal writing)
Đúng: If need be, we’ll stay.
Giải thích: Standard formal form.
Cấp độ: C2\n\nSai: Every customer, is it big or small, is important.
Đúng: Every customer, be it big or small, is important.
Giải thích: Be it … or …
Cấp độ: C2\n\nSai: Suffice it to say, the meeting was long, boring and the room was hot and nobody spoke and… (with every detail)
Đúng: Suffice it to say, the meeting was long.
Giải thích: The formula means you skip the details.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 48
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-10', id, 'toeic', 'grammar', 'Grammar — Mẫu động từ và cụm động từ', 'Sai: I like cook.
Đúng: I like cooking.
Giải thích: After like: -ing.
Cấp độ: A1\n\nSai: I enjoy to read.
Đúng: I enjoy reading.
Giải thích: Enjoy takes -ing, never to.
Cấp độ: A1\n\nSai: She love dancing.
Đúng: She loves dancing.
Giải thích: She: loves.
Cấp độ: A1\n\nSai: I hate geting up early.
Đúng: I hate getting up early.
Giải thích: get → getting.
Cấp độ: A1\n\nSai: Do you like play tennis?
Đúng: Do you like playing tennis?
Giải thích: After like: -ing.
Cấp độ: A1\n\nSai: I don’t mind to wash the dishes.
Đúng: I don’t mind washing the dishes.
Giải thích: Don’t mind + -ing.
Cấp độ: A1\n\nSai: I would like book a room.
Đúng: I would like to book a room.
Giải thích: Before a verb: to.
Cấp độ: A1\n\nSai: Do you would like a drink?
Đúng: Would you like a drink?
Giải thích: Would goes first.
Cấp độ: A1\n\nSai: She would likes some tea.
Đúng: She would like some tea.
Giải thích: No -s after would.
Cấp độ: A1\n\nSai: “Would you like coffee?” “Yes, I would like.”
Đúng: “Would you like coffee?” “Yes, please.”
Giải thích: Natural short answer.
Cấp độ: A1\n\nSai: I like a coffee, please. (ordering)
Đúng: I’d like a coffee, please.
Giải thích: Ordering now: would like.
Cấp độ: A1\n\nSai: He want to go home.
Đúng: He wants to go home.
Giải thích: He wants.
Cấp độ: A1\n\nSai: I enjoy to read in bed.
Đúng: I enjoy reading in bed.
Giải thích: Enjoy + -ing.
Cấp độ: A2\n\nSai: She wants travel to Japan.
Đúng: She wants to travel to Japan.
Giải thích: Want + to.
Cấp độ: A2\n\nSai: I’d like going to the concert.
Đúng: I’d like to go to the concert.
Giải thích: Would like + to.
Cấp độ: A2\n\nSai: He’s good at play tennis.
Đúng: He’s good at playing tennis.
Giải thích: Preposition + -ing.
Cấp độ: A2\n\nSai: Do you mind to wait?
Đúng: Do you mind waiting?
Giải thích: Mind + -ing.
Cấp độ: A2\n\nSai: We hope seeing you soon.
Đúng: We hope to see you soon.
Giải thích: Hope + to.
Cấp độ: A2\n\nSai: I came to London for study English.
Đúng: I came to London to study English.
Giải thích: Purpose with a verb: to.
Cấp độ: A2\n\nSai: She saved money for to buy a car.
Đúng: She saved money to buy a car.
Giải thích: Never for to.
Cấp độ: A2\n\nSai: We went out to a drink.
Đúng: We went out for a drink.
Giải thích: Purpose with a noun: for.
Cấp độ: A2\n\nSai: A key is for open doors.
Đúng: A key is for opening doors.
Giải thích: Is for + -ing.
Cấp độ: A2\n\nSai: He went to the doctor for get a check-up.
Đúng: He went to the doctor to get a check-up. / He went to the doctor for a check-up.
Giải thích: To + verb, or for + noun.
Cấp độ: A2\n\nSai: “Why are you here?” “For meet my friend.”
Đúng: “Why are you here?” “To meet my friend.”
Giải thích: To + base form.
Cấp độ: A2\n\nSai: I use to play tennis when I was young.
Đúng: I used to play tennis when I was young.
Giải thích: Past: used to.
Cấp độ: A2\n\nSai: Did you used to live here?
Đúng: Did you use to live here?
Giải thích: After did: use to.
Cấp độ: A2\n\nSai: She used to playing the piano.
Đúng: She used to play the piano.
Giải thích: Used to + base form.
Cấp độ: A2\n\nSai: I use to go to the gym on Mondays. (now)
Đúng: I usually go to the gym on Mondays.
Giải thích: Present habit: usually.
Cấp độ: A2\n\nSai: We used to go to Rome in 2018.
Đúng: We went to Rome in 2018.
Giải thích: One time: past simple.
Cấp độ: A2\n\nSai: He didn’t used to like coffee.
Đúng: He didn’t use to like coffee.
Giải thích: After didn’t: use to.
Cấp độ: A2\n\nSai: I’m used to get up early.
Đúng: I’m used to getting up early.
Giải thích: Be used to + -ing.
Cấp độ: B1\n\nSai: I would live in a small village.
Đúng: I used to live in a small village.
Giải thích: Live is a state: used to.
Cấp độ: B1\n\nSai: I used to working nights.
Đúng: I used to work nights. / I’m used to working nights.
Giải thích: Different meanings, different forms.
Cấp độ: B1\n\nSai: I can’t get used to eat so late.
Đúng: I can’t get used to eating so late.
Giải thích: Get used to + -ing.
Cấp độ: B1\n\nSai: Did you used to play an instrument?
Đúng: Did you use to play an instrument?
Giải thích: After did: use to.
Cấp độ: B1\n\nSai: She is used to the cold since she was a child.
Đúng: She has been used to the cold since she was a child.
Giải thích: With since: present perfect.
Cấp độ: B1\n\nSai: Remember buying bread on your way home!
Đúng: Remember to buy bread on your way home!
Giải thích: A duty: to.
Cấp độ: B1\n\nSai: I stopped to eat meat two years ago. (I’m vegetarian)
Đúng: I stopped eating meat two years ago.
Giải thích: Quit: -ing.
Cấp độ: B1\n\nSai: I forgot sending the email, so I sent it now.
Đúng: I forgot to send the email, so I sent it now.
Giải thích: Duty not done: to.
Cấp độ: B1\n\nSai: Try to press the red button and see what happens.
Đúng: Try pressing the red button and see what happens.
Giải thích: Experiment: -ing.
Cấp độ: B1\n\nSai: I remember to meet him at a party in 2015.
Đúng: I remember meeting him at a party in 2015.
Giải thích: A past memory: -ing.
Cấp độ: B1\n\nSai: We stopped for buy petrol.
Đúng: We stopped to buy petrol.
Giải thích: Purpose: to.
Cấp độ: B1\n\nSai: I want that you help me.
Đúng: I want you to help me.
Giải thích: Want + object + to.
Cấp độ: B1\n\nSai: She told me wait outside.
Đúng: She told me to wait outside.
Giải thích: Tell + object + to.
Cấp độ: B1\n\nSai: He asked us to not be late.
Đúng: He asked us not to be late.
Giải thích: Negative: not to.
Cấp độ: B1\n\nSai: My boss wants I finish today.
Đúng: My boss wants me to finish today.
Giải thích: Object pronoun: me.
Cấp độ: B1\n\nSai: Remind me calling my mum.
Đúng: Remind me to call my mum.
Giải thích: Remind + object + to.
Cấp độ: B1\n\nSai: They invited us for come to dinner.
Đúng: They invited us to come to dinner.
Giải thích: Invite + object + to.
Cấp độ: B1\n\nSai: My boss made me to work late.
Đúng: My boss made me work late.
Giải thích: No to after make.
Cấp độ: B1\n\nSai: Let me to help you.
Đúng: Let me help you.
Giải thích: No to after let.
Cấp độ: B1\n\nSai: I was let to stay up late.
Đúng: I was allowed to stay up late.
Giải thích: Passive: be allowed to.
Cấp độ: B1\n\nSai: This song makes me feeling happy.
Đúng: This song makes me feel happy.
Giải thích: Make + object + base form.
Cấp độ: B1\n\nSai: My parents didn’t let me going out.
Đúng: My parents didn’t let me go out.
Giải thích: Let + base form.
Cấp độ: B1\n\nSai: She made me to laugh.
Đúng: She made me laugh.
Giải thích: No to.
Cấp độ: B1\n\nSai: Please turn off it.
Đúng: Please turn it off.
Giải thích: Pronoun in the middle.
Cấp độ: B1\n\nSai: Can you look my cat after?
Đúng: Can you look after my cat?
Giải thích: Inseparable.
Cấp độ: B1\n\nSai: I look forward to meet you.
Đúng: I look forward to meeting you.
Giải thích: To is a preposition: -ing.
Cấp độ: B1\n\nSai: Take off them before you come in.
Đúng: Take them off before you come in.
Giải thích: Pronoun in the middle.
Cấp độ: B1\n\nSai: We run out milk.
Đúng: We’ve run out of milk.
Giải thích: Run out of.
Cấp độ: B1\n\nSai: I woke it up at seven. (I woke)
Đúng: I woke up at seven.
Giải thích: No object.
Cấp độ: B1\n\nSai: I’m interested to learn Italian.
Đúng: I’m interested in learning Italian.
Giải thích: General interest: interested in + -ing.
Cấp độ: B2\n\nSai: She’s used to get up at 5.
Đúng: She’s used to getting up at 5.
Giải thích: Be used to + -ing.
Cấp độ: B2\n\nSai: He’s good in solving problems.
Đúng: He’s good at solving problems.
Giải thích: Good at.
Cấp độ: B2\n\nSai: It’s no point to argue.
Đúng: There’s no point arguing. / It’s no use arguing.
Giải thích: There’s no point + -ing.
Cấp độ: B2\n\nSai: I’m tired to wait.
Đúng: I’m tired of waiting.
Giải thích: Tired of + -ing.
Cấp độ: B2\n\nSai: The idea to move abroad scares me.
Đúng: The idea of moving abroad scares me.
Giải thích: The idea of + -ing.
Cấp độ: B2\n\nSai: I look forward to meet you.
Đúng: I look forward to meeting you.
Giải thích: To + -ing.
Cấp độ: B2\n\nSai: We ran out milk.
Đúng: We ran out of milk.
Giải thích: Run out of.
Cấp độ: B2\n\nSai: I can’t put up her with.
Đúng: I can’t put up with her.
Giải thích: Inseparable.
Cấp độ: B2\n\nSai: He came with up a good idea.
Đúng: He came up with a good idea.
Giải thích: Order: come up with.
Cấp độ: B2\n\nSai: I get on well to my boss.
Đúng: I get on well with my boss.
Giải thích: Get on with.
Cấp độ: B2\n\nSai: She looks up at her mother. (admires)
Đúng: She looks up to her mother.
Giải thích: Look up to = admire.
Cấp độ: B2\n\nSai: I’d rather to walk.
Đúng: I’d rather walk.
Giải thích: No to after would rather.
Cấp độ: B2\n\nSai: You’d better to call her.
Đúng: You’d better call her.
Giải thích: No to after had better.
Cấp độ: B2\n\nSai: It’s time we go to bed.
Đúng: It’s time we went to bed. / It’s time to go to bed.
Giải thích: It’s time + subject + past.
Cấp độ: B2\n\nSai: I’d rather you don’t tell anyone.
Đúng: I’d rather you didn’t tell anyone.
Giải thích: Another person: past.
Cấp độ: B2\n\nSai: You hadn’t better be late.
Đúng: You’d better not be late.
Giải thích: Negative: had better not.
Cấp độ: B2\n\nSai: I’d rather tea that coffee.
Đúng: I’d rather have tea than coffee.
Giải thích: Rather … than.
Cấp độ: B2\n\nSai: He claims to meet the President last year.
Đúng: He claims to have met the President last year.
Giải thích: Past: to have + pp.
Cấp độ: C1\n\nSai: She denied to have stolen the money.
Đúng: She denied having stolen the money.
Giải thích: Deny + -ing.
Cấp độ: C1\n\nSai: I stopped to smoke ten years ago. (I quit)
Đúng: I stopped smoking ten years ago.
Giải thích: Quit = stop + -ing.
Cấp độ: C1\n\nSai: Remember locking the door when you leave.
Đúng: Remember to lock the door when you leave.
Giải thích: Duty: to.
Cấp độ: C1\n\nSai: I heard her to sing.
Đúng: I heard her sing / singing.
Giải thích: No to after hear + object.
Cấp độ: C1\n\nSai: I can’t imagine he cooking.
Đúng: I can’t imagine him cooking.
Giải thích: Object pronoun.
Cấp độ: C1\n\nSai: Dear Sir, we have put off your order. (formal letter)
Đúng: Dear Sir, your order has been postponed.
Giải thích: Formal register.
Cấp độ: C1\n\nSai: The police will investigate into the case.
Đúng: The police will investigate the case.
Giải thích: No into.
Cấp độ: C1\n\nSai: Hey! The party has been postponed, I’m afraid. Shall we defer drinks too? (to a friend)
Đúng: Hey! We’ve put off the party. Shall we put off drinks too?
Giải thích: Too formal for a friend.
Cấp độ: C1\n\nSai: Prices went up of 5%.
Đúng: Prices went up by 5% / increased by 5%.
Giải thích: By + amount.
Cấp độ: C1\n\nSai: The company was set up on 1990.
Đúng: The company was established in 1990.
Giải thích: In + year; formal verb.
Cấp độ: C1\n\nSai: They declined down the offer.
Đúng: They declined the offer / turned down the offer.
Giải thích: No particle with decline.
Cấp độ: C1\n\nSai: I couldn’t help to smile.
Đúng: I couldn’t help smiling. / I couldn’t help but smile.
Giải thích: Help + -ing / but + base.
Cấp độ: C2\n\nSai: I object to pay so much.
Đúng: I object to paying so much.
Giải thích: To (preposition) + -ing.
Cấp độ: C2\n\nSai: She spent the weekend to study.
Đúng: She spent the weekend studying.
Giải thích: Spend time + -ing.
Cấp độ: C2\n\nSai: It’s no good to cry.
Đúng: It’s no good crying.
Giải thích: No good + -ing.
Cấp độ: C2\n\nSai: I’d sooner going by train.
Đúng: I’d sooner go by train.
Giải thích: Would sooner + base.
Cấp độ: C2\n\nSai: We went to swim in the lake. (activity)
Đúng: We went swimming in the lake.
Giải thích: Go + -ing for activities.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 49
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-11', id, 'toeic', 'grammar', 'Grammar — imperativo', 'Sai: You wash your hands.
Đúng: Wash your hands.
Giải thích: No subject in an instruction.
Cấp độ: A1\n\nSai: No open the door.
Đúng: Don’t open the door.
Giải thích: Negative: don’t + verb.
Cấp độ: A1\n\nSai: Let’s to go to the market.
Đúng: Let’s go to the market.
Giải thích: After let’s: base form.
Cấp độ: A1\n\nSai: Not be late!
Đúng: Don’t be late!
Giải thích: Negative of be: don’t be.
Cấp độ: A1\n\nSai: Turn at left.
Đúng: Turn left.
Giải thích: No at: turn left / turn right.
Cấp độ: A1\n\nSai: It’s in your right.
Đúng: It’s on your right.
Giải thích: On your right / left.
Cấp độ: A1\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 50
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-12', id, 'toeic', 'grammar', 'Grammar — Comparison and quantity', 'Sai: Can I have a water?
Đúng: Can I have some water? / Can I have a glass of water?
Giải thích: Water is uncountable.
Cấp độ: A1\n\nSai: We need some apple.
Đúng: We need some apples.
Giải thích: With some, countable nouns are plural.
Cấp độ: A1\n\nSai: There isn’t some cheese.
Đúng: There isn’t any cheese.
Giải thích: Negative: any.
Cấp độ: A1\n\nSai: I want two breads.
Đúng: I want two loaves of bread.
Giải thích: Bread is uncountable.
Cấp độ: A1\n\nSai: Are there any milk?
Đúng: Is there any milk?
Giải thích: Uncountable: is there.
Cấp độ: A1\n\nSai: The informations are on the website.
Đúng: The information is on the website.
Giải thích: Information: no plural, singular verb.
Cấp độ: A1\n\nSai: How much apples do you want?
Đúng: How many apples do you want?
Giải thích: Apples: countable.
Cấp độ: A1\n\nSai: How many money do you have?
Đúng: How much money do you have?
Giải thích: Money: uncountable.
Cấp độ: A1\n\nSai: There are a lot people here.
Đúng: There are a lot of people here.
Giải thích: A lot of + noun.
Cấp độ: A1\n\nSai: How much is the strawberries?
Đúng: How much are the strawberries?
Giải thích: Plural: are.
Cấp độ: A1\n\nSai: I don’t have many time.
Đúng: I don’t have much time.
Giải thích: Time: uncountable.
Cấp độ: A1\n\nSai: I like it a lot of.
Đúng: I like it a lot.
Giải thích: At the end: a lot.
Cấp độ: A1\n\nSai: My room is as big than yours.
Đúng: My room is as big as yours.
Giải thích: As … as.
Cấp độ: A2\n\nSai: This flat is less big.
Đúng: This flat isn’t as big. / This flat is smaller.
Giải thích: Not “less” with short adjectives.
Cấp độ: A2\n\nSai: It’s the less expensive option.
Đúng: It’s the least expensive option.
Giải thích: The least.
Cấp độ: A2\n\nSai: My bag is the same than yours.
Đúng: My bag is the same as yours.
Giải thích: The same as.
Cấp độ: A2\n\nSai: I don’t have as many money as you.
Đúng: I don’t have as much money as you.
Giải thích: Money is uncountable.
Cấp độ: A2\n\nSai: There is a few milk.
Đúng: There is a little milk.
Giải thích: Milk is uncountable.
Cấp độ: A2\n\nSai: I have a little friends here.
Đúng: I have a few friends here.
Giải thích: Friends are countable.
Cấp độ: A2\n\nSai: The room isn’t enough big.
Đúng: The room isn’t big enough.
Giải thích: Adjective + enough.
Cấp độ: A2\n\nSai: There are too much cars.
Đúng: There are too many cars.
Giải thích: Cars are countable.
Cấp độ: A2\n\nSai: It’s too much expensive.
Đúng: It’s too expensive.
Giải thích: Too + adjective (no much).
Cấp độ: A2\n\nSai: We have much time.
Đúng: We have a lot of time.
Giải thích: In affirmatives, a lot of is more natural.
Cấp độ: A2\n\nSai: Neither of them don’t speak French.
Đúng: Neither of them speaks French.
Giải thích: Neither is already negative.
Cấp độ: B1\n\nSai: Every students must bring a pen.
Đúng: Every student must bring a pen.
Giải thích: Every + singular.
Cấp độ: B1\n\nSai: Both of flat are nice.
Đúng: Both (of the) flats are nice.
Giải thích: Both + plural noun.
Cấp độ: B1\n\nSai: None of us didn’t know.
Đúng: None of us knew.
Giải thích: None is negative.
Cấp độ: B1\n\nSai: Neither Sam or Mia came.
Đúng: Neither Sam nor Mia came.
Giải thích: Neither… nor.
Cấp độ: B1\n\nSai: All the student passed.
Đúng: All the students passed. / Every student passed.
Giải thích: All + plural; every + singular.
Cấp độ: B1\n\nSai: This film is very better than the book.
Đúng: This film is much better than the book.
Giải thích: Much + comparative.
Cấp độ: B1\n\nSai: The more you read, more you learn.
Đúng: The more you read, the more you learn.
Giải thích: The… the…
Cấp độ: B1\n\nSai: It’s not as cheap than I expected.
Đúng: It’s not as cheap as I expected.
Giải thích: As… as.
Cấp độ: B1\n\nSai: It’s two times as expensive like the other.
Đúng: It’s twice as expensive as the other.
Giải thích: Twice as… as.
Cấp độ: B1\n\nSai: My English is getting more good.
Đúng: My English is getting better and better.
Giải thích: Good → better.
Cấp độ: B1\n\nSai: This one is a bit more cheaper.
Đúng: This one is a bit cheaper.
Giải thích: Not more + -er.
Cấp độ: B1\n\nSai: A great deal of people came.
Đúng: A large number of people came.
Giải thích: People = countable.
Cấp độ: B2\n\nSai: Each of the rooms have a balcony.
Đúng: Each of the rooms has a balcony.
Giải thích: Each of + singular verb.
Cấp độ: B2\n\nSai: There’s hardly no milk.
Đúng: There’s hardly any milk.
Giải thích: Hardly + any.
Cấp độ: B2\n\nSai: Neither of my parents don’t drive.
Đúng: Neither of my parents drives.
Giải thích: No double negative.
Cấp độ: B2\n\nSai: Every students got a prize.
Đúng: Every student got a prize.
Giải thích: Every + singular noun.
Cấp độ: B2\n\nSai: There is plenty milk.
Đúng: There is plenty of milk.
Giải thích: Plenty of.
Cấp độ: B2\n\nSai: This phone is very cheaper.
Đúng: This phone is much cheaper.
Giải thích: Much / far + comparative.
Cấp độ: B2\n\nSai: It’s the by far best hotel.
Đúng: It’s by far the best hotel.
Giải thích: By far before the.
Cấp độ: B2\n\nSai: He’s one of the best player.
Đúng: He’s one of the best players.
Giải thích: One of the + plural.
Cấp độ: B2\n\nSai: The more you eat, more you want.
Đúng: The more you eat, the more you want.
Giải thích: Both halves need the.
Cấp độ: B2\n\nSai: Rent is twice expensive than here.
Đúng: Rent is twice as expensive as here.
Giải thích: Twice as … as.
Cấp độ: B2\n\nSai: She’s not as tall than her brother.
Đúng: She’s not as tall as her brother.
Giải thích: As … as.
Cấp độ: B2\n\nSai: It was all more difficult because of the rain.
Đúng: It was all the more difficult because of the rain.
Giải thích: All the more.
Cấp độ: C1\n\nSai: The food was very delicious.
Đúng: The food was absolutely delicious. / really delicious.
Giải thích: Delicious is extreme.
Cấp độ: C1\n\nSai: It’s not so much a problem than a challenge.
Đúng: It’s not so much a problem as a challenge.
Giải thích: As.
Cấp độ: C1\n\nSai: As much as 2,000 people attended.
Đúng: As many as 2,000 people attended.
Giải thích: Countable: many.
Cấp độ: C1\n\nSai: He’s more a friend than a teacher.
Đúng: He’s more of a friend than a teacher.
Giải thích: More of a.
Cấp độ: C1\n\nSai: The second film is every bit good as the first.
Đúng: The second film is every bit as good as the first.
Giải thích: Every bit as … as.
Cấp độ: C1\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 51
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-13', id, 'toeic', 'grammar', 'Grammar — Câu điều kiện', 'Sai: If you will mix red and blue, you get purple.
Đúng: If you mix red and blue, you get purple.
Giải thích: No will in the if part.
Cấp độ: A2\n\nSai: If water freeze, it becomes ice.
Đúng: If water freezes, it becomes ice.
Giải thích: Water freezes (third person).
Cấp độ: A2\n\nSai: If I’m hungry, I eating a sandwich.
Đúng: If I’m hungry, I eat a sandwich.
Giải thích: Present simple.
Cấp độ: A2\n\nSai: If you don’t sleep you feel tired.
Đúng: If you don’t sleep, you feel tired.
Giải thích: Comma after the if part.
Cấp độ: A2\n\nSai: When it will rain, I take an umbrella.
Đúng: When it rains, I take an umbrella.
Giải thích: Present simple after when.
Cấp độ: A2\n\nSai: If you feel ill, you call the doctor! (an instruction)
Đúng: If you feel ill, call the doctor.
Giải thích: For instructions, use the imperative.
Cấp độ: A2\n\nSai: If it will rain, we’ll stay home.
Đúng: If it rains, we’ll stay home.
Giải thích: No will after if.
Cấp độ: A2\n\nSai: If you study, you pass.
Đúng: If you study, you’ll pass.
Giải thích: Future result: will.
Cấp độ: A2\n\nSai: Unless you don’t hurry, you’ll be late.
Đúng: Unless you hurry, you’ll be late.
Giải thích: Unless = if not: positive verb.
Cấp độ: A2\n\nSai: When I will get home, I’ll call you.
Đúng: When I get home, I’ll call you.
Giải thích: No will after when.
Cấp độ: A2\n\nSai: If she comes, I will to be happy.
Đúng: If she comes, I’ll be happy.
Giải thích: No to after will.
Cấp độ: A2\n\nSai: If he don’t call, I’ll worry.
Đúng: If he doesn’t call, I’ll worry.
Giải thích: He doesn’t.
Cấp độ: A2\n\nSai: If I would have more time, I’d learn Chinese.
Đúng: If I had more time, I’d learn Chinese.
Giải thích: No would in the if part.
Cấp độ: B1\n\nSai: If I am you, I’d apologise.
Đúng: If I were you, I’d apologise.
Giải thích: Advice: If I were you.
Cấp độ: B1\n\nSai: If I won the lottery, I will buy a castle.
Đúng: If I won the lottery, I’d buy a castle.
Giải thích: Imaginary result: would.
Cấp độ: B1\n\nSai: What will you do if you met a famous person?
Đúng: What would you do if you met a famous person?
Giải thích: Imaginary: would.
Cấp độ: B1\n\nSai: If she knows the answer, she would tell us. (imaginary)
Đúng: If she knew the answer, she would tell us.
Giải thích: If + past.
Cấp độ: B1\n\nSai: I’d to help you if I could.
Đúng: I’d help you if I could.
Giải thích: No to after would.
Cấp độ: B1\n\nSai: I wish I have a bigger flat.
Đúng: I wish I had a bigger flat.
Giải thích: Wish + past.
Cấp độ: B1\n\nSai: I wish I can speak French.
Đúng: I wish I could speak French.
Giải thích: Ability: could.
Cấp độ: B1\n\nSai: I wish you have a good trip.
Đúng: I hope you have a good trip.
Giải thích: Possible: hope.
Cấp độ: B1\n\nSai: I wish I would be rich.
Đúng: I wish I were rich.
Giải thích: For yourself: past, not would.
Cấp độ: B1\n\nSai: I wish it doesn’t rain tomorrow.
Đúng: I hope it doesn’t rain tomorrow.
Giải thích: Future possibility: hope.
Cấp độ: B1\n\nSai: I wish I don’t have to work today.
Đúng: I wish I didn’t have to work today.
Giải thích: Wish + past.
Cấp độ: B1\n\nSai: If I would have known, I would have come.
Đúng: If I had known, I would have come.
Giải thích: No would in the if part.
Cấp độ: B2\n\nSai: If she had asked me, I would help her.
Đúng: If she had asked me, I would have helped her.
Giải thích: Past result: would have.
Cấp độ: B2\n\nSai: If we left earlier, we would have caught the train.
Đúng: If we had left earlier, we would have caught the train.
Giải thích: Past condition: past perfect.
Cấp độ: B2\n\nSai: I would have went to the party.
Đúng: I would have gone to the party.
Giải thích: Past participle: gone.
Cấp độ: B2\n\nSai: If I hadn’t miss the bus, I would have arrived on time.
Đúng: If I hadn’t missed the bus, I would have arrived on time.
Giải thích: Participle: missed.
Cấp độ: B2\n\nSai: If he’d have studied, he’d have passed.
Đúng: If he’d studied, he’d have passed.
Giải thích: If + had + participle (not had have).
Cấp độ: B2\n\nSai: If I had married him, I would have been happy now.
Đúng: If I had married him, I would be happy now.
Giải thích: Present result: would + base form.
Cấp độ: B2\n\nSai: If I would have studied, I would have a better job now.
Đúng: If I had studied, I would have a better job now.
Giải thích: No would in the if part.
Cấp độ: B2\n\nSai: If I wasn’t so busy, I would go to your party yesterday.
Đúng: If I weren’t so busy, I would have gone to your party yesterday.
Giải thích: Past result: would have.
Cấp độ: B2\n\nSai: If she had taken the job, she will live in Paris now.
Đúng: If she had taken the job, she would live in Paris now.
Giải thích: Imaginary: would.
Cấp độ: B2\n\nSai: If I knew him, I would have say hello.
Đúng: If I knew him, I would have said hello.
Giải thích: Participle: said.
Cấp độ: B2\n\nSai: If we hadn’t missed the train, we would be arrive by now.
Đúng: If we hadn’t missed the train, we would be there by now.
Giải thích: Would + base form.
Cấp độ: B2\n\nSai: I wish I studied harder at school.
Đúng: I wish I had studied harder at school.
Giải thích: Past regret: past perfect.
Cấp độ: B2\n\nSai: I wish I would be richer.
Đúng: I wish I were richer.
Giải thích: Not wish I would.
Cấp độ: B2\n\nSai: I wish my brother stops taking my clothes.
Đúng: I wish my brother would stop taking my clothes.
Giải thích: Annoying habit: would.
Cấp độ: B2\n\nSai: If only I didn’t eat so much last night!
Đúng: If only I hadn’t eaten so much last night!
Giải thích: Past: past perfect.
Cấp độ: B2\n\nSai: I wish you will pass your exam.
Đúng: I hope you pass your exam.
Giải thích: Real possibility: hope.
Cấp độ: B2\n\nSai: I wish I had have more time yesterday.
Đúng: I wish I had had more time yesterday.
Giải thích: Past perfect of have: had had.
Cấp độ: B2\n\nSai: Unless you don’t study, you’ll fail.
Đúng: Unless you study, you’ll fail.
Giải thích: Unless + positive.
Cấp độ: B2\n\nSai: Take a jacket if it gets cold. (precaution, take it now)
Đúng: Take a jacket in case it gets cold.
Giải thích: Precaution: in case.
Cấp độ: B2\n\nSai: You can stay as long as you will be quiet.
Đúng: You can stay as long as you are quiet.
Giải thích: Present after as long as.
Cấp độ: B2\n\nSai: In case of you need help, call me.
Đúng: In case you need help, call me. / If you need help, call me.
Giải thích: In case + clause (in case of + noun).
Cấp độ: B2\n\nSai: Hurry, unless we’ll miss the bus.
Đúng: Hurry, otherwise we’ll miss the bus.
Giải thích: Otherwise = if not, then.
Cấp độ: B2\n\nSai: I’ll go even it rains.
Đúng: I’ll go even if it rains.
Giải thích: Even if.
Cấp độ: B2\n\nSai: If had I known, I would have helped.
Đúng: Had I known, I would have helped.
Giải thích: No if with inversion.
Cấp độ: C1\n\nSai: Hadn’t she called, we would have waited.
Đúng: Had she not called, we would have waited.
Giải thích: No contraction.
Cấp độ: C1\n\nSai: Was I a millionaire, I’d buy an island.
Đúng: Were I a millionaire, I’d buy an island.
Giải thích: Were for all persons.
Cấp độ: C1\n\nSai: Should you will need anything, call me.
Đúng: Should you need anything, call me.
Giải thích: Should + base.
Cấp độ: C1\n\nSai: Were it not for the rain, we would have won yesterday.
Đúng: Had it not been for the rain, we would have won yesterday.
Giải thích: Past: had it not been for.
Cấp độ: C1\n\nSai: Had I knew, I’d have come.
Đúng: Had I known, I’d have come.
Giải thích: Past participle.
Cấp độ: C1\n\nSai: I’ll help you provided that you will help me.
Đúng: I’ll help you provided that you help me.
Giải thích: Present after provided that.
Cấp độ: C1\n\nSai: Take a coat in case it will be cold.
Đúng: Take a coat in case it’s cold.
Giải thích: In case + present.
Cấp độ: C1\n\nSai: But for you helped me, I’d have failed.
Đúng: But for your help, I’d have failed.
Giải thích: But for + noun.
Cấp độ: C1\n\nSai: Even though you pay me, I won’t do it.
Đúng: Even if you pay me, I won’t do it.
Giải thích: Hypothetical: even if.
Cấp độ: C1\n\nSai: Hurry, otherwise we miss the train.
Đúng: Hurry, otherwise we’ll miss the train.
Giải thích: Result: will.
Cấp độ: C1\n\nSai: Unless you don’t study, you’ll fail.
Đúng: Unless you study, you’ll fail.
Giải thích: Unless = if not; no double negative.
Cấp độ: C1\n\nSai: If you will like to follow me, please.
Đúng: If you’d like to follow me, please.
Giải thích: Would like.
Cấp độ: C2\n\nSai: If you’re hungry, there will be sandwiches in the kitchen.
Đúng: If you’re hungry, there are sandwiches in the kitchen.
Giải thích: Speech act: present fact.
Cấp độ: C2\n\nSai: It’s not better. If something, it’s worse.
Đúng: It’s not better. If anything, it’s worse.
Giải thích: Fixed phrase.
Cấp độ: C2\n\nSai: If I can say so, your idea is brilliant. (formal)
Đúng: If I may say so, your idea is brilliant.
Giải thích: Formal: may.
Cấp độ: C2\n\nSai: He rarely, if never, calls.
Đúng: He rarely, if ever, calls.
Giải thích: If ever.
Cấp độ: C2\n\nSai: If you don’t mind me ask, how old are you?
Đúng: If you don’t mind my / me asking, how old are you?
Giải thích: Mind + -ing.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 52
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-14', id, 'toeic', 'grammar', 'Grammar — Câu bị động', 'Sai: The castle built in 1300.
Đúng: The castle was built in 1300.
Giải thích: Passive needs be.
Cấp độ: A2\n\nSai: Rice is grow in Asia.
Đúng: Rice is grown in Asia.
Giải thích: Participle: grown.
Cấp độ: A2\n\nSai: The book was wrote by Orwell.
Đúng: The book was written by Orwell.
Giải thích: Participle: written.
Cấp độ: A2\n\nSai: The cars is made in Japan.
Đúng: The cars are made in Japan.
Giải thích: Plural: are.
Cấp độ: A2\n\nSai: This song was sang by Adele.
Đúng: This song was sung by Adele.
Giải thích: Participle: sung.
Cấp độ: A2\n\nSai: The letter was sent from my mum.
Đúng: The letter was sent by my mum.
Giải thích: The person: by.
Cấp độ: A2\n\nSai: The house is painting this week.
Đúng: The house is being painted this week.
Giải thích: Passive continuous: being + participle.
Cấp độ: B1\n\nSai: My phone has been stole.
Đúng: My phone has been stolen.
Giải thích: Participle: stolen.
Cấp độ: B1\n\nSai: The report must finish today.
Đúng: The report must be finished today.
Giải thích: Modal + be + participle.
Cấp độ: B1\n\nSai: The results will announced tomorrow.
Đúng: The results will be announced tomorrow.
Giải thích: Will be + participle.
Cấp độ: B1\n\nSai: The road has being closed.
Đúng: The road has been closed.
Giải thích: Has been, not has being.
Cấp độ: B1\n\nSai: The film was directed from Spielberg.
Đúng: The film was directed by Spielberg.
Giải thích: Agent: by.
Cấp độ: B1\n\nSai: I cut my hair yesterday at the hairdresser’s.
Đúng: I had my hair cut yesterday.
Giải thích: Someone else did it.
Cấp độ: B1\n\nSai: I had cut my hair. (a hairdresser did it)
Đúng: I had my hair cut.
Giải thích: Word order: object before participle.
Cấp độ: B1\n\nSai: We are having painted the house.
Đúng: We are having the house painted.
Giải thích: Object before participle.
Cấp độ: B1\n\nSai: She had her phone steal.
Đúng: She had her phone stolen.
Giải thích: Participle: stolen.
Cấp độ: B1\n\nSai: Have you your eyes tested recently?
Đúng: Have you had your eyes tested recently?
Giải thích: Present perfect: have + had.
Cấp độ: B1\n\nSai: I need to get fix my bike.
Đúng: I need to get my bike fixed.
Giải thích: Object + participle.
Cấp độ: B1\n\nSai: He is said that he is very rich.
Đúng: He is said to be very rich. / It is said that he is very rich.
Giải thích: Don’t mix the two patterns.
Cấp độ: B2\n\nSai: The thief is believed to leave the country last week.
Đúng: The thief is believed to have left the country last week.
Giải thích: Past: to have + participle.
Cấp độ: B2\n\nSai: It is said to be haunted the castle.
Đúng: The castle is said to be haunted. / It is said that the castle is haunted.
Giải thích: Choose one pattern.
Cấp độ: B2\n\nSai: She is thought being in Paris now.
Đúng: She is thought to be in Paris now.
Giải thích: To + infinitive.
Cấp độ: B2\n\nSai: It is believe that he lied.
Đúng: It is believed that he lied.
Giải thích: Passive: believed.
Cấp độ: B2\n\nSai: There is said to have treasure here.
Đúng: There is said to be treasure here.
Giải thích: There is said to be.
Cấp độ: B2\n\nSai: A new laptop was given me.
Đúng: I was given a new laptop. / A new laptop was given to me.
Giải thích: Person first, or add to.
Cấp độ: B2\n\nSai: She was got promoted.
Đúng: She got promoted. / She was promoted.
Giải thích: Get or be, not both.
Cấp độ: B2\n\nSai: The windows need to clean.
Đúng: The windows need cleaning. / need to be cleaned.
Giải thích: Passive meaning.
Cấp độ: B2\n\nSai: I hate to be interrupt.
Đúng: I hate being interrupted. / I hate to be interrupted.
Giải thích: Participle: interrupted.
Cấp độ: B2\n\nSai: We were told it to wait.
Đúng: We were told to wait.
Giải thích: Told + to.
Cấp độ: B2\n\nSai: He got marry last year.
Đúng: He got married last year.
Giải thích: Get married.
Cấp độ: B2\n\nSai: I had the mechanic to check the brakes.
Đúng: I had the mechanic check the brakes.
Giải thích: Have + person + base form.
Cấp độ: B2\n\nSai: I got my brother help me.
Đúng: I got my brother to help me.
Giải thích: Get + person + to.
Cấp độ: B2\n\nSai: I had cut my hair at the hairdresser’s.
Đúng: I had my hair cut at the hairdresser’s.
Giải thích: Have + thing + participle.
Cấp độ: B2\n\nSai: She made me to apologise.
Đúng: She made me apologise.
Giải thích: Make + base form.
Cấp độ: B2\n\nSai: They let us to park there.
Đúng: They let us park there.
Giải thích: Let + base form.
Cấp độ: B2\n\nSai: We got the posters print.
Đúng: We got the posters printed.
Giải thích: Participle: printed.
Cấp độ: B2\n\nSai: My phone was stolen by someone.
Đúng: My phone was stolen.
Giải thích: Unknown agent: omit.
Cấp độ: C1\n\nSai: The thief was arrested by the police.
Đúng: The thief was arrested.
Giải thích: Obvious agent: omit.
Cấp độ: C1\n\nSai: He got fire last week.
Đúng: He got fired last week.
Giải thích: Get + past participle.
Cấp độ: C1\n\nSai: A new car was given to I.
Đúng: I was given a new car.
Giải thích: Person as subject.
Cấp độ: C1\n\nSai: It was decide to postpone the meeting.
Đúng: It was decided to postpone the meeting.
Giải thích: Past participle.
Cấp độ: C1\n\nSai: The Mona Lisa painted Leonardo.
Đúng: The Mona Lisa was painted by Leonardo.
Giải thích: Passive needs be + pp.
Cấp độ: C1\n\nSai: I don’t like being tell what to do.
Đúng: I don’t like being told what to do.
Giải thích: Being + past participle.
Cấp độ: C1\n\nSai: She wants to promote this year.
Đúng: She wants to be promoted this year.
Giải thích: She receives the action.
Cấp độ: C1\n\nSai: The windows must cleaned.
Đúng: The windows must be cleaned.
Giải thích: Modal + be + pp.
Cấp độ: C1\n\nSai: He should have been tell earlier.
Đúng: He should have been told earlier.
Giải thích: Past participle.
Cấp độ: C1\n\nSai: He left without seeing. (nobody saw him)
Đúng: He left without being seen.
Giải thích: Passive meaning.
Cấp độ: C1\n\nSai: The car needs to wash.
Đúng: The car needs washing. / The car needs to be washed.
Giải thích: Passive meaning.
Cấp độ: C1\n\nSai: The glass broke itself.
Đúng: The glass broke.
Giải thích: No reflexive with ergative verbs.
Cấp độ: C2\n\nSai: Prices were risen by 5%.
Đúng: Prices rose by 5%. / Prices were raised by 5%.
Giải thích: Rise is intransitive; raise is transitive.
Cấp độ: C2\n\nSai: Mistakes were made by me, I’m sorry. (sounds odd)
Đúng: I made mistakes, and I’m sorry.
Giải thích: Active is more natural for apologies.
Cấp độ: C2\n\nSai: The door was opened by itself.
Đúng: The door opened by itself.
Giải thích: Ergative, not passive.
Cấp độ: C2\n\nSai: This book is selling good.
Đúng: This book is selling well.
Giải thích: Middle voice + adverb.
Cấp độ: C2\n\nSai: It was decided to closing the factory.
Đúng: It was decided to close the factory.
Giải thích: Decided + to + base.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 53
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-open-15', id, 'toeic', 'grammar', 'Grammar — Câu tường thuật', 'Sai: She said me that she was tired.
Đúng: She told me that she was tired. / She said that she was tired.
Giải thích: Say something, tell someone.
Cấp độ: B1\n\nSai: He told that he was busy.
Đúng: He told me that he was busy. / He said that he was busy.
Giải thích: Tell needs a person.
Cấp độ: B1\n\nSai: She said she will call me.
Đúng: She said she would call me.
Giải thích: Will → would.
Cấp độ: B1\n\nSai: He said he has finished.
Đúng: He said he had finished.
Giải thích: Present perfect → past perfect.
Cấp độ: B1\n\nSai: They said they can come.
Đúng: They said they could come.
Giải thích: Can → could.
Cấp độ: B1\n\nSai: She told me she would come tomorrow. (said last week)
Đúng: She told me she would come the next day.
Giải thích: Tomorrow → the next day.
Cấp độ: B1\n\nSai: She asked me where did I live.
Đúng: She asked me where I lived.
Giải thích: No did, statement order.
Cấp độ: B1\n\nSai: He asked me what was my name?
Đúng: He asked me what my name was.
Giải thích: Statement order, no question mark.
Cấp độ: B1\n\nSai: She asked me do I speak French.
Đúng: She asked me if I spoke French.
Giải thích: Yes / no question: if + backshift.
Cấp độ: B1\n\nSai: He told me don’t worry.
Đúng: He told me not to worry.
Giải thích: Command: not to.
Cấp độ: B1\n\nSai: She asked to me to help her.
Đúng: She asked me to help her.
Giải thích: Ask + person (no to before the person).
Cấp độ: B1\n\nSai: They asked me that if I was ready.
Đúng: They asked me if I was ready.
Giải thích: No that before if.
Cấp độ: B1\n\nSai: She suggested me to see a doctor.
Đúng: She suggested seeing a doctor. / She suggested (that) I see a doctor.
Giải thích: Suggest: -ing or that.
Cấp độ: B2\n\nSai: He denied to steal the car.
Đúng: He denied stealing the car.
Giải thích: Deny + -ing.
Cấp độ: B2\n\nSai: They agreed helping us.
Đúng: They agreed to help us.
Giải thích: Agree + to.
Cấp độ: B2\n\nSai: She insisted to pay the bill.
Đúng: She insisted on paying the bill.
Giải thích: Insist on + -ing.
Cấp độ: B2\n\nSai: He advised to me to rest.
Đúng: He advised me to rest.
Giải thích: Advise + person + to.
Cấp độ: B2\n\nSai: They blamed me of the accident.
Đúng: They blamed me for the accident.
Giải thích: Blame sb for.
Cấp độ: B2\n\nSai: Experts disputed that the figures.
Đúng: Experts disputed the figures.
Giải thích: Dispute + object.
Cấp độ: C1\n\nSai: He denied to know her.
Đúng: He denied knowing her / that he knew her.
Giải thích: Deny + -ing / that.
Cấp độ: C1\n\nSai: She is alleged to steal the money last year.
Đúng: She is alleged to have stolen the money last year.
Giải thích: Past: to have + pp.
Cấp độ: C1\n\nSai: The minister conceded to the mistake.
Đúng: The minister conceded that he had made a mistake.
Giải thích: Concede + that.
Cấp độ: C1\n\nSai: It alleges that the CEO lied.
Đúng: It is alleged that the CEO lied.
Giải thích: Passive.
Cấp độ: C1\n\nSai: He pointed that the price was wrong.
Đúng: He pointed out that the price was wrong.
Giải thích: Point out.
Cấp độ: C1\n\nSai: This study proves that coffee causes insomnia. (20 participants)
Đúng: This study suggests that coffee may contribute to insomnia.
Giải thích: Too strong for the evidence.
Cấp độ: C1\n\nSai: It could argue that the sample was small.
Đúng: It could be argued that the sample was small.
Giải thích: Passive.
Cấp độ: C1\n\nSai: The results might possibly perhaps indicate a link.
Đúng: The results may indicate a link.
Giải thích: Over-hedging.
Cấp độ: C1\n\nSai: The data suggests that… (academic BrE)
Đúng: The data suggest that…
Giải thích: Data is often plural in academic English (both accepted, but be consistent).
Cấp độ: C1\n\nSai: In my opinion I think that it is maybe true.
Đúng: It would appear that this is the case.
Giải thích: Impersonal and concise.
Cấp độ: C1\n\nSai: There is an evidence that diet matters.
Đúng: There is evidence that diet matters.
Giải thích: Evidence is uncountable.
Cấp độ: C1\n\nSai: She looked at him. I can’t trust him, she thought now.
Đúng: She looked at him. She couldn’t trust him. Not now.
Giải thích: Mixed modes: choose direct or free indirect.
Cấp độ: C2\n\nSai: He stopped. Why was I so stupid?
Đúng: He stopped. Why was he so stupid?
Giải thích: Free indirect uses third person.
Cấp độ: C2\n\nSai: She wondered where are her keys.
Đúng: She wondered where her keys were.
Giải thích: Indirect question: statement order.
Cấp độ: C2\n\nSai: “I’m leaving”. she said.
Đúng: “I’m leaving,” she said.
Giải thích: Punctuation.
Cấp độ: C2\n\nSai: Tomorrow she will tell him. (past narrative)
Đúng: Tomorrow she would tell him.
Giải thích: Backshift will → would.
Cấp độ: C2\n\nSai: He thought that what would his father say.
Đúng: He wondered what his father would say. / What would his father say?
Giải thích: Indirect vs free indirect.
Cấp độ: C2\n\nSai: According to me, the plan is bad.
Đúng: In my opinion, the plan is bad.
Giải thích: According to = other sources.
Cấp độ: C2\n\nSai: Rumours have it that he’s rich.
Đúng: Rumour has it that he’s rich.
Giải thích: Fixed phrase.
Cấp độ: C2\n\nSai: The so called experts disagree.
Đúng: The so-called experts disagree.
Giải thích: Hyphen before a noun.
Cấp độ: C2\n\nSai: He allegedly won the lottery. (good news, no accusation)
Đúng: He reportedly / apparently won the lottery.
Giải thích: Allegedly is for accusations.
Cấp độ: C2\n\nSai: According to the police said, …
Đúng: According to the police, … / The police said that…
Giải thích: Not both.
Cấp độ: C2\n\nSai: From what I gathered it, she’s moving.
Đúng: From what I gather, she’s moving.
Giải thích: Fixed phrase.
Cấp độ: C2\n\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).', 54
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
