-- 012_toeic_part56_grammar.sql: Thay grammar chung (CEFR A1-C2) bằng 15 bài ngữ pháp TOEIC Part 5/6.

-- Nội dung tự biên soạn, sinh bởi scripts/generate-toeic-part56-grammar-migration.cjs từ scripts/data/toeic-part56-grammar.cjs

DELETE FROM learning_materials WHERE id LIKE 'mat-toeic-grammar-open-%';

DELETE FROM learning_materials WHERE id LIKE 'mat-toeic-theory-grammar-%';

DELETE FROM learning_materials WHERE id = 'mat-toeic-1';

DELETE FROM learning_materials WHERE id LIKE 'mat-toeic-grammar-p56-%';

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-01', id, 'toeic', 'grammar', 'Từ loại và vị trí trống (Part 5)', 'Quy tắc: Part 5 thường cho 4 dạng của cùng một gốc từ (ví dụ decide, decision, decisive, decisively). Đừng dịch cả câu: hãy nhìn từ đứng ngay trước và ngay sau chỗ trống để biết cần từ loại nào.

Cấu trúc:
• a / an / the / tính từ sở hữu + (tính từ) + DANH TỪ
• be / become / seem / remain + TÍNH TỪ
• TRẠNG TỪ bổ nghĩa cho động từ, tính từ hoặc cả câu
• Chủ ngữ + ______ (chưa có động từ) → ĐỘNG TỪ
• Giới từ + DANH TỪ hoặc V-ing
• Hậu tố danh từ: -tion, -ment, -ness, -ity, -er/-or. Tính từ: -ful, -ous, -able, -ive, -al. Trạng từ: -ly. Động từ: -ize, -ate, -en

Ví dụ:
• Ms. Park gave a detailed presentation to the board. (a + ___ + danh từ → tính từ)
• The new software is easy to install. (be + ___ → tính từ)
• Sales rose sharply last quarter. (động từ đã đủ nghĩa → trạng từ)
• The committee will make a final decision by Friday. (a final + ___ → danh từ)

Mẹo: Nếu câu đã đủ chủ ngữ, động từ và tân ngữ thì chỗ trống còn lại gần như chắc chắn là trạng từ. Nếu trước chỗ trống là mạo từ và sau là danh từ thì chọn tính từ.

Mục tiêu:
- Xác định chỗ trống cần danh từ, động từ, tính từ hay trạng từ
- Dùng hậu tố để đoán nhanh từ loại
- Loại đáp án nhiễu cùng gốc từ trong vài giây

Sai: The report was prepared careful.
Đúng: The report was prepared carefully.

Sai: She made a decide to resign.
Đúng: She made a decision to resign.

Sai: The manager is responsibly for the budget.
Đúng: The manager is responsible for the budget.

Câu hỏi: The marketing team is ______ for planning the product launch.
A. responsible
B. responsibly
C. responsibility
D. responsibilities
Đáp án: A
Giải thích: Sau be cần tính từ, và cụm cố định là be responsible for.

Câu hỏi: Mr. Lee ______ revised the contract before sending it to the client.
A. careful
B. carefully
C. care
D. caring
Đáp án: B
Giải thích: Chỗ trống nằm giữa chủ ngữ và động từ revised nên cần trạng từ.

Câu hỏi: The committee will make a final ______ by Friday.
A. decide
B. decisive
C. decision
D. decisively
Đáp án: C
Giải thích: Sau a final (mạo từ + tính từ) cần một danh từ làm tân ngữ của make.

Câu hỏi: Employees are encouraged to ______ their travel receipts to the accounting department.
A. submission
B. submitting
C. submit
D. submitted
Đáp án: C
Giải thích: Sau to trong cấu trúc be encouraged to cần động từ nguyên mẫu.

Câu hỏi: The seminar provided ______ information about energy-saving technology.
A. usefully
B. use
C. useful
D. using
Đáp án: C
Giải thích: Trước danh từ information cần tính từ useful.', 10
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-02', id, 'toeic', 'grammar', 'Thì của động từ và dấu hiệu thời gian', 'Quy tắc: Trạng từ hoặc cụm chỉ thời gian trong câu gần như quyết định thì của động từ. Hãy gạch chân dấu hiệu thời gian trước khi nhìn các đáp án.

Cấu trúc:
• Hiện tại đơn: always, usually, every + thời gian, lịch trình cố định (the train departs at 6)
• Quá khứ đơn: yesterday, last + thời gian, ago, in + năm trong quá khứ
• Hiện tại hoàn thành (have/has + V3): since + mốc, for + khoảng, already, yet, so far, recently, over the past + thời gian
• Tương lai: tomorrow, next + thời gian, will + V, be going to + V
• Tương lai hoàn thành: by + mốc tương lai / by the time + hiện tại đơn, ... will have + V3
• Mệnh đề when, before, after, as soon as, if, until: dùng hiện tại thay cho tương lai

Ví dụ:
• The firm has expanded into three new markets since 2019.
• Our flight departs at 6:45 tomorrow morning.
• As soon as the shipment arrives, we will notify you.
• By the end of this year, the company will have opened ten stores.

Mẹo: Có ago hoặc mốc quá khứ rõ ràng thì dùng quá khứ đơn, không dùng hiện tại hoàn thành. Thấy since + mốc thời gian thì nghĩ ngay đến hiện tại hoàn thành.

Mục tiêu:
- Nhận ra thì cần dùng từ trạng từ chỉ thời gian
- Phân biệt quá khứ đơn và hiện tại hoàn thành
- Dùng đúng thì hiện tại trong mệnh đề thời gian chỉ tương lai

Sai: We have received the invoice two days ago.
Đúng: We received the invoice two days ago.

Sai: When the report will be ready, I will send it.
Đúng: When the report is ready, I will send it.

Sai: The company is operating here since 1998.
Đúng: The company has been operating here since 1998.

Câu hỏi: The sales department ______ its annual report yesterday afternoon.
A. submits
B. submitted
C. has submitted
D. will submit
Đáp án: B
Giải thích: Yesterday afternoon là mốc quá khứ xác định nên dùng quá khứ đơn.

Câu hỏi: Ms. Tanaka has worked as a project manager ______ 2015.
A. for
B. ago
C. since
D. during
Đáp án: C
Giải thích: Since đi với mốc thời gian (2015) và hiện tại hoàn thành. For cần một khoảng thời gian.

Câu hỏi: Before the conference begins, all participants ______ their name badges at the front desk.
A. picked up
B. have picked up
C. will pick up
D. had picked up
Đáp án: C
Giải thích: Mệnh đề Before the conference begins nói về tương lai, mệnh đề chính dùng will + V.

Câu hỏi: The new branch ______ in Danang two years ago.
A. opens
B. has opened
C. opened
D. will open
Đáp án: C
Giải thích: Cụm two years ago là dấu hiệu của quá khứ đơn.

Câu hỏi: By the time the CEO arrives, the staff ______ the meeting room.
A. prepared
B. will have prepared
C. has prepared
D. was preparing
Đáp án: B
Giải thích: By the time + hiện tại đơn diễn tả một việc sẽ hoàn tất trước mốc tương lai, dùng tương lai hoàn thành.', 11
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-03', id, 'toeic', 'grammar', 'Hòa hợp chủ ngữ và động từ', 'Quy tắc: Động từ hòa hợp với chủ ngữ chính, không phải với danh từ đứng gần nó nhất. Các cụm giới từ (of, in, for, with) và mệnh đề chen giữa là bẫy phổ biến của Part 5.

Cấu trúc:
• Chủ ngữ + of / in / for + danh từ: chia theo chủ ngữ chính (The list of items IS ...)
• each, every, one of the + danh từ số nhiều, either, neither → động từ số ít
• A number of + danh từ số nhiều → động từ số nhiều. The number of + danh từ số nhiều → động từ số ít
• Danh từ không đếm được (information, equipment, advice, furniture, luggage, news) → động từ số ít
• both, several, few, many → động từ số nhiều
• A and B → số nhiều. Either A or B, Neither A nor B, Not only A but also B → chia theo B

Ví dụ:
• The results of the survey are available online.
• Each of the employees has received a bonus.
• A number of applicants were interviewed today, but the number of applicants has increased.
• Neither the manager nor the assistants were informed.

Mẹo: Gạch bỏ cụm giới từ và mệnh đề chen giữa rồi tìm chủ ngữ thật. Gặp một danh từ không đếm được thì động từ luôn ở số ít.

Mục tiêu:
- Tìm đúng chủ ngữ chính khi có cụm giới từ chen giữa
- Nhớ nhóm chủ ngữ luôn đi với động từ số ít hoặc số nhiều
- Chia động từ đúng với either/neither và a number of/the number of

Sai: The price of the tickets have risen.
Đúng: The price of the tickets has risen.

Sai: The equipment are being repaired.
Đúng: The equipment is being repaired.

Sai: One of our clients have canceled.
Đúng: One of our clients has canceled.

Câu hỏi: The list of approved vendors ______ posted on the company intranet.
A. are
B. is
C. were
D. have been
Đáp án: B
Giải thích: Chủ ngữ chính là The list (số ít), vendors chỉ nằm trong cụm giới từ.

Câu hỏi: A number of customers ______ complained about the delay.
A. has
B. is
C. have
D. was
Đáp án: C
Giải thích: A number of + danh từ số nhiều thì động từ chia số nhiều.

Câu hỏi: Each of the new trainees ______ required to attend the orientation.
A. are
B. were
C. is
D. have been
Đáp án: C
Giải thích: Each of the + danh từ số nhiều vẫn đi với động từ số ít.

Câu hỏi: Neither the director nor the board members ______ aware of the change.
A. was
B. is
C. has been
D. were
Đáp án: D
Giải thích: Với neither ... nor, động từ chia theo danh từ gần nhất là board members (số nhiều).

Câu hỏi: The information in these documents ______ confidential.
A. are
B. is
C. were
D. have been
Đáp án: B
Giải thích: Information là danh từ không đếm được nên đi với động từ số ít.', 12
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-04', id, 'toeic', 'grammar', 'Câu chủ động và câu bị động', 'Quy tắc: Dùng bị động khi chủ ngữ là đối tượng chịu tác động của hành động. Sau động từ bị động không có tân ngữ trực tiếp.

Cấu trúc:
• be + V3/ed (+ by + tác nhân)
• Các thì: is/are + V3, was/were + V3, is/are being + V3, has/have been + V3, will be + V3, must be + V3
• Nội động từ (arrive, happen, occur, rise, remain, depart, take place) không có dạng bị động
• Cụm cố định: be scheduled to/for, be expected to, be required to, be equipped with, be located in, be satisfied with, be reimbursed for

Ví dụ:
• All invoices must be submitted before the 25th.
• The new policy has been approved by the board.
• The meeting is scheduled to start at 9 A.M.
• Our office is located near the central station.

Mẹo: Sau chỗ trống có tân ngữ (the report, a contract) thì chọn chủ động. Sau chỗ trống là by hoặc không còn tân ngữ thì chọn bị động.

Mục tiêu:
- Quyết định chủ động hay bị động dựa vào tân ngữ phía sau
- Biết các nội động từ không dùng được ở bị động
- Nhớ các cụm bị động cố định hay gặp trong TOEIC

Sai: The conference was happened last week.
Đúng: The conference happened last week.

Sai: The package will deliver tomorrow.
Đúng: The package will be delivered tomorrow.

Sai: The employees were required attend the training.
Đúng: The employees were required to attend the training.

Câu hỏi: All expense reports must ______ to the finance office by Friday.
A. submit
B. be submitted
C. submitting
D. have submitted
Đáp án: B
Giải thích: Chủ ngữ expense reports chịu tác động của hành động và không có tân ngữ nên dùng must be + V3.

Câu hỏi: The new product line ______ by the design team last month.
A. developed
B. was developed
C. has developed
D. develops
Đáp án: B
Giải thích: Có by the design team và không có tân ngữ nên cần bị động ở quá khứ.

Câu hỏi: Ms. Alvarez ______ the contract before the deadline.
A. was signed
B. signing
C. signed
D. is signed
Đáp án: C
Giải thích: Sau chỗ trống có tân ngữ the contract nên dùng chủ động quá khứ đơn.

Câu hỏi: The factory ______ with advanced safety equipment.
A. equips
B. is equipped
C. equipping
D. has equipped
Đáp án: B
Giải thích: Cụm cố định be equipped with.

Câu hỏi: The annual meeting ______ in the main auditorium next Monday.
A. will hold
B. will be held
C. holds
D. is holding
Đáp án: B
Giải thích: Cuộc họp được tổ chức (không có tân ngữ phía sau) nên dùng will be held.', 13
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-05', id, 'toeic', 'grammar', 'Đại từ: chủ ngữ, tân ngữ, sở hữu và phản thân', 'Quy tắc: Mỗi đại từ có dạng khác nhau theo vai trò: chủ ngữ, tân ngữ, sở hữu hoặc phản thân. Part 5 thường hỏi dạng đại từ dựa vào từ đứng ngay trước hoặc sau chỗ trống.

Cấu trúc:
• Chủ ngữ (trước động từ): I, you, he, she, it, we, they
• Tân ngữ (sau động từ hoặc giới từ): me, you, him, her, it, us, them
• Tính từ sở hữu (đứng trước danh từ): my, your, his, her, its, our, their
• Đại từ sở hữu (thay cả cụm): mine, yours, his, hers, ours, theirs
• Đại từ phản thân: myself, himself, herself, itself, ourselves, themselves. Dùng khi tân ngữ là chính chủ ngữ hoặc để nhấn mạnh (by oneself = tự mình)

Ví dụ:
• Please send the documents to us by Friday.
• Employees must show their ID badges at the entrance.
• Ms. Chen reviewed the proposal herself.
• The final decision is yours.

Mẹo: Sau giới từ chọn dạng tân ngữ. Trước danh từ chọn tính từ sở hữu. Đại từ phản thân chỉ đúng khi nó chỉ cùng một người với chủ ngữ. Đừng nhầm its (sở hữu) và it''s (it is).

Mục tiêu:
- Chọn đúng dạng đại từ theo vị trí trong câu
- Phân biệt tính từ sở hữu và đại từ sở hữu
- Dùng đúng đại từ phản thân

Sai: Please contact I if you have questions.
Đúng: Please contact me if you have questions.

Sai: Our team is proud of it''s achievements.
Đúng: Our team is proud of its achievements.

Sai: The results were better than us expected.
Đúng: The results were better than we expected.

Câu hỏi: The director asked ______ to prepare the quarterly report.
A. we
B. our
C. us
D. ours
Đáp án: C
Giải thích: Sau động từ asked cần đại từ tân ngữ: us.

Câu hỏi: All staff members should keep ______ passwords confidential.
A. they
B. their
C. them
D. theirs
Đáp án: B
Giải thích: Trước danh từ passwords cần tính từ sở hữu their.

Câu hỏi: Ms. Nguyen designed the entire website ______.
A. she
B. her
C. hers
D. herself
Đáp án: D
Giải thích: Đại từ phản thân herself nhấn mạnh rằng chính cô ấy tự thiết kế.

Câu hỏi: This parking space is reserved for visitors, and that one is ______.
A. our
B. us
C. ours
D. ourselves
Đáp án: C
Giải thích: Sau be cần đại từ sở hữu đứng độc lập, thay cho our parking space.

Câu hỏi: The company is proud of ______ record of customer satisfaction.
A. it
B. its
C. it''s
D. itself
Đáp án: B
Giải thích: Trước danh từ record cần tính từ sở hữu its.', 14
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-06', id, 'toeic', 'grammar', 'Giới từ chỉ thời gian, nơi chốn và cụm cố định', 'Quy tắc: Giới từ trong TOEIC thường được kiểm tra theo hai hướng: phân biệt nghĩa của các giới từ gần nhau và nhớ cụm giới từ cố định.

Cấu trúc:
• at + giờ, on + thứ/ngày, in + tháng/năm/mùa/buổi
• by + mốc: hoàn tất không muộn hơn mốc đó. until: hành động kéo dài đến mốc đó rồi dừng
• for + khoảng thời gian. during + danh từ chỉ sự kiện/giai đoạn. within + khoảng thời gian (trong vòng)
• between: giữa hai đối tượng. among: giữa ba đối tượng trở lên
• Cụm cố định: in charge of, responsible for, in accordance with, in response to, in addition to, on behalf of, according to, regardless of, as a result of, prior to

Ví dụ:
• Please submit the form by Friday.
• The store will be closed until Monday.
• The workshop will take place during the annual conference.
• Applicants must reply within ten days of receiving the offer.

Mẹo: Động từ chỉ hành động tức thời (submit, send, finish, return) thường đi với by. Động từ chỉ trạng thái kéo dài (stay, remain, wait, continue) thường đi với until.

Mục tiêu:
- Phân biệt by và until, for và during, between và among
- Dùng đúng at, on, in cho thời gian
- Nhớ các cụm giới từ cố định hay xuất hiện trong Part 5

Sai: The sale will continue by the end of the month.
Đúng: The sale will continue until the end of the month.

Sai: We stayed in the hotel since three days.
Đúng: We stayed in the hotel for three days.

Sai: The new system was installed in accordance to the regulations.
Đúng: The new system was installed in accordance with the regulations.

Câu hỏi: Please return the signed contract ______ Wednesday.
A. until
B. by
C. during
D. since
Đáp án: B
Giải thích: Return là hành động hoàn tất, chỉ hạn chót nên dùng by.

Câu hỏi: The museum will remain closed ______ the renovation.
A. while
B. during
C. although
D. between
Đáp án: B
Giải thích: Sau chỗ trống là danh từ the renovation nên cần giới từ during.

Câu hỏi: Mr. Rossi has been in charge ______ the sales team since March.
A. for
B. at
C. of
D. with
Đáp án: C
Giải thích: Cụm cố định be in charge of.

Câu hỏi: The profits were shared ______ the six partners.
A. between
B. among
C. within
D. toward
Đáp án: B
Giải thích: Có sáu đối tượng (từ ba trở lên) nên dùng among.

Câu hỏi: The refund will be processed ______ five business days.
A. within
B. during
C. since
D. among
Đáp án: A
Giải thích: Within + khoảng thời gian nghĩa là trong vòng.', 15
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-07', id, 'toeic', 'grammar', 'Liên từ và giới từ: although/despite, because/because of', 'Quy tắc: Liên từ nối hai mệnh đề (có chủ ngữ và động từ). Giới từ chỉ đi với danh từ, cụm danh từ hoặc V-ing. Nhiều đáp án sai có nghĩa phù hợp nhưng sai loại từ.

Cấu trúc:
• Nhượng bộ: although / even though / though + S + V. Despite / in spite of + danh từ hoặc V-ing
• Nguyên nhân: because / since / as + S + V. Because of / due to / owing to + danh từ
• Thời gian: when, while, before, after, until, as soon as + S + V. During, before, after + danh từ
• Tương phản: while / whereas + S + V. However là trạng từ, đứng đầu câu và có dấu phẩy
• Mục đích: so that + S + V. In order to / to + V
• Điều kiện: if, unless (= if ... not), provided that, as long as, in case + S + V
• Liên từ cặp: both A and B, either A or B, neither A nor B, not only A but also B, whether A or B

Ví dụ:
• Although the weather was bad, the event attracted many visitors.
• Despite the bad weather, the event attracted many visitors.
• The flight was delayed because of heavy fog.
• The store will not refund the item unless you have a receipt.

Mẹo: Nhìn ngay sau chỗ trống: có chủ ngữ và động từ thì chọn liên từ, chỉ có danh từ thì chọn giới từ. Rồi mới kiểm tra nghĩa.

Mục tiêu:
- Phân biệt liên từ (theo sau là mệnh đề) và giới từ (theo sau là danh từ)
- Chọn đúng liên từ theo quan hệ nghĩa
- Dùng đúng các cặp liên từ both...and, either...or, neither...nor

Sai: Despite the weather was bad, we continued.
Đúng: Although the weather was bad, we continued.

Sai: The flight was canceled because the storm.
Đúng: The flight was canceled because of the storm.

Sai: Both the manager or the director will attend.
Đúng: Both the manager and the director will attend.

Câu hỏi: ______ the heavy traffic, the guests arrived on time.
A. Although
B. Despite
C. Because
D. Whereas
Đáp án: B
Giải thích: Sau chỗ trống là cụm danh từ the heavy traffic nên cần giới từ chỉ nhượng bộ despite.

Câu hỏi: The event was postponed ______ the speaker became ill.
A. because
B. due to
C. despite
D. during
Đáp án: A
Giải thích: Sau chỗ trống là một mệnh đề (S + V) nên cần liên từ because.

Câu hỏi: You will receive a 10 percent discount ______ you register before March 1.
A. unless
B. although
C. if
D. despite
Đáp án: C
Giải thích: Điều kiện để được giảm giá nên dùng if. Unless sẽ làm câu sai nghĩa.

Câu hỏi: Both the sales manager ______ the marketing director will attend the conference.
A. or
B. but
C. and
D. nor
Đáp án: C
Giải thích: Cặp liên từ cố định là both ... and.

Câu hỏi: The company hired additional staff ______ it could meet the growing demand.
A. so that
B. in spite of
C. because of
D. unless
Đáp án: A
Giải thích: Sau chỗ trống là mệnh đề chỉ mục đích nên dùng so that.', 16
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-08', id, 'toeic', 'grammar', 'Mệnh đề quan hệ: who, which, whose, that, where', 'Quy tắc: Đại từ quan hệ phụ thuộc vào danh từ đứng trước (người hay vật) và vai trò của nó trong mệnh đề (chủ ngữ, tân ngữ hay sở hữu).

Cấu trúc:
• Người + who / that + V (chủ ngữ). Người + whom / that + S + V (tân ngữ)
• Vật + which / that + V hoặc S + V
• Danh từ + whose + danh từ + V (chỉ sở hữu)
• Nơi chốn + where. Thời gian + when
• Giới từ + whom / which (the manager to whom I wrote)
• Mệnh đề không xác định (có dấu phẩy) không dùng that
• Rút gọn: danh từ + V-ing (chủ động) hoặc danh từ + V3 (bị động)

Ví dụ:
• The candidate who has the most experience will be promoted.
• The software, which was released in May, has received positive reviews.
• Ms. Lopez, whose team won the award, will give a speech.
• Documents submitted after the deadline will not be accepted.

Mẹo: Sau chỗ trống là danh từ thì chọn whose. Sau chỗ trống là động từ thì chọn who/which/that. Sau chỗ trống là một mệnh đề đủ S + V thì chọn whom/which (tân ngữ) hoặc where (nơi chốn).

Mục tiêu:
- Chọn đại từ quan hệ theo danh từ đứng trước và vai trò trong mệnh đề
- Nhận biết khi nào dùng whose, whom, where
- Nhận biết mệnh đề quan hệ rút gọn bằng V-ing và V3

Sai: The man which called yesterday is a client.
Đúng: The man who called yesterday is a client.

Sai: The report, that was released in May, is popular.
Đúng: The report, which was released in May, is popular.

Sai: The company who hired him is in Hanoi.
Đúng: The company that hired him is in Hanoi.

Câu hỏi: Applicants ______ resumes are incomplete will not be considered.
A. who
B. whom
C. whose
D. which
Đáp án: C
Giải thích: Sau chỗ trống là danh từ resumes và nó thuộc về applicants nên dùng whose.

Câu hỏi: The new software, ______ was installed last week, has improved our efficiency.
A. that
B. who
C. whose
D. which
Đáp án: D
Giải thích: Mệnh đề có dấu phẩy chỉ vật nên dùng which, không dùng that.

Câu hỏi: Mr. Park is the employee ______ I recommended for the promotion.
A. whose
B. whom
C. which
D. where
Đáp án: B
Giải thích: Employee là người và đóng vai trò tân ngữ của recommended nên dùng whom.

Câu hỏi: The conference room ______ the meeting will be held has been renovated.
A. which
B. where
C. who
D. whose
Đáp án: B
Giải thích: Đại diện cho nơi chốn và theo sau là mệnh đề đầy đủ nên dùng where.

Câu hỏi: Employees ______ in the Seoul office will receive new laptops.
A. work
B. worked
C. working
D. works
Đáp án: C
Giải thích: Rút gọn mệnh đề quan hệ chủ động (who work) thành V-ing.', 17
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-09', id, 'toeic', 'grammar', 'Danh động từ và động từ nguyên mẫu (V-ing / to V)', 'Quy tắc: Dạng của động từ theo sau phụ thuộc vào động từ hoặc cụm từ đứng trước nó. Đây là phần học thuộc, nên cần nhớ theo nhóm.

Cấu trúc:
• + V-ing: enjoy, avoid, consider, suggest, recommend, finish, postpone, discuss, keep, deny, risk
• + to V: decide, plan, hope, expect, agree, offer, refuse, fail, manage, afford, intend, promise, need, want
• "to" là giới từ nên đi với V-ing: look forward to, be committed to, be dedicated to, be used to, object to, in addition to, contribute to
• Giới từ + V-ing: before, after, by, without, instead of, on
• be + tính từ + to V: be able to, be eager to, be ready to, be likely to, be required to
• Mục đích: to V, in order to V, so as to V

Ví dụ:
• The company is considering opening a new branch.
• We look forward to working with you.
• By reviewing the data carefully, the team found the error.
• Ms. Kim decided to apply for the position.

Mẹo: Với look forward to và be committed to, hãy thử thay "to" bằng danh từ (look forward to the meeting). Nếu thay được thì phía sau là V-ing.

Mục tiêu:
- Nhớ nhóm động từ đi với V-ing và nhóm đi với to V
- Nhận ra "to" là giới từ trong look forward to, be committed to
- Dùng V-ing sau giới từ

Sai: We look forward to hear from you.
Đúng: We look forward to hearing from you.

Sai: The firm suggested to change the supplier.
Đúng: The firm suggested changing the supplier.

Sai: She avoided to answer the question.
Đúng: She avoided answering the question.

Câu hỏi: The manager suggested ______ the meeting until next week.
A. to postpone
B. postponing
C. postpone
D. postponed
Đáp án: B
Giải thích: Suggest đi với V-ing.

Câu hỏi: Ms. Evans has decided ______ her contract for another year.
A. renewing
B. renew
C. to renew
D. renewed
Đáp án: C
Giải thích: Decide đi với to V.

Câu hỏi: We are committed to ______ high-quality service to all customers.
A. provide
B. providing
C. to provide
D. provides
Đáp án: B
Giải thích: Trong be committed to, "to" là giới từ nên theo sau là V-ing.

Câu hỏi: Please contact us before ______ any changes to your reservation.
A. make
B. made
C. to make
D. making
Đáp án: D
Giải thích: Sau giới từ before dùng V-ing.

Câu hỏi: Mr. Han was unable ______ the conference because of a schedule conflict.
A. attending
B. to attend
C. attend
D. attended
Đáp án: B
Giải thích: be unable + to V.', 18
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-10', id, 'toeic', 'grammar', 'So sánh hơn, so sánh nhất và so sánh bằng', 'Quy tắc: Dấu hiệu quyết định dạng so sánh: than → so sánh hơn; the ... in/of → so sánh nhất; as ... as → so sánh bằng với tính từ hoặc trạng từ ở dạng gốc.

Cấu trúc:
• So sánh bằng: as + tính từ/trạng từ + as
• So sánh hơn: tính từ ngắn + -er + than. more + tính từ dài + than
• Nhấn mạnh so sánh hơn: much, far, even, still, a lot (không dùng very)
• So sánh nhất: the + tính từ ngắn + -est. the most + tính từ dài (+ in/of ...)
• Càng ... càng ...: the + so sánh hơn, the + so sánh hơn
• Bất quy tắc: good - better - best, bad - worse - worst, much/many - more - most, little - less - least

Ví dụ:
• Our new model is far more efficient than the previous one.
• This is the most popular product in our catalog.
• The earlier you register, the lower the fee will be.
• Delivery was faster than expected.

Mẹo: Không bao giờ dùng very trước so sánh hơn. Hãy dùng much, far hoặc considerably. Không dùng more ... -er cùng lúc.

Mục tiêu:
- Chọn đúng dạng so sánh dựa vào than, the ... of/in, as ... as
- Biết từ nhấn mạnh đi với so sánh hơn (much, far, even)
- Nhớ dạng so sánh bất quy tắc

Sai: The new system is more faster than the old one.
Đúng: The new system is faster than the old one.

Sai: Sales were very higher than expected.
Đúng: Sales were much higher than expected.

Sai: This is the more important issue of all.
Đúng: This is the most important issue of all.

Câu hỏi: The new printer is ______ than the old one.
A. quiet
B. quieter
C. quietest
D. most quiet
Đáp án: B
Giải thích: Có than nên cần so sánh hơn: quieter.

Câu hỏi: Ms. Brown is the ______ qualified of all the applicants.
A. more
B. most
C. much
D. very
Đáp án: B
Giải thích: Of all the applicants cho thấy so sánh nhất: the most qualified.

Câu hỏi: The earlier you book your tickets, ______ the price will be.
A. low
B. lower
C. the lower
D. the lowest
Đáp án: C
Giải thích: Cấu trúc the + so sánh hơn, the + so sánh hơn.

Câu hỏi: Sales this quarter were ______ higher than expected.
A. very
B. much
C. more
D. most
Đáp án: B
Giải thích: Much nhấn mạnh so sánh hơn higher, còn very thì không dùng được.

Câu hỏi: Our service is as ______ as that of any other firm in the industry.
A. reliable
B. more reliable
C. most reliable
D. reliably
Đáp án: A
Giải thích: Giữa as ... as dùng tính từ ở dạng gốc.', 19
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-11', id, 'toeic', 'grammar', 'Câu điều kiện và đảo ngữ với Should, Had, Were', 'Quy tắc: Loại câu điều kiện được quyết định bởi mức độ có thật của điều kiện. Muốn chia động từ ở mệnh đề if, hãy nhìn động từ trong mệnh đề còn lại.

Cấu trúc:
• Loại 1 (có thể xảy ra): If + hiện tại đơn, will / can / may + V (hoặc câu mệnh lệnh)
• Loại 2 (không có thật ở hiện tại): If + quá khứ đơn (were), would + V
• Loại 3 (không có thật ở quá khứ): If + had + V3, would have + V3
• Đảo ngữ loại 1: Should + S + V, ... Đảo ngữ loại 2: Were + S + to V / Were + S + tính từ
• Đảo ngữ loại 3: Had + S + V3, ...
• Unless = if ... not. As long as, provided that = if

Ví dụ:
• If you need further assistance, please call our help desk.
• If the budget were larger, we would hire more staff.
• Had we known about the delay, we would have rescheduled the meeting.
• Should you have any questions, please do not hesitate to contact us.

Mẹo: Câu bắt đầu bằng Should, Had hoặc Were mà không có if thì đó là đảo ngữ. Mệnh đề chính có would have + V3 thì mệnh đề kia là had + V3.

Mục tiêu:
- Nhận ra loại câu điều kiện từ mệnh đề chính
- Chia đúng động từ ở mệnh đề if
- Nhận biết câu điều kiện đảo ngữ bỏ if

Sai: If I will see him, I will tell him.
Đúng: If I see him, I will tell him.

Sai: If the company had more funds, it will expand.
Đúng: If the company had more funds, it would expand.

Sai: Had they arrived earlier, they would see the demo.
Đúng: Had they arrived earlier, they would have seen the demo.

Câu hỏi: If you ______ the deadline, please inform your supervisor immediately.
A. will miss
B. miss
C. missed
D. had missed
Đáp án: B
Giải thích: Loại 1 với mệnh đề chính là câu mệnh lệnh nên mệnh đề if dùng hiện tại đơn.

Câu hỏi: ______ you require additional information, please contact our office.
A. Unless
B. Should
C. Despite
D. Whether
Đáp án: B
Giải thích: Đảo ngữ loại 1: Should + S + V thay cho If you require.

Câu hỏi: If the proposal ______ approved last month, construction would have started already.
A. is
B. had been
C. was
D. has been
Đáp án: B
Giải thích: Mệnh đề chính dùng would have + V3 nên mệnh đề if dùng had + V3.

Câu hỏi: We would hire more employees if our budget ______ larger.
A. is
B. will be
C. were
D. has been
Đáp án: C
Giải thích: Mệnh đề chính dùng would + V nên mệnh đề if dùng quá khứ đơn (were).

Câu hỏi: ______ the company had invested earlier, it would have gained a larger market share.
A. Unless
B. Had
C. Should
D. Were
Đáp án: B
Giải thích: Đảo ngữ loại 3: Had + S + V3 thay cho If the company had invested.', 20
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-12', id, 'toeic', 'grammar', 'Từ hạn định và lượng từ: many, much, each, another, other', 'Quy tắc: Lượng từ và từ hạn định phải khớp với danh từ đi sau nó: số ít, số nhiều hay không đếm được. Nhìn danh từ sau chỗ trống trước tiên.

Cấu trúc:
• many, few, a few, several, a number of, both + danh từ đếm được số nhiều
• much, little, a little, an amount of + danh từ không đếm được
• a lot of, most, all, some, any + cả danh từ đếm được số nhiều và không đếm được
• each, every, either, another + danh từ số ít đếm được
• other + danh từ số nhiều. others là đại từ (không có danh từ theo sau)
• one of the / each of the / most of the + danh từ số nhiều. most + danh từ (không có the)
• Danh từ không đếm được thường gặp: information, advice, equipment, furniture, luggage, news, feedback, research

Ví dụ:
• We received many applications but little feedback.
• Each employee has a locker.
• Another meeting is scheduled for Tuesday.
• Most of the staff attended the workshop.

Mẹo: Kiểm tra ngay danh từ sau chỗ trống: advice, information, equipment luôn không đếm được, nên loại ngay many, few, several.

Mục tiêu:
- Chọn lượng từ theo danh từ đếm được hay không đếm được
- Phân biệt another, other, others, the other
- Nhớ danh từ không đếm được thường gặp

Sai: The company received many informations.
Đúng: The company received a lot of information.

Sai: Each of employee must sign the form.
Đúng: Each employee must sign the form.

Sai: Another employees will join the team.
Đúng: Other employees will join the team.

Câu hỏi: The manager asked for ______ advice before making the decision.
A. many
B. a few
C. several
D. some
Đáp án: D
Giải thích: Advice là danh từ không đếm được nên chỉ some dùng được.

Câu hỏi: ______ employee is required to wear an ID badge.
A. All
B. Every
C. Many
D. Several
Đáp án: B
Giải thích: Danh từ số ít employee đi với every.

Câu hỏi: We have ______ openings in the accounting department.
A. little
B. much
C. a few
D. another
Đáp án: C
Giải thích: Openings là danh từ đếm được số nhiều nên dùng a few.

Câu hỏi: ______ of the staff members attended the training session.
A. Most
B. Much
C. Every
D. Another
Đáp án: A
Giải thích: Most of the + danh từ số nhiều là cấu trúc đúng.

Câu hỏi: If this proposal is rejected, we will need to find ______ solution.
A. other
B. others
C. another
D. each other
Đáp án: C
Giải thích: Another + danh từ số ít đếm được (solution).', 21
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-13', id, 'toeic', 'grammar', 'Phân từ làm tính từ: V-ing và V-ed', 'Quy tắc: V-ing mang nghĩa chủ động hoặc gây ra cảm xúc. V-ed mang nghĩa bị động hoặc cảm nhận. Chọn dạng theo mối quan hệ với danh từ mà nó bổ nghĩa.

Cấu trúc:
• V-ing (chủ động, gây ra): interesting, exciting, challenging, surprising, rising, existing, leading, remaining, growing
• V-ed (bị động, cảm nhận): interested, excited, qualified, experienced, satisfied, limited, preferred, detailed, updated
• Người cảm thấy → V-ed. Sự vật gây ra cảm xúc → V-ing
• Danh từ + V3 (bị động rút gọn): the attached file, the enclosed form, the revised schedule
• Cụm thường gặp: attached document, enclosed form, existing customers, remaining items, limited time, leading company

Ví dụ:
• Please review the attached document.
• Existing customers will receive a discount.
• The team is excited about the new project.
• The results were disappointing.

Mẹo: Hãy tự hỏi: danh từ này tự gây ra hay bị tác động? Tài liệu được đính kèm (bị tác động) thì dùng attached. Kết quả làm người ta thất vọng (gây ra) thì dùng disappointing.

Mục tiêu:
- Phân biệt tính từ V-ing (gây ra) và V-ed (bị tác động)
- Nhận ra các cụm phân từ hay gặp trong thông báo và email
- Dùng phân từ rút gọn sau danh từ

Sai: The employees were exciting about the news.
Đúng: The employees were excited about the news.

Sai: Please see the attaching file.
Đúng: Please see the attached file.

Sai: The lecture was bored.
Đúng: The lecture was boring.

Câu hỏi: Please fill out the ______ form and return it by Monday.
A. enclose
B. enclosing
C. enclosed
D. encloses
Đáp án: C
Giải thích: Form được đính kèm (bị tác động) nên dùng enclosed.

Câu hỏi: The audience was ______ by the speaker''s presentation.
A. impressing
B. impressed
C. impress
D. impressive
Đáp án: B
Giải thích: Người cảm thấy ấn tượng nên dùng V-ed. Cấu trúc be impressed by.

Câu hỏi: The ______ results of the survey surprised the researchers.
A. disappointed
B. disappoint
C. disappointing
D. disappointment
Đáp án: C
Giải thích: Kết quả gây ra sự thất vọng nên dùng disappointing.

Câu hỏi: We are looking for an ______ sales representative.
A. experience
B. experiencing
C. experienced
D. experiences
Đáp án: C
Giải thích: Experienced (có kinh nghiệm) là tính từ chỉ người.

Câu hỏi: The company''s ______ revenue has attracted new investors.
A. grow
B. growing
C. grown
D. grows
Đáp án: B
Giải thích: Revenue đang tăng (chủ động) nên dùng growing.', 22
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-14', id, 'toeic', 'grammar', 'Part 6: Từ nối giữa các câu (however, therefore, in addition...)', 'Quy tắc: Trong Part 6, từ nối đứng đầu câu thường được hỏi. Hãy đọc câu trước và câu sau, tự hỏi quan hệ giữa hai câu là bổ sung, đối lập hay nguyên nhân - kết quả, rồi chọn từ nối theo logic.

Cấu trúc:
• Bổ sung: in addition, furthermore, moreover, also
• Đối lập: however, nevertheless, on the other hand, in contrast
• Kết quả: therefore, as a result, consequently, thus
• Ví dụ, nhấn mạnh: for example, for instance, in fact, indeed
• Trình tự: first, then, afterward, finally, meanwhile
• Điều kiện ngược: otherwise (nếu không thì)
• Trạng từ nối đứng đầu câu và theo sau là dấu phẩy. Không nối hai mệnh đề chỉ bằng dấu phẩy

Ví dụ:
• Our prices are competitive. In addition, we offer free delivery.
• The first shipment was delayed. As a result, the launch was postponed.
• The software is easy to use. However, it lacks some advanced features.
• Please register now. Otherwise, you may lose your place.

Mẹo: Đừng dịch từng từ nối. Hãy tóm tắt mỗi câu bằng vài chữ rồi quyết định hai ý đó cộng thêm, trái ngược hay nhân quả.

Mục tiêu:
- Xác định quan hệ logic giữa hai câu liên tiếp
- Chọn đúng từ nối: bổ sung, đối lập, kết quả, ví dụ
- Dùng đúng dấu câu với trạng từ nối

Sai: The report was late, however the client accepted it.
Đúng: The report was late. However, the client accepted it.

Sai: Our service is fast. However, it is also affordable.
Đúng: Our service is fast. In addition, it is affordable.

Sai: The shop was closed. However, we went home.
Đúng: The shop was closed. Therefore, we went home.

Câu hỏi: The new phone has an excellent camera. ______, its battery life is short.
A. In addition
B. For example
C. However
D. Therefore
Đáp án: C
Giải thích: Hai câu nói về ưu điểm rồi nhược điểm nên quan hệ là đối lập.

Câu hỏi: The road was closed for repairs. ______, the delivery arrived two hours late.
A. Otherwise
B. As a result
C. In contrast
D. For instance
Đáp án: B
Giải thích: Đường bị đóng là nguyên nhân khiến hàng đến muộn nên dùng as a result.

Câu hỏi: Several departments have reduced costs. ______, the marketing team cut expenses by 15 percent.
A. For instance
B. However
C. Otherwise
D. Meanwhile
Đáp án: A
Giải thích: Câu sau nêu một ví dụ cụ thể cho câu trước.

Câu hỏi: Please confirm your attendance by Friday. ______, we will give your seat to another guest.
A. Moreover
B. Otherwise
C. Therefore
D. Similarly
Đáp án: B
Giải thích: Câu sau nêu hậu quả nếu không làm theo yêu cầu, nên dùng otherwise.

Câu hỏi: The training program is free for all employees. ______, participants will receive a certificate.
A. However
B. Instead
C. In addition
D. Nevertheless
Đáp án: C
Giải thích: Câu sau bổ sung thêm một lợi ích nên dùng in addition.', 23
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-p56-15', id, 'toeic', 'grammar', 'Part 6: Chọn câu điền vào chỗ trống và dấu hiệu liên kết', 'Quy tắc: Dạng điền câu trong Part 6 kiểm tra khả năng hiểu mạch văn bản. Đáp án đúng luôn có ít nhất một manh mối cụ thể nối với câu trước hoặc câu sau, không chỉ đúng chủ đề.

Cấu trúc:
• Bước 1: xác định loại văn bản và mục đích (thông báo, email, memo, quảng cáo, bài báo)
• Bước 2: đọc câu ngay trước và ngay sau chỗ trống để nắm chủ đề, thời gian, người nói
• Bước 3: tìm manh mối: đại từ (this, these, they, it) cần danh từ đã được nhắc; từ nối; số thứ tự; mốc thời gian
• Bước 4: loại đáp án lạc đề, lặp lại thông tin có sẵn hoặc mâu thuẫn về thì và thời gian
• Khuôn mẫu thường gặp: câu mở (mục đích) → chi tiết → yêu cầu hành động → câu kết (cảm ơn hoặc thông tin liên hệ)

Ví dụ:
• Câu trước: "We will update our payroll system next month." Câu điền hợp lý: "As a result, employees will receive pay slips online."
• Câu sau: "This change will take effect on March 1." Câu trước phải nhắc đến một sự thay đổi.

Mẹo: Đáp án đúng gần như luôn "ăn khớp" bằng một manh mối cụ thể (this change, as a result, the original date). Nếu một đáp án chỉ cùng chủ đề chung chung thì thường là bẫy.

Mục tiêu:
- Áp dụng quy trình 4 bước cho dạng điền câu
- Tìm manh mối liên kết: đại từ, từ nối, thời gian, thứ tự
- Loại đáp án đúng chủ đề nhưng không có liên kết trực tiếp

Sai: Chọn câu chỉ vì cùng chủ đề với đoạn văn.
Đúng: Chọn câu có manh mối nối trực tiếp với câu trước hoặc sau (đại từ, từ nối, thời gian).

Sai: Đọc dịch toàn bộ đoạn văn trước khi trả lời.
Đúng: Đọc câu trước và câu sau chỗ trống trước để tiết kiệm thời gian.

Câu hỏi: Our office will move to a new building on June 1. [ ______ ] Please pack your personal items by May 30.
A. The new building has a large parking area.
B. Employees are asked to prepare for the move in advance.
C. Our company was founded in 1998.
D. The cafeteria serves lunch daily.
Đáp án: B
Giải thích: Câu điền nối chuyển văn phòng với yêu cầu chuẩn bị, rồi câu sau đưa ra việc cụ thể là đóng gói đồ.

Câu hỏi: The annual training seminar has been rescheduled. [ ______ ] It will now take place on October 12 at the main hall.
A. The original date conflicts with a public holiday.
B. Our team produces 300 units each day.
C. All visitors must sign in at the front desk.
D. Parking is available on the second floor.
Đáp án: A
Giải thích: Câu điền giải thích lý do đổi lịch, rồi câu sau (now) đưa ra ngày mới.

Câu hỏi: Thank you for purchasing the Aroma X200 coffee maker. [ ______ ] To activate this warranty, please register your product online.
A. The Aroma X200 was first designed in 2015.
B. Coffee beans should be stored in a cool place.
C. Our factory is located near the harbor.
D. Your new machine comes with a two-year limited warranty.
Đáp án: D
Giải thích: Câu sau nhắc this warranty nên câu điền phải giới thiệu bảo hành trước đó.

Câu hỏi: Mr. Yamada joined our firm as an accountant in 2012. [ ______ ] He will assume his new role as finance director on January 1.
A. The finance department is on the fourth floor.
B. Accountants must pass a licensing exam.
C. Since then, he has taken on increasing responsibility within the department.
D. Several managers will attend the party.
Đáp án: C
Giải thích: Since then nối thời điểm gia nhập năm 2012 với vị trí mới, tạo mạch thời gian liền mạch.

Câu hỏi: Registration for the workshop closes on Friday. [ ______ ] Late applications cannot be accepted.
A. The workshop room has a projector.
B. Lunch will be provided for all participants.
C. Many participants come from other cities.
D. For this reason, interested staff should sign up as soon as possible.
Đáp án: D
Giải thích: Câu điền đưa ra lời khuyên dựa trên hạn đăng ký, nối logic với câu sau về đơn nộp muộn.', 24
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
