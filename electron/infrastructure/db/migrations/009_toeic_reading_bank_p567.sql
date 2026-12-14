-- 009_toeic_reading_bank_p567.sql: Ngân hàng đề chuẩn TOEIC Reading ETS (chỉ hỗ trợ Part 5, Part 6, Part 7)
-- 3 đề chuẩn ETS x 100 câu/đề = 300 câu (mỗi đề: 30 Part 5 + 16 Part 6 [4x4] + 54 Part 7 [10 single + 2 double + 3 triple], 75 phút)

DELETE FROM passages WHERE id LIKE 'pas-toeic-rset%';
DELETE FROM questions WHERE id LIKE 'q-toeic-rset%';

-- === Đề 01: Kinh doanh & Vận hành (Chuẩn ETS 100 câu) ===
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q101', id, 'toeic', 'part5', NULL, 'All department heads are required to submit their monthly budget proposals _______ Friday at 5:00 P.M.', '[{"key":"A","text":"by"},{"key":"B","text":"until"},{"key":"C","text":"since"},{"key":"D","text":"among"}]', 'A', '"by + mốc thời gian" diễn tả hạn chót (chậm nhất là 5 giờ chiều thứ Sáu).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q102', id, 'toeic', 'part5', NULL, 'Ms. Tanaka was promoted to Senior Operations Manager because of her _______ leadership during the office relocation.', '[{"key":"A","text":"exception"},{"key":"B","text":"exceptional"},{"key":"C","text":"exceptionally"},{"key":"D","text":"except"}]', 'B', 'Trước danh từ "leadership" cần tính từ "exceptional" (xuất sắc).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q103', id, 'toeic', 'part5', NULL, 'The new document management software will _______ employees to locate archived contracts within seconds.', '[{"key":"A","text":"enable"},{"key":"B","text":"enabling"},{"key":"C","text":"enabled"},{"key":"D","text":"enables"}]', 'A', 'Sau trợ động từ "will" dùng động từ nguyên mẫu "enable".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q104', id, 'toeic', 'part5', NULL, 'Please ensure that the conference room is left tidy _______ another team has reserved it for the afternoon.', '[{"key":"A","text":"even though"},{"key":"B","text":"because"},{"key":"C","text":"despite"},{"key":"D","text":"therefore"}]', 'B', 'Liên từ "because" nối hai mệnh đề chỉ nguyên nhân.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q105', id, 'toeic', 'part5', NULL, 'Mr. Alvarez asked _______ to review the updated travel reimbursement policy before the staff briefing.', '[{"key":"A","text":"we"},{"key":"B","text":"our"},{"key":"C","text":"us"},{"key":"D","text":"ourselves"}]', 'C', 'Sau động từ "asked" cần đại từ tân ngữ "us".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q106', id, 'toeic', 'part5', NULL, 'The photocopier on the fourth floor is _______ out of service while technicians replace the paper feeder.', '[{"key":"A","text":"temporarily"},{"key":"B","text":"temporary"},{"key":"C","text":"temporariness"},{"key":"D","text":"more temporary"}]', 'A', 'Bổ nghĩa cho cụm "out of service" cần trạng từ "temporarily".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q107', id, 'toeic', 'part5', NULL, 'If the courier _______ before noon, please have the receptionist sign for the confidential parcel.', '[{"key":"A","text":"arrives"},{"key":"B","text":"arrived"},{"key":"C","text":"will arrive"},{"key":"D","text":"had arrived"}]', 'A', 'Câu điều kiện loại 1: mệnh đề If chia hiện tại đơn "arrives".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q108', id, 'toeic', 'part5', NULL, 'Employees seeking _______ for office supplies must attach the original itemized receipt to the claim form.', '[{"key":"A","text":"reimbursement"},{"key":"B","text":"attendance"},{"key":"C","text":"appointment"},{"key":"D","text":"permission"}]', 'A', '"reimbursement" (sự hoàn trả tiền) phù hợp ngữ cảnh nộp hóa đơn.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q109', id, 'toeic', 'part5', NULL, 'The board of directors will meet tomorrow to _______ the proposed merger with Pacific Logistics.', '[{"key":"A","text":"discuss"},{"key":"B","text":"discussion"},{"key":"C","text":"discussed"},{"key":"D","text":"discussing"}]', 'A', 'Sau "to" (chỉ mục đích) dùng động từ nguyên mẫu "discuss".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q110', id, 'toeic', 'part5', NULL, '_______ the heavy rain, all outdoor booths at the trade fair remained open until 6:00 P.M.', '[{"key":"A","text":"Despite"},{"key":"B","text":"Although"},{"key":"C","text":"Because"},{"key":"D","text":"Unless"}]', 'A', 'Trước cụm danh từ "the heavy rain" dùng giới từ "Despite".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q111', id, 'toeic', 'part5', NULL, 'Our customer service team responds to all online inquiries _______ twenty-four hours.', '[{"key":"A","text":"within"},{"key":"B","text":"during"},{"key":"C","text":"among"},{"key":"D","text":"between"}]', 'A', '"within twenty-four hours" (trong vòng 24 giờ).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q112', id, 'toeic', 'part5', NULL, 'The renovated auditorium is _______ enough to accommodate over four hundred conference attendees.', '[{"key":"A","text":"spacious"},{"key":"B","text":"space"},{"key":"C","text":"spaciously"},{"key":"D","text":"spaciousness"}]', 'A', 'Cấu trúc "be + adj + enough": dùng tính từ "spacious" (rộng rãi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q113', id, 'toeic', 'part5', NULL, 'Ms. Kwon _______ with the client in Singapore when the revised contract arrived by courier.', '[{"key":"A","text":"was meeting"},{"key":"B","text":"meets"},{"key":"C","text":"will meet"},{"key":"D","text":"has met"}]', 'A', 'Hành động đang diễn ra trong quá khứ ("was meeting") thì có hành động khác xen vào ("arrived").', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q114', id, 'toeic', 'part5', NULL, 'Neither the regional director nor the branch managers _______ able to attend Thursday’s workshop.', '[{"key":"A","text":"is"},{"key":"B","text":"are"},{"key":"C","text":"was"},{"key":"D","text":"has been"}]', 'B', '"Neither A nor B": động từ chia theo B ("the branch managers" - số nhiều) -> "are".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q115', id, 'toeic', 'part5', NULL, 'To improve workplace _______, the company installed ergonomic desks and adjustable lighting.', '[{"key":"A","text":"productive"},{"key":"B","text":"productively"},{"key":"C","text":"productivity"},{"key":"D","text":"produce"}]', 'C', 'Cụm danh từ "workplace productivity" (năng suất làm việc).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q116', id, 'toeic', 'part5', NULL, 'Passengers should keep their boarding passes _______ until they have cleared customs.', '[{"key":"A","text":"accessible"},{"key":"B","text":"access"},{"key":"C","text":"accessibly"},{"key":"D","text":"accessibility"}]', 'A', 'Cấu trúc "keep + O + adj": "accessible".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q117', id, 'toeic', 'part5', NULL, 'The marketing report was _______ detailed than the preliminary draft submitted last week.', '[{"key":"A","text":"much more"},{"key":"B","text":"very"},{"key":"C","text":"so"},{"key":"D","text":"too"}]', 'A', 'Nhấn mạnh so sánh hơn "more detailed" dùng "much more".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q118', id, 'toeic', 'part5', NULL, 'All visitors must present a valid photo ID _______ entering the research facility.', '[{"key":"A","text":"before"},{"key":"B","text":"since"},{"key":"C","text":"unless"},{"key":"D","text":"until"}]', 'A', '"before + V-ing" (trước khi vào cơ sở nghiên cứu).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q119', id, 'toeic', 'part5', NULL, 'The new accounting software operates _______ than the legacy system it replaced.', '[{"key":"A","text":"reliably"},{"key":"B","text":"more reliably"},{"key":"C","text":"most reliably"},{"key":"D","text":"reliable"}]', 'B', 'So sánh hơn với động từ thường "operates" + "than" -> "more reliably".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q120', id, 'toeic', 'part5', NULL, 'Dr. Patel’s keynote speech _______ at 9:00 A.M. sharp in the Grand Ballroom.', '[{"key":"A","text":"begins"},{"key":"B","text":"beginning"},{"key":"C","text":"to begin"},{"key":"D","text":"begun"}]', 'A', 'Lịch trình cố định chia hiện tại đơn "begins".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q121', id, 'toeic', 'part5', NULL, 'We apologize for any _______ caused by the temporary closure of the main parking garage.', '[{"key":"A","text":"inconvenience"},{"key":"B","text":"inconvenient"},{"key":"C","text":"inconveniently"},{"key":"D","text":"inconveniences"}]', 'A', 'Sau "any" trong câu xin lỗi chuẩn dùng danh từ không đếm được "inconvenience".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q122', id, 'toeic', 'part5', NULL, 'The warehouse supervisor ordered additional packing tape _______ supplies were running low.', '[{"key":"A","text":"because"},{"key":"B","text":"despite"},{"key":"C","text":"so that"},{"key":"D","text":"whereas"}]', 'A', 'Liên từ "because" chỉ lý do.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q123', id, 'toeic', 'part5', NULL, 'Every member of the sales team is responsible for _______ own quarterly travel expenses.', '[{"key":"A","text":"his or her"},{"key":"B","text":"they"},{"key":"C","text":"them"},{"key":"D","text":"theirs"}]', 'A', '"Every member" là danh từ số ít nên dùng tính từ sở hữu "his or her".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q124', id, 'toeic', 'part5', NULL, 'The newly launched mobile app has received _______ reviews from beta testers.', '[{"key":"A","text":"favorable"},{"key":"B","text":"favorably"},{"key":"C","text":"favor"},{"key":"D","text":"favorite"}]', 'A', 'Trước danh từ "reviews" cần tính từ "favorable" (tích cực/thuận lợi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q125', id, 'toeic', 'part5', NULL, 'Mr. Henderson decided to _______ his retirement by six months to oversee the system transition.', '[{"key":"A","text":"postpone"},{"key":"B","text":"cancel"},{"key":"C","text":"attend"},{"key":"D","text":"submit"}]', 'A', '"postpone his retirement" (hoãn nghỉ hưu) hợp ngữ cảnh.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q126', id, 'toeic', 'part5', NULL, 'Tickets for the annual charity gala may be purchased online _______ at the box office.', '[{"key":"A","text":"or"},{"key":"B","text":"but"},{"key":"C","text":"nor"},{"key":"D","text":"yet"}]', 'A', 'Liên từ "or" (hoặc) nối hai địa điểm mua vé.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q127', id, 'toeic', 'part5', NULL, '_______ you have any questions about the benefits package, please contact Human Resources.', '[{"key":"A","text":"Should"},{"key":"B","text":"Were"},{"key":"C","text":"Had"},{"key":"D","text":"Did"}]', 'A', 'Đảo ngữ câu điều kiện loại 1: "Should you have..." = "If you have...".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q128', id, 'toeic', 'part5', NULL, 'The laboratory technicians followed the safety checklist _______ to avoid contamination.', '[{"key":"A","text":"strict"},{"key":"B","text":"strictly"},{"key":"C","text":"strictness"},{"key":"D","text":"stricter"}]', 'B', 'Bổ nghĩa cho động từ "followed" cần trạng từ "strictly".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q129', id, 'toeic', 'part5', NULL, 'Our company has established a strong _______ for delivering projects ahead of schedule.', '[{"key":"A","text":"reputation"},{"key":"B","text":"reputable"},{"key":"C","text":"repute"},{"key":"D","text":"reputedly"}]', 'A', 'Sau tính từ "strong" cần danh từ "reputation" (danh tiếng).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q130', id, 'toeic', 'part5', NULL, 'Once the final inspection is complete, the contractor will _______ the keys to the building manager.', '[{"key":"A","text":"hand over"},{"key":"B","text":"turn off"},{"key":"C","text":"look up"},{"key":"D","text":"put away"}]', 'A', '"hand over the keys" (bàn giao chìa khóa) hợp nghĩa.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p6-1', id, 'toeic', 'part6', 'Part 6 — Passage 1: Internal Memo (Visitor Policy)', 'To: All Administrative Staff
From: David Chen, Office Director
Subject: Updated Visitor Sign-In Procedure

Effective Monday, October 12, all external visitors must register at the main reception desk upon arrival. Receptionists will issue a temporary badge that must be worn [1] _______ the visitor is inside the building.

Previously, guests could wait in the second-floor lounge without a badge. [2] _______, our updated security guidelines require every guest to be escorted by a staff member to their meeting room.

Please inform your clients of this change in advance so that [3] _______ can bring a valid photo ID. Thank you for your [4] _______ in keeping our workplace safe.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q131', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-1', 'Blank [1]', '[{"key":"A","text":"while"},{"key":"B","text":"during"},{"key":"C","text":"until"},{"key":"D","text":"since"}]', 'A', 'Trước mệnh đề dùng liên từ "while" (trong khi).', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q132', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-1', 'Blank [2]', '[{"key":"A","text":"However, that practice is no longer permitted."},{"key":"B","text":"The lounge was recently painted last month."},{"key":"C","text":"Lunch will be served in the cafeteria at noon."},{"key":"D","text":"All computers have been upgraded."}]', 'A', 'Câu chuyển ý đối lập giữa quy định cũ và quy định mới.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q133', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-1', 'Blank [3]', '[{"key":"A","text":"they"},{"key":"B","text":"them"},{"key":"C","text":"their"},{"key":"D","text":"theirs"}]', 'A', 'Đại từ chủ ngữ "they" thay cho "your clients".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q134', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-1', 'Blank [4]', '[{"key":"A","text":"cooperation"},{"key":"B","text":"cooperate"},{"key":"C","text":"cooperative"},{"key":"D","text":"cooperatively"}]', 'A', 'Sau "your" cần danh từ "cooperation".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p6-2', id, 'toeic', 'part6', 'Part 6 — Passage 2: Client Email (Billing Update)', 'Dear Valued Client,

Sterling Financial Services will transition to a paperless billing system starting next month. Beginning April 1, all monthly statements will be delivered [1] _______ to your registered email address.

This change will help reduce paper waste and allow you to access your payment history anytime. [2] _______.

To ensure uninterrupted delivery, please log in to your account and confirm that your contact details are [3] _______. Clients who still prefer paper statements may opt out by [4] _______ our customer care desk.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q135', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-2', 'Blank [1]', '[{"key":"A","text":"electronically"},{"key":"B","text":"electronic"},{"key":"C","text":"electronics"},{"key":"D","text":"electrify"}]', 'A', 'Bổ nghĩa cho "delivered" cần trạng từ "electronically".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q136', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-2', 'Blank [2]', '[{"key":"A","text":"In addition, statements will be available three days earlier than before."},{"key":"B","text":"Our downtown branch is closed on national holidays."},{"key":"C","text":"Please bring two forms of ID to open an account."},{"key":"D","text":"Interest rates vary by region."}]', 'A', 'Bổ sung thêm lợi ích của hóa đơn điện tử.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q137', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-2', 'Blank [3]', '[{"key":"A","text":"accurate"},{"key":"B","text":"accurately"},{"key":"C","text":"accuracy"},{"key":"D","text":"inaccuracy"}]', 'A', 'Sau "are" cần tính từ "accurate".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q138', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-2', 'Blank [4]', '[{"key":"A","text":"notifying"},{"key":"B","text":"notify"},{"key":"C","text":"notification"},{"key":"D","text":"notified"}]', 'A', 'Sau giới từ "by" dùng V-ing "notifying".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p6-3', id, 'toeic', 'part6', 'Part 6 — Passage 3: Notice (IT Server Migration)', 'To: All Staff
From: IT Department
Subject: Mandatory Email Server Migration

This Sunday from 1:00 A.M. to 5:00 A.M., the IT team will migrate our corporate email system to a faster cloud server. During this maintenance window, email access will be [1] _______ unavailable.

[2] _______. Any messages sent to your address during those four hours will be queued and delivered automatically once the migration finishes.

On Monday morning, you may be prompted to enter your network password again on your mobile device. If you encounter any synchronization issues, please [3] _______ your phone first before calling the Help Desk. We appreciate your [4] _______ as we modernize our infrastructure.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q139', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-3', 'Blank [1]', '[{"key":"A","text":"temporarily"},{"key":"B","text":"temporary"},{"key":"C","text":"temporize"},{"key":"D","text":"temporariness"}]', 'A', 'Trước tính từ "unavailable" cần trạng từ "temporarily".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q140', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-3', 'Blank [2]', '[{"key":"A","text":"However, no incoming emails will be lost."},{"key":"B","text":"Please order lunch boxes before 10:00 A.M."},{"key":"C","text":"The sales conference will take place in Madrid."},{"key":"D","text":"New desks have been installed."}]', 'A', 'Câu sau giải thích email sẽ được xếp hàng và gửi lại tự động.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q141', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-3', 'Blank [3]', '[{"key":"A","text":"restart"},{"key":"B","text":"restarting"},{"key":"C","text":"restarted"},{"key":"D","text":"restarts"}]', 'A', 'Câu mệnh lệnh sau "please" dùng động từ nguyên mẫu "restart".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q142', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-3', 'Blank [4]', '[{"key":"A","text":"patience"},{"key":"B","text":"patient"},{"key":"C","text":"patiently"},{"key":"D","text":"patients"}]', 'A', 'Sau "your" cần danh từ "patience".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p6-4', id, 'toeic', 'part6', 'Part 6 — Passage 4: Newsletter (Seasonal Sale)', 'Dear Loyalty Member,

GreenLeaf Home Goods is celebrating summer with our biggest clearance event of the year! From June 15 to June 21, enjoy up to 40% off all patio furniture, outdoor lighting, and garden tools.

As a Gold Loyalty Member, you are invited to shop our exclusive [1] _______ sale one day early on June 14. [2] _______.

Simply enter the promo code SUMMERGOLD at checkout when ordering online, or show this email at any retail [3] _______. Don’t wait too long—popular items are expected to sell [4] _______ quickly!'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q143', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-4', 'Blank [1]', '[{"key":"A","text":"preview"},{"key":"B","text":"previously"},{"key":"C","text":"previewed"},{"key":"D","text":"previewing"}]', 'A', 'Cụm danh từ "preview sale" (đợt bán mua sớm).', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q144', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-4', 'Blank [2]', '[{"key":"A","text":"Plus, all orders over $75 qualify for free home delivery."},{"key":"B","text":"Our warehouse is near the train station."},{"key":"C","text":"Please return your signed contract by Friday."},{"key":"D","text":"The elevators will be closed on Sunday."}]', 'A', 'Bổ sung ưu đãi giao hàng miễn phí cho thành viên.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q145', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-4', 'Blank [3]', '[{"key":"A","text":"location"},{"key":"B","text":"locate"},{"key":"C","text":"located"},{"key":"D","text":"locating"}]', 'A', 'Sau "retail" cần danh từ "location".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q146', id, 'toeic', 'part6', 'pas-toeic-rset01-p6-4', 'Blank [4]', '[{"key":"A","text":"out"},{"key":"B","text":"in"},{"key":"C","text":"up"},{"key":"D","text":"off"}]', 'A', 'Cụm động từ "sell out" (bán hết sạch).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-01', id, 'toeic', 'part7', 'Part 7 — Single 1: Text Message', 'Maya (10:12 A.M.): Hi Leo, I''m still stuck in traffic on Route 9. Can you start the 10:30 client call without me?
Leo (10:14 A.M.): Sure, no problem. Do you want me to share the Q3 pricing slides?
Maya (10:15 A.M.): Yes, please! The updated deck is in the shared folder named "Apex_Final". I should be at the office by 10:45.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q147', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-01', 'Why does Maya ask Leo to start the call?', '[{"key":"A","text":"She is delayed in traffic."},{"key":"B","text":"She is at another client site."},{"key":"C","text":"Her computer is updating."},{"key":"D","text":"She forgot the meeting time."}]', 'A', 'Maya nhắn: "I''m still stuck in traffic on Route 9."', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q148', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-01', 'What will Leo likely do at 10:30 A.M.?', '[{"key":"A","text":"Reschedule the call for 10:45"},{"key":"B","text":"Present slides from the Apex_Final folder"},{"key":"C","text":"Meet Maya in the lobby"},{"key":"D","text":"Send an email to Route 9"}]', 'B', 'Maya đồng ý để Leo chia sẻ file trong thư mục "Apex_Final".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-02', id, 'toeic', 'part7', 'Part 7 — Single 2: Coupon', 'BREW & BEAN COFFEE HOUSE
20% OFF ANY SPECIALTY DRINK & PASTRY COMBO
Valid Monday–Thursday, 2:00 P.M. – 5:00 P.M. only.
Present this voucher at checkout (in-store only; excludes mobile app orders). Expires November 30.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q149', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-02', 'When can customers use this voucher?', '[{"key":"A","text":"On Friday mornings"},{"key":"B","text":"On Tuesday at 3:00 P.M."},{"key":"C","text":"On Saturday afternoons"},{"key":"D","text":"Anytime on mobile orders"}]', 'B', 'Áp dụng thứ Hai–thứ Năm, 2:00–5:00 P.M.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q150', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-02', 'What is NOT covered by the voucher?', '[{"key":"A","text":"Specialty drinks"},{"key":"B","text":"Pastries"},{"key":"C","text":"Orders placed through the mobile app"},{"key":"D","text":"In-store purchases"}]', 'C', 'Ghi chú nêu rõ: "excludes mobile app orders".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-03', id, 'toeic', 'part7', 'Part 7 — Single 3: Office Notice', 'CAFETERIA MENU UPDATE
Starting Monday, the third-floor cafeteria will extend hot lunch service until 2:30 P.M. Grab-and-go salads and sandwiches remain available until 4:00 P.M. Please remember to return all reusable trays to the collection rack near the exit.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q151', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-03', 'Until what time will hot lunch be served?', '[{"key":"A","text":"1:30 P.M."},{"key":"B","text":"2:00 P.M."},{"key":"C","text":"2:30 P.M."},{"key":"D","text":"4:00 P.M."}]', 'C', 'Thông báo ghi: "extend hot lunch service until 2:30 P.M."', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q152', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-03', 'What are employees asked to do after eating?', '[{"key":"A","text":"Wash their own utensils"},{"key":"B","text":"Place reusable trays on the collection rack"},{"key":"C","text":"Pay at the second-floor desk"},{"key":"D","text":"Reserve tables in advance"}]', 'B', 'Câu cuối: "return all reusable trays to the collection rack near the exit."', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-04', id, 'toeic', 'part7', 'Part 7 — Single 4: Shipping Alert', 'PARCEL DELIVERY NOTICE
Order #4419 could not be left at your front door because a signature is required. Our driver will attempt redelivery tomorrow between 1:00 P.M. and 4:00 P.M. To authorize drop-off without a signature, visit fastship.co/4419 before 8:00 A.M. tomorrow.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q153', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-04', 'Why was Order #4419 not delivered?', '[{"key":"A","text":"The address was incomplete."},{"key":"B","text":"Nobody was available to sign for it."},{"key":"C","text":"The parcel was damaged."},{"key":"D","text":"The recipient canceled the order."}]', 'B', 'Do đơn hàng yêu cầu chữ ký ("a signature is required").', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q154', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-04', 'How can the recipient allow delivery without a signature?', '[{"key":"A","text":"Call the driver directly"},{"key":"B","text":"Submit authorization online before 8:00 A.M."},{"key":"C","text":"Pick it up at the post office"},{"key":"D","text":"Leave a note on the mailbox"}]', 'B', 'Hướng dẫn truy cập fastship.co/4419 trước 8:00 sáng ngày mai.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-05', id, 'toeic', 'part7', 'Part 7 — Single 5: Building Maintenance Notice', 'NOTICE TO ALL TENANTS
Westside Office Tower will undergo scheduled electrical maintenance on Saturday, November 7, from 8:00 A.M. to 2:00 P.M. Power to all elevators and lighting systems on floors 5 through 12 will be shut off.
Tenants needing to work over the weekend may use the second-floor coworking lounge, which runs on a backup generator. Please save all files and shut down desktop computers before leaving Friday evening.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q155', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-05', 'What is the purpose of the notice?', '[{"key":"A","text":"To announce a planned power shutoff"},{"key":"B","text":"To advertise a new coworking lounge"},{"key":"C","text":"To introduce new security staff"},{"key":"D","text":"To reschedule a Friday meeting"}]', 'A', 'Thông báo bảo trì điện và ngắt điện vào thứ Bảy.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q156', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-05', 'Which floors will lose power?', '[{"key":"A","text":"Floors 1–4"},{"key":"B","text":"Floors 2–5"},{"key":"C","text":"Floors 5–12"},{"key":"D","text":"All floors"}]', 'C', 'Ghi rõ "floors 5 through 12 will be shut off."', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q157', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-05', 'What are tenants advised to do on Friday evening?', '[{"key":"A","text":"Lock the second-floor lounge"},{"key":"B","text":"Turn off desktop computers"},{"key":"C","text":"Move desks to the lobby"},{"key":"D","text":"Call the maintenance desk"}]', 'B', 'Yêu cầu lưu file và tắt máy tính để bàn trước khi về vào tối thứ Sáu.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-06', id, 'toeic', 'part7', 'Part 7 — Single 6: Cybersecurity Alert', 'CYBERSECURITY REMINDER
Several staff received suspicious emails claiming to be from Payroll asking them to verify bank account details via an external link. Our Payroll Department NEVER requests banking updates through external links.
Do not click any links or download attachments. Forward the message immediately to security@novatech.com and delete it from your inbox.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q158', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-06', 'What is this reminder mainly about?', '[{"key":"A","text":"A new payroll system"},{"key":"B","text":"Fraudulent emails targeting staff"},{"key":"C","text":"Updating bank accounts"},{"key":"D","text":"A mandatory IT workshop"}]', 'B', 'Cảnh báo về email giả mạo bộ phận Payroll.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q159', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-06', 'What does Payroll never do?', '[{"key":"A","text":"Send pay stubs by email"},{"key":"B","text":"Request bank updates via external links"},{"key":"C","text":"Answer emails on Fridays"},{"key":"D","text":"Use the @novatech.com domain"}]', 'B', 'Payroll không bao giờ yêu cầu cập nhật ngân hàng qua link ngoài.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q160', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-06', 'What should an employee do upon receiving such an email?', '[{"key":"A","text":"Reply to the sender"},{"key":"B","text":"Forward it to the security team and delete it"},{"key":"C","text":"Open the attachment"},{"key":"D","text":"Call their bank"}]', 'B', 'Chuyển tiếp tới security@novatech.com rồi xóa khỏi hộp thư.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-07', id, 'toeic', 'part7', 'Part 7 — Single 7: Press Release', 'SOLARIS AUDIO UNVEILS WIRELESS STUDIO HEADPHONES
SEATTLE — Solaris Audio announced the StudioAir Pro, a lightweight wireless headphone model designed for commuters and remote professionals. Featuring active noise cancellation and a 36-hour battery life, it charges via USB-C and reaches 50% capacity in 15 minutes.
Available in matte black and silver starting October 5 at $229 through major electronics stores and solarisaudio.com.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q161', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-07', 'Who is the StudioAir Pro designed for?', '[{"key":"A","text":"Concert musicians"},{"key":"B","text":"Commuters and remote professionals"},{"key":"C","text":"Game developers"},{"key":"D","text":"Fitness trainers"}]', 'B', 'Ghi rõ: "designed for commuters and remote professionals."', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q162', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-07', 'Which feature is mentioned?', '[{"key":"A","text":"Waterproof casing"},{"key":"B","text":"36-hour battery life"},{"key":"C","text":"Voice translation"},{"key":"D","text":"Solar charging"}]', 'B', 'Nêu tính năng chống ồn chủ động và pin 36 giờ.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q163', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-07', 'What is the retail price?', '[{"key":"A","text":"$150"},{"key":"B","text":"$199"},{"key":"C","text":"$229"},{"key":"D","text":"$299"}]', 'C', 'Giá bán lẻ là $229.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-08', id, 'toeic', 'part7', 'Part 7 — Single 8: Job Posting', 'CAREER OPPORTUNITY: CUSTOMER SUPPORT LEAD
BrightPath Software — Austin, TX (Hybrid: 3 days in office, 2 days remote)

BrightPath Software seeks an experienced Customer Support Lead to oversee our 12-person client care team. Duties include training new representatives, monitoring ticket resolution times, and handling escalated inquiries.

Qualifications:
• Bachelor''s degree in Business, Communications, or related field
• At least 3 years of customer service experience, including 1 year in a supervisory role
• Proficiency in CRM software (Zendesk or Salesforce preferred)

Apply at careers.brightpath.io by August 25.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q164', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-08', 'What is a key responsibility of this role?', '[{"key":"A","text":"Developing software features"},{"key":"B","text":"Training and supervising support staff"},{"key":"C","text":"Managing social media ads"},{"key":"D","text":"Conducting financial audits"}]', 'B', 'Nhiệm vụ gồm đào tạo nhân viên mới và giám sát đội 12 người.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q165', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-08', 'What work schedule is offered?', '[{"key":"A","text":"Fully remote"},{"key":"B","text":"Part-time evenings"},{"key":"C","text":"Hybrid (office and remote)"},{"key":"D","text":"Weekend shifts"}]', 'C', 'Ghi rõ "Hybrid: 3 days in office, 2 days remote".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q166', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-08', 'How much supervisory experience is required?', '[{"key":"A","text":"None"},{"key":"B","text":"At least 1 year"},{"key":"C","text":"At least 3 years"},{"key":"D","text":"At least 5 years"}]', 'B', 'Yêu cầu tối thiểu 3 năm CSKH, trong đó có 1 năm ở vai trò quản lý/giám sát.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q167', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-08', 'How should candidates apply?', '[{"key":"A","text":"By emailing the Austin office"},{"key":"B","text":"By calling the HR director"},{"key":"C","text":"Through the company’s careers website"},{"key":"D","text":"In person before August 25"}]', 'C', 'Nộp hồ sơ tại careers.brightpath.io.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-09', id, 'toeic', 'part7', 'Part 7 — Single 9: Financial Report', 'CRESTVIEW RETAIL GROUP — Q3 FINANCIAL HIGHLIGHTS

Crestview Retail Group reported third-quarter revenue of $48.5 million, a 9% increase compared to the same period last year. Online sales accounted for 42% of total revenue, up from 34% last year.

Although logistics costs rose by 5% due to higher fuel surcharges, overall net profit improved thanks to automated warehouse sorting systems installed in June. Management expects fourth-quarter sales to exceed $55 million during the holiday season.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q168', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-09', 'How did Q3 revenue compare to the previous year?', '[{"key":"A","text":"It fell by 5%."},{"key":"B","text":"It grew by 9%."},{"key":"C","text":"It stayed flat."},{"key":"D","text":"It doubled."}]', 'B', 'Tăng 9% so với cùng kỳ năm ngoái.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q169', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-09', 'What share of Q3 revenue came from online sales?', '[{"key":"A","text":"9%"},{"key":"B","text":"34%"},{"key":"C","text":"42%"},{"key":"D","text":"55%"}]', 'C', 'Doanh số trực tuyến chiếm 42% tổng doanh thu.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q170', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-09', 'What helped net profit improve despite higher logistics costs?', '[{"key":"A","text":"Closing retail stores"},{"key":"B","text":"Automated warehouse sorting systems"},{"key":"C","text":"Cutting ad budgets"},{"key":"D","text":"Raising shipping fees"}]', 'B', 'Nhờ hệ thống phân loại kho tự động lắp đặt vào tháng Sáu.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q171', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-09', 'What is projected for Q4?', '[{"key":"A","text":"Lower fuel surcharges"},{"key":"B","text":"Sales exceeding $55 million"},{"key":"C","text":"A 34% drop in online orders"},{"key":"D","text":"Opening 5 new warehouses"}]', 'B', 'Ban lãnh đạo kỳ vọng doanh số Q4 vượt 55 triệu USD.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-10', id, 'toeic', 'part7', 'Part 7 — Single 10: Rail Advisory', 'PACIFIC COAST RAIL — SCHEDULE UPDATE

Due to track upgrades between Oceanview Station and Bay City, Express Train #408 will depart 20 minutes later than usual on Sunday, July 14. The adjusted departure time from Oceanview Station is 9:20 A.M.

Passengers holding tickets for Train #408 do not need to exchange them. Those preferring an earlier departure may board Train #404 at 8:15 A.M. at no extra charge by showing their original ticket to the conductor. Complimentary coffee will be served on both trains.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q172', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-10', 'Why is Train #408 delayed on July 14?', '[{"key":"A","text":"Severe weather"},{"key":"B","text":"Track upgrade work"},{"key":"C","text":"Conductor shortage"},{"key":"D","text":"A local festival"}]', 'B', 'Do nâng cấp đường ray giữa Oceanview Station và Bay City.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q173', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-10', 'What is the usual departure time of Train #408?', '[{"key":"A","text":"8:15 A.M."},{"key":"B","text":"9:00 A.M."},{"key":"C","text":"9:20 A.M."},{"key":"D","text":"9:40 A.M."}]', 'B', 'Chậm hơn 20 phút thành 9:20 A.M. -> giờ bình thường là 9:00 A.M.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q174', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-10', 'What can passengers do if they want to leave earlier?', '[{"key":"A","text":"Buy a new ticket"},{"key":"B","text":"Board Train #404 with their existing ticket"},{"key":"C","text":"Request a cash refund"},{"key":"D","text":"Take a shuttle bus at 9:20 A.M."}]', 'B', 'Có thể đi tàu #404 lúc 8:15 A.M. miễn phí bằng vé cũ.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q175', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-10', 'What perk is offered to passengers on July 14?', '[{"key":"A","text":"Free Wi-Fi upgrades"},{"key":"B","text":"Complimentary coffee"},{"key":"C","text":"Half-price return tickets"},{"key":"D","text":"Reserved lounge seating"}]', 'B', 'Câu cuối: "Complimentary coffee will be served on both trains."', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-11', id, 'toeic', 'part7', 'Part 7 — Double 1: Order Inquiry & Reply Email', '--- Document 1: Email ---
To: orders@clearlineoffice.com
From: procurement@harborview.org
Subject: Order #HV-4410 Inquiry

Hello,
We ordered 15 ergonomic desk chairs (Model EC-200) and 20 boxes of A4 copy paper on May 3. Your website states standard delivery takes three business days, yet only the copy paper arrived this morning. Could you check the status of the chairs? We open a new wing next Monday and need them installed by Friday.
Regards, Hannah Park

--- Document 2: Reply Email ---
To: procurement@harborview.org
From: orders@clearlineoffice.com
Subject: Re: Order #HV-4410 Inquiry

Dear Ms. Park,
Your chairs were shipped separately from our central warehouse due to their size. According to the carrier tracking log, they will arrive at your loading dock tomorrow between 10:00 A.M. and 1:00 P.M. No extra delivery fee applies. We apologize for not sending the second tracking number earlier.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q176', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-11', 'Why did Ms. Park contact Clearline Office?', '[{"key":"A","text":"To cancel a paper order"},{"key":"B","text":"To ask about missing chairs"},{"key":"C","text":"To request a discount"},{"key":"D","text":"To change the address"}]', 'B', 'Cô hỏi tình trạng 15 chiếc ghế chưa được giao.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q177', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-11', 'By when must the chairs be installed?', '[{"key":"A","text":"May 3"},{"key":"B","text":"Wednesday"},{"key":"C","text":"Friday"},{"key":"D","text":"Next Monday"}]', 'C', 'Ghi rõ: "need them installed by Friday."', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q178', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-11', 'Why were the chairs shipped separately?', '[{"key":"A","text":"They were out of stock."},{"key":"B","text":"Because of their size."},{"key":"C","text":"The invoice had an error."},{"key":"D","text":"The client requested it."}]', 'B', 'Do kích thước lớn nên xuất từ kho trung tâm.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q179', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-11', 'When will the chairs arrive?', '[{"key":"A","text":"Tonight"},{"key":"B","text":"Tomorrow between 10:00 A.M. and 1:00 P.M."},{"key":"C","text":"Next Monday"},{"key":"D","text":"In three days"}]', 'B', 'Theo tracking log: ngày mai từ 10:00 sáng đến 1:00 chiều.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q180', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-11', 'What does Clearline Office apologize for?', '[{"key":"A","text":"Charging extra shipping"},{"key":"B","text":"Sending the wrong model"},{"key":"C","text":"Not sending the second tracking number"},{"key":"D","text":"Damaging the paper"}]', 'C', 'Xin lỗi vì chưa gửi mã vận đơn thứ hai sớm hơn.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-12', id, 'toeic', 'part7', 'Part 7 — Double 2: Invoice & Accounting Email', '--- Document 1: Invoice #INV-902 ---
Vendor: Precision IT Solutions | Client: Greenfield Logistics
1. Annual Cloud Backup License (50 users): $2,500
2. Server Migration Setup (One-time fee): $800
Subtotal: $3,300 | Early-Bird Discount (10%): -$330 | Total Due: $2,970
Terms: Net 30 days

--- Document 2: Email ---
To: billing@precisionit.com | From: accounts@greenfieldlog.com
Subject: Invoice #INV-902

Dear Billing Team,
Our contract signed on August 28 states that the Server Migration Setup fee is waived for annual subscriptions of 50 users or more. Please issue a revised invoice removing the $800 setup fee while keeping our 10% early-bird discount on the license. Once updated, we will pay immediately.
Linda Wu, Accounting Manager'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q181', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-12', 'What is the original subtotal?', '[{"key":"A","text":"$2,500"},{"key":"B","text":"$2,970"},{"key":"C","text":"$3,300"},{"key":"D","text":"$800"}]', 'C', 'Subtotal trên hóa đơn là $3,300.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q182', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-12', 'What are the payment terms?', '[{"key":"A","text":"Net 10 days"},{"key":"B","text":"Net 14 days"},{"key":"C","text":"Net 30 days"},{"key":"D","text":"Due on receipt"}]', 'C', 'Mục Terms ghi Net 30 days.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q183', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-12', 'Why does Ms. Wu request a revised invoice?', '[{"key":"A","text":"The discount was wrong."},{"key":"B","text":"Only 40 users were ordered."},{"key":"C","text":"The setup fee should be waived."},{"key":"D","text":"It went to the wrong office."}]', 'C', 'Hợp đồng miễn phí cài đặt cho gói từ 50 người dùng trở lên.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q184', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-12', 'What is the license cost before discount?', '[{"key":"A","text":"$800"},{"key":"B","text":"$2,250"},{"key":"C","text":"$2,500"},{"key":"D","text":"$2,970"}]', 'C', 'Mục 1 ghi $2,500.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q185', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-12', 'What will the revised total due be?', '[{"key":"A","text":"$2,250"},{"key":"B","text":"$2,500"},{"key":"C","text":"$2,670"},{"key":"D","text":"$2,970"}]', 'A', '$2,500 trừ 10% ($250) = $2,250.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-13', id, 'toeic', 'part7', 'Part 7 — Triple 1: Event Webpage, Registration Email & Schedule Change', '--- Document 1: Webpage ---
PACIFIC TRADE FORUM — Nov 14–15, Meridian Center
Early-Bird Pass (by Oct 30): $350 | Standard Pass: $450
Includes all keynotes, workshops, and Nov 14 Networking Dinner.

--- Document 2: Confirmation Email ---
Registrant: Samuel Cho | Pass: Early-Bird ($350) — Paid Oct 22
Selected Workshop: Digital Supply Chains (Room 204, Nov 14 at 2:00 P.M.)

--- Document 3: Organizer Notice ---
Due to high demand, "Digital Supply Chains" on Nov 14 at 2:00 P.M. has been moved from Room 204 to the Grand Hall. All registered attendees will receive a printed workbook at the door.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q186', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-13', 'How much did Mr. Cho pay for his pass?', '[{"key":"A","text":"$350"},{"key":"B","text":"$400"},{"key":"C","text":"$450"},{"key":"D","text":"$500"}]', 'A', 'Anh đăng ký ngày 22/10 (trước hạn 30/10) với giá Early-Bird $350.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q187', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-13', 'What is included with Mr. Cho’s pass?', '[{"key":"A","text":"Hotel accommodation"},{"key":"B","text":"Airport shuttle"},{"key":"C","text":"Networking Dinner on Nov 14"},{"key":"D","text":"Private consulting"}]', 'C', 'Webpage ghi bao gồm tất cả keynote, workshop và tiệc tối 14/11.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q188', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-13', 'Where will Mr. Cho’s workshop now be held?', '[{"key":"A","text":"Room 204"},{"key":"B","text":"The Grand Hall"},{"key":"C","text":"The Main Lobby"},{"key":"D","text":"Room 101"}]', 'B', 'Thông báo 3 chuyển workshop từ Room 204 sang Grand Hall.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q189', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-13', 'Why was the workshop relocated?', '[{"key":"A","text":"Room 204 had audio issues."},{"key":"B","text":"More people registered than expected."},{"key":"C","text":"The speaker arrived late."},{"key":"D","text":"The dinner was canceled."}]', 'B', 'Thông báo ghi "Due to high demand".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q190', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-13', 'What will attendees receive at the workshop door?', '[{"key":"A","text":"A meal voucher"},{"key":"B","text":"A printed workbook"},{"key":"C","text":"A badge lanyard"},{"key":"D","text":"A USB drive"}]', 'B', 'Câu cuối: "receive a printed workbook at the door."', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-14', id, 'toeic', 'part7', 'Part 7 — Triple 2: Policy, Employee Email & HR Reply', '--- Document 1: Training Grant Policy ---
Full-time staff employed at Apex Media for at least 1 year may claim up to $1,200/year for job-related courses. Manager approval is required at least 14 days before the event.

--- Document 2: Email from Kevin Morales ---
I joined Apex Media 16 months ago. I''d like to attend the Design Summit in Chicago (Oct 20–22). Registration is $950, and my manager signed my form today, Oct 1. Can my $400 travel cost also be covered?

--- Document 3: HR Reply ---
Dear Kevin, Your approval was submitted in time, and you meet the tenure requirement. Your combined request is $1,350, so the grant will cover the maximum $1,200, leaving $150 out-of-pocket.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q191', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-14', 'Who qualifies for the grant?', '[{"key":"A","text":"Part-time interns"},{"key":"B","text":"Full-time staff with 1+ year tenure"},{"key":"C","text":"Only managers"},{"key":"D","text":"Contractors"}]', 'B', 'Chính sách yêu cầu nhân viên toàn thời gian làm ít nhất 1 năm.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q192', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-14', 'How long has Mr. Morales worked at Apex Media?', '[{"key":"A","text":"12 months"},{"key":"B","text":"14 months"},{"key":"C","text":"16 months"},{"key":"D","text":"20 months"}]', 'C', 'Email ghi "16 months ago".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q193', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-14', 'Did Mr. Morales meet the 14-day rule?', '[{"key":"A","text":"Yes, Oct 1 is 19 days before Oct 20."},{"key":"B","text":"No, he applied too late."},{"key":"C","text":"No, his manager refused."},{"key":"D","text":"The rule was waived."}]', 'A', '1/10 đến 20/10 là 19 ngày (> 14 ngày).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q194', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-14', 'How much will Apex Media pay toward Mr. Morales’s trip?', '[{"key":"A","text":"$950"},{"key":"B","text":"$1,000"},{"key":"C","text":"$1,200"},{"key":"D","text":"$1,350"}]', 'C', 'HR xác nhận chi trả mức trần $1,200.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q195', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-14', 'How much must Mr. Morales pay himself?', '[{"key":"A","text":"$0"},{"key":"B","text":"$150"},{"key":"C","text":"$250"},{"key":"D","text":"$400"}]', 'B', 'Tổng $1,350 - $1,200 = $150 tự chi trả.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset01-p7-15', id, 'toeic', 'part7', 'Part 7 — Triple 3: Dock Schedule, Dispatch Memo & Carrier Update', '--- Document 1: Receiving Schedule (Tuesday) ---
08:00–09:30 | Bay 1: Titan Packaging
09:30–11:00 | Bay 2: FreshMart Co.
11:00–12:30 | Bay 1: Metro Hardware
13:30–15:00 | Bay 3: Evergreen Textiles

--- Document 2: Dispatch Memo (7:45 A.M.) ---
FreshMart Co. had a flat tire on Highway 9 and will arrive at 11:15 A.M. instead of 9:30 A.M. Assign FreshMart to Bay 2 as planned since Bay 2 stays open until noon.

--- Document 3: Carrier Log (11:20 A.M.) ---
FreshMart Co. arrived at Bay 2 at 11:15 A.M. Unloading completed in 35 minutes. Evergreen Textiles confirmed on-time arrival for 1:30 P.M.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q196', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-15', 'Which delivery arrived first on Tuesday?', '[{"key":"A","text":"FreshMart Co."},{"key":"B","text":"Titan Packaging"},{"key":"C","text":"Metro Hardware"},{"key":"D","text":"Evergreen Textiles"}]', 'B', 'Titan Packaging xếp lịch đầu tiên lúc 08:00.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q197', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-15', 'Why was FreshMart Co. delayed?', '[{"key":"A","text":"Dock congestion"},{"key":"B","text":"A flat tire"},{"key":"C","text":"Customs hold"},{"key":"D","text":"Wrong bay assignment"}]', 'B', 'Do xe bị xẹp lốp trên Highway 9.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q198', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-15', 'Which bay did FreshMart Co. use at 11:15 A.M.?', '[{"key":"A","text":"Bay 1"},{"key":"B","text":"Bay 2"},{"key":"C","text":"Bay 3"},{"key":"D","text":"Bay 4"}]', 'B', 'Sử dụng Bay 2 theo đúng chỉ định.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q199', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-15', 'At what time did FreshMart Co. finish unloading?', '[{"key":"A","text":"11:15 A.M."},{"key":"B","text":"11:35 A.M."},{"key":"C","text":"11:50 A.M."},{"key":"D","text":"12:30 P.M."}]', 'C', 'Đến lúc 11:15 A.M., dỡ hàng mất 35 phút -> xong lúc 11:50 A.M.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset01-q200', id, 'toeic', 'part7', 'pas-toeic-rset01-p7-15', 'What is the status of Evergreen Textiles?', '[{"key":"A","text":"Delayed by one hour"},{"key":"B","text":"Canceled"},{"key":"C","text":"On schedule for 1:30 P.M."},{"key":"D","text":"Moved to Bay 1"}]', 'C', 'Xác nhận đến đúng giờ 1:30 P.M.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- === Đề 02: Nhân sự, Công nghệ & Sản xuất (Chuẩn ETS 100 câu) ===
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q101', id, 'toeic', 'part5', NULL, 'Candidates interested in the Marketing Coordinator position must submit a résumé _______ online.', '[{"key":"A","text":"directly"},{"key":"B","text":"direct"},{"key":"C","text":"direction"},{"key":"D","text":"directness"}]', 'A', 'Bổ nghĩa cho động từ "submit" cần trạng từ "directly".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q102', id, 'toeic', 'part5', NULL, 'Human Resources is currently _______ applications for three full-time software engineers.', '[{"key":"A","text":"accepting"},{"key":"B","text":"accepted"},{"key":"C","text":"accepts"},{"key":"D","text":"acceptance"}]', 'A', 'Thì hiện tại tiếp diễn "is currently accepting".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q103', id, 'toeic', 'part5', NULL, 'Ms. Gomez has over ten years of _______ in managing international recruitment campaigns.', '[{"key":"A","text":"experienced"},{"key":"B","text":"experience"},{"key":"C","text":"experiences"},{"key":"D","text":"experiencing"}]', 'B', 'Sau giới từ "of" dùng danh từ không đếm được "experience".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q104', id, 'toeic', 'part5', NULL, 'All newly hired staff must attend an orientation session _______ their first week of work.', '[{"key":"A","text":"during"},{"key":"B","text":"while"},{"key":"C","text":"among"},{"key":"D","text":"until"}]', 'A', '"during + cụm danh từ" (trong tuần đầu tiên).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q105', id, 'toeic', 'part5', NULL, 'Annual evaluations help supervisors identify which employees are _______ for leadership training.', '[{"key":"A","text":"eligible"},{"key":"B","text":"reliant"},{"key":"C","text":"accustomed"},{"key":"D","text":"familiar"}]', 'A', '"eligible for" (đủ điều kiện cho).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q106', id, 'toeic', 'part5', NULL, 'Because the senior accountant is retiring, the firm is seeking a _______ replacement.', '[{"key":"A","text":"qualify"},{"key":"B","text":"qualified"},{"key":"C","text":"qualification"},{"key":"D","text":"qualifying"}]', 'B', 'Trước danh từ "replacement" cần tính từ "qualified" (đủ năng lực).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q107', id, 'toeic', 'part5', NULL, 'Employees may enroll in the health plan _______ they complete their 60-day probation.', '[{"key":"A","text":"once"},{"key":"B","text":"unless"},{"key":"C","text":"whether"},{"key":"D","text":"although"}]', 'A', '"once" (ngay khi/một khi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q108', id, 'toeic', 'part5', NULL, 'The IT Help Desk recommends updating network passwords _______ every 90 days.', '[{"key":"A","text":"regularly"},{"key":"B","text":"regular"},{"key":"C","text":"regularity"},{"key":"D","text":"regulate"}]', 'A', 'Bổ nghĩa cho "updating" cần trạng từ "regularly".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q109', id, 'toeic', 'part5', NULL, 'Engineers are working to _______ the cause of the intermittent server outage.', '[{"key":"A","text":"determine"},{"key":"B","text":"determination"},{"key":"C","text":"determined"},{"key":"D","text":"determining"}]', 'A', 'Sau "to" dùng động từ nguyên mẫu "determine".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q110', id, 'toeic', 'part5', NULL, 'Do not unplug any cables in the server room _______ instructed by a technician.', '[{"key":"A","text":"unless"},{"key":"B","text":"if"},{"key":"C","text":"because"},{"key":"D","text":"despite"}]', 'A', '"unless" (trừ khi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q111', id, 'toeic', 'part5', NULL, 'The updated application is _______ faster than the previous version.', '[{"key":"A","text":"considerable"},{"key":"B","text":"considerably"},{"key":"C","text":"consider"},{"key":"D","text":"consideration"}]', 'B', 'Nhấn mạnh so sánh hơn "faster" dùng trạng từ "considerably".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q112', id, 'toeic', 'part5', NULL, 'All company laptops come _______ with antivirus software and encrypted drives.', '[{"key":"A","text":"equip"},{"key":"B","text":"equipped"},{"key":"C","text":"equipping"},{"key":"D","text":"equipment"}]', 'B', 'Cụm "come equipped with" (được trang bị sẵn).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q113', id, 'toeic', 'part5', NULL, 'To prevent data loss, users should back up project files _______ to the cloud drive.', '[{"key":"A","text":"daily"},{"key":"B","text":"day"},{"key":"C","text":"days"},{"key":"D","text":"daylight"}]', 'A', 'Trạng từ tần suất "daily" (hàng ngày).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q114', id, 'toeic', 'part5', NULL, 'The software patch resolved the login bug _______ affected remote workers last week.', '[{"key":"A","text":"that"},{"key":"B","text":"who"},{"key":"C","text":"whom"},{"key":"D","text":"whose"}]', 'A', 'Đại từ quan hệ "that" thay cho "the login bug".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q115', id, 'toeic', 'part5', NULL, 'Protective eyewear must be worn at all times _______ entering the assembly floor.', '[{"key":"A","text":"when"},{"key":"B","text":"during"},{"key":"C","text":"despite"},{"key":"D","text":"until"}]', 'A', 'Rút gọn mệnh đề trạng ngữ: "when entering".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q116', id, 'toeic', 'part5', NULL, 'Quality control inspects every batch of components _______ to ensure zero defects.', '[{"key":"A","text":"careful"},{"key":"B","text":"carefully"},{"key":"C","text":"carefulness"},{"key":"D","text":"caring"}]', 'B', 'Bổ nghĩa cho "inspects" cần trạng từ "carefully".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q117', id, 'toeic', 'part5', NULL, 'Regular maintenance of hydraulic presses helps _______ costly equipment breakdowns.', '[{"key":"A","text":"prevent"},{"key":"B","text":"preventive"},{"key":"C","text":"prevention"},{"key":"D","text":"preventing"}]', 'A', '"help + V nguyên mẫu": "prevent".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q118', id, 'toeic', 'part5', NULL, 'Production at Plant B was halted for two hours _______ a brief power fluctuation.', '[{"key":"A","text":"because of"},{"key":"B","text":"because"},{"key":"C","text":"although"},{"key":"D","text":"unless"}]', 'A', 'Trước cụm danh từ dùng "because of".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q119', id, 'toeic', 'part5', NULL, 'All machine operators must complete an annual safety _______ course.', '[{"key":"A","text":"certify"},{"key":"B","text":"certified"},{"key":"C","text":"certification"},{"key":"D","text":"certifiably"}]', 'C', 'Cụm danh từ "safety certification course".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q120', id, 'toeic', 'part5', NULL, 'The new conveyor system operates much more _______ than the older model.', '[{"key":"A","text":"efficient"},{"key":"B","text":"efficiently"},{"key":"C","text":"efficiency"},{"key":"D","text":"efficiencies"}]', 'B', 'So sánh hơn với động từ thường "operates" dùng trạng từ "efficiently".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q121', id, 'toeic', 'part5', NULL, 'If any warning light _______ on the panel, press the emergency stop button immediately.', '[{"key":"A","text":"flashes"},{"key":"B","text":"flashed"},{"key":"C","text":"will flash"},{"key":"D","text":"flashing"}]', 'A', 'Câu điều kiện loại 1: hiện tại đơn "flashes".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q122', id, 'toeic', 'part5', NULL, 'Supervisors must _______ all workplace incidents in the digital safety log.', '[{"key":"A","text":"record"},{"key":"B","text":"purchase"},{"key":"C","text":"attract"},{"key":"D","text":"cancel"}]', 'A', '"record incidents" (ghi nhận sự cố).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q123', id, 'toeic', 'part5', NULL, 'The training manual was revised _______ reflect the latest safety standards.', '[{"key":"A","text":"in order to"},{"key":"B","text":"so that"},{"key":"C","text":"because of"},{"key":"D","text":"instead of"}]', 'A', '"in order to + V nguyên mẫu" (để phản ánh).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q124', id, 'toeic', 'part5', NULL, '_______ of the two candidates had prior experience with automated assembly lines.', '[{"key":"A","text":"Neither"},{"key":"B","text":"Both"},{"key":"C","text":"All"},{"key":"D","text":"Many"}]', 'A', 'Động từ số ít "had" + "of the two" -> "Neither".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q125', id, 'toeic', 'part5', NULL, 'The manufacturing plant will remain closed _______ the electrical inspection is completed.', '[{"key":"A","text":"until"},{"key":"B","text":"during"},{"key":"C","text":"despite"},{"key":"D","text":"among"}]', 'A', 'Liên từ "until" (cho đến khi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q126', id, 'toeic', 'part5', NULL, 'Employees who refer a qualified applicant will receive a _______ bonus after 90 days.', '[{"key":"A","text":"referral"},{"key":"B","text":"refer"},{"key":"C","text":"referred"},{"key":"D","text":"referring"}]', 'A', 'Cụm danh từ "referral bonus" (thưởng giới thiệu ứng viên).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q127', id, 'toeic', 'part5', NULL, 'The robotics team demonstrated _______ new prototype to the executive board.', '[{"key":"A","text":"its"},{"key":"B","text":"it"},{"key":"C","text":"they"},{"key":"D","text":"them"}]', 'A', 'Đội ngũ ("The robotics team") dùng tính từ sở hữu số ít "its".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q128', id, 'toeic', 'part5', NULL, 'Please review the attached user guide _______ installing the firmware update.', '[{"key":"A","text":"prior to"},{"key":"B","text":"because"},{"key":"C","text":"although"},{"key":"D","text":"whereas"}]', 'A', '"prior to + V-ing" (trước khi cài đặt).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q129', id, 'toeic', 'part5', NULL, 'Demand for skilled cybersecurity analysts has grown _______ over the past five years.', '[{"key":"A","text":"rapidly"},{"key":"B","text":"rapid"},{"key":"C","text":"rapidity"},{"key":"D","text":"more rapid"}]', 'A', 'Bổ nghĩa cho "has grown" cần trạng từ "rapidly".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q130', id, 'toeic', 'part5', NULL, 'Once the server upgrade is finished, network speeds should _______ noticeably.', '[{"key":"A","text":"improve"},{"key":"B","text":"improvement"},{"key":"C","text":"improved"},{"key":"D","text":"improving"}]', 'A', 'Sau "should" dùng động từ nguyên mẫu "improve".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p6-1', id, 'toeic', 'part6', 'Part 6 — Passage 1: Job Offer Letter', 'Dear Mr. Patel,

We are delighted to offer you the position of Junior Financial Analyst at Northbridge Consulting. Your starting annual salary will be $62,000, [1] _______ will be paid on a biweekly basis.

In addition to your base salary, you will receive comprehensive medical coverage and 15 days of paid vacation per year. [2] _______.

Your tentative start date is Monday, June 1. Please sign and return this letter [3] _______ May 18 to confirm acceptance. If you have questions, feel free to [4] _______ Sarah Lin.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q131', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-1', 'Blank [1]', '[{"key":"A","text":"which"},{"key":"B","text":"who"},{"key":"C","text":"where"},{"key":"D","text":"what"}]', 'A', 'Đại từ quan hệ "which" thay cho "$62,000".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q132', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-1', 'Blank [2]', '[{"key":"A","text":"Full details of these benefits are outlined in the attached handbook."},{"key":"B","text":"The cafeteria closes at 2:30 P.M."},{"key":"C","text":"Thank you for visiting our booth."},{"key":"D","text":"Parking permits are for drivers only."}]', 'A', 'Nối tiếp ý về gói phúc lợi nhân viên.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q133', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-1', 'Blank [3]', '[{"key":"A","text":"no later than"},{"key":"B","text":"as soon"},{"key":"C","text":"in spite of"},{"key":"D","text":"instead of"}]', 'A', '"no later than May 18" (chậm nhất là 18/5).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q134', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-1', 'Blank [4]', '[{"key":"A","text":"contact"},{"key":"B","text":"contacting"},{"key":"C","text":"contacted"},{"key":"D","text":"contacts"}]', 'A', 'Sau "feel free to" dùng V nguyên mẫu "contact".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p6-2', id, 'toeic', 'part6', 'Part 6 — Passage 2: Factory Safety Memo', 'To: All Assembly Line Supervisors
From: Health & Safety Office
Subject: Quarterly Fire Drill

Our quarterly emergency evacuation drill will take place this Friday at 10:30 A.M. When the alarm sounds, all personnel must [1] _______ shut down their workstations and proceed to Assembly Point B.

[2] _______. Elevators must not be used during the drill.

Supervisors must bring their attendance rosters to verify that [3] _______ team member is accounted for. Following the drill, we will inspect all fire [4] _______ on the factory floor.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q135', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-2', 'Blank [1]', '[{"key":"A","text":"safely"},{"key":"B","text":"safe"},{"key":"C","text":"safety"},{"key":"D","text":"safer"}]', 'A', 'Bổ nghĩa cho "shut down" cần trạng từ "safely".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q136', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-2', 'Blank [2]', '[{"key":"A","text":"Use only the marked emergency stairwells when exiting the building."},{"key":"B","text":"Lunch vouchers will be handed out at noon."},{"key":"C","text":"New uniforms are available in HR."},{"key":"D","text":"The client meeting is postponed."}]', 'A', 'Phù hợp với câu sau "Elevators must not be used".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q137', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-2', 'Blank [3]', '[{"key":"A","text":"every"},{"key":"B","text":"all"},{"key":"C","text":"both"},{"key":"D","text":"many"}]', 'A', 'Trước danh từ số ít "team member" dùng "every".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q138', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-2', 'Blank [4]', '[{"key":"A","text":"extinguishers"},{"key":"B","text":"extinguish"},{"key":"C","text":"extinguished"},{"key":"D","text":"extinguishing"}]', 'A', 'Cụm "fire extinguishers" (bình chữa cháy).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p6-3', id, 'toeic', 'part6', 'Part 6 — Passage 3: Software Release Notes', 'Version 4.2 of TaskFlow Pro is now available for all enterprise users. This release introduces an automated calendar sync feature [1] _______ reduces scheduling conflicts across teams.

[2] _______. Users can also customize notification sounds directly from the Settings panel.

To install the update, click "Check for Updates" in the Help menu. The installation takes less than three minutes and does not [3] _______ your existing project data. Please report any bugs to our [4] _______ team via the feedback portal.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q139', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-3', 'Blank [1]', '[{"key":"A","text":"that"},{"key":"B","text":"who"},{"key":"C","text":"where"},{"key":"D","text":"whose"}]', 'A', 'Đại từ quan hệ "that" thay cho "feature".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q140', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-3', 'Blank [2]', '[{"key":"A","text":"In addition, overall dashboard loading speed has been improved by 25 percent."},{"key":"B","text":"The office will close early for the holiday."},{"key":"C","text":"Please submit expense receipts by Friday."},{"key":"D","text":"Hardware repairs require manager approval."}]', 'A', 'Bổ sung tính năng cải tiến của bản cập nhật phần mềm.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q141', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-3', 'Blank [3]', '[{"key":"A","text":"affect"},{"key":"B","text":"effect"},{"key":"C","text":"effective"},{"key":"D","text":"affected"}]', 'A', 'Sau "does not" dùng động từ nguyên mẫu "affect" (ảnh hưởng).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q142', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-3', 'Blank [4]', '[{"key":"A","text":"engineering"},{"key":"B","text":"engineer"},{"key":"C","text":"engineered"},{"key":"D","text":"engineers"}]', 'A', 'Cụm "engineering team" (đội ngũ kỹ sư).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p6-4', id, 'toeic', 'part6', 'Part 6 — Passage 4: HR Onboarding Email', 'Welcome to Meridian Robotics!

We are excited to have you join our Quality Assurance division next Monday. On your first day, please arrive at the Main Lobby by 8:45 A.M. [1] _______ your security badge can be issued before orientation.

[2] _______.

A welcome lunch with your team manager will be hosted at noon in the Executive Dining Room. Please let us know in advance if you have any [3] _______ restrictions. We look forward to [4] _______ with you!'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q143', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-4', 'Blank [1]', '[{"key":"A","text":"so that"},{"key":"B","text":"because of"},{"key":"C","text":"despite"},{"key":"D","text":"unless"}]', 'A', '"so that" (để mà) chỉ mục đích.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q144', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-4', 'Blank [2]', '[{"key":"A","text":"Remember to bring two forms of government-issued identification."},{"key":"B","text":"The annual picnic was held last Saturday."},{"key":"C","text":"Quarterly tax filings are due next week."},{"key":"D","text":"All factory machines are inspected annually."}]', 'A', 'Nhắc mang theo giấy tờ tùy thân để làm thẻ bảo mật.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q145', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-4', 'Blank [3]', '[{"key":"A","text":"dietary"},{"key":"B","text":"diet"},{"key":"C","text":"diets"},{"key":"D","text":"dietitian"}]', 'A', 'Cụm "dietary restrictions" (hạn chế/kiêng khem ăn uống).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q146', id, 'toeic', 'part6', 'pas-toeic-rset02-p6-4', 'Blank [4]', '[{"key":"A","text":"working"},{"key":"B","text":"work"},{"key":"C","text":"worked"},{"key":"D","text":"works"}]', 'A', '"look forward to + V-ing": "working".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-01', id, 'toeic', 'part7', 'Part 7 — Single 1: Internal Chat', 'Priya (2:05 P.M.): Hey Sam, did the replacement server fans arrive yet?
Sam (2:07 P.M.): Yes, Receiving just dropped them off at my desk. I''ll install them in Rack 4 right after the 2:30 stand-up meeting.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q147', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-01', 'What did Receiving deliver to Sam?', '[{"key":"A","text":"New keyboards"},{"key":"B","text":"Replacement server fans"},{"key":"C","text":"A network switch"},{"key":"D","text":"Printer toner"}]', 'B', 'Priya hỏi về "replacement server fans" và Sam xác nhận đã nhận.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q148', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-01', 'When will Sam install the parts?', '[{"key":"A","text":"Before 2:05 P.M."},{"key":"B","text":"Immediately at 2:07 P.M."},{"key":"C","text":"After the 2:30 P.M. meeting"},{"key":"D","text":"Tomorrow morning"}]', 'C', 'Sam sẽ lắp đặt ngay sau cuộc họp lúc 2:30.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-02', id, 'toeic', 'part7', 'Part 7 — Single 2: Workshop Flyer', 'PYTHON DATA ANALYTICS BOOTCAMP
Saturday, May 16 | 9:00 A.M. – 4:00 P.M. | TechHub Room 302
Fee: $120 (Free for TechHub members). Bring your own laptop; lunch and digital course materials provided.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q149', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-02', 'Who can attend the bootcamp for free?', '[{"key":"A","text":"University students"},{"key":"B","text":"TechHub members"},{"key":"C","text":"First-time visitors"},{"key":"D","text":"Software engineers"}]', 'B', 'Ghi chú: "Free for TechHub members".', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q150', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-02', 'What must participants bring?', '[{"key":"A","text":"A printed workbook"},{"key":"B","text":"Their own lunch"},{"key":"C","text":"A laptop computer"},{"key":"D","text":"A membership fee"}]', 'C', 'Hướng dẫn: "Bring your own laptop".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-03', id, 'toeic', 'part7', 'Part 7 — Single 3: Badge Reminder', 'SECURITY DESK NOTICE
Beginning June 1, the side entrance on Oak Street will require keycard access 24 hours a day. Staff who forget their badge must sign in at the Main Lobby reception desk on Pine Street.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q151', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-03', 'What will change on June 1?', '[{"key":"A","text":"The Main Lobby will close."},{"key":"B","text":"The Oak Street entrance will require a keycard at all hours."},{"key":"C","text":"Badges will be replaced with fingerprints."},{"key":"D","text":"Security guards will move to Pine Street."}]', 'B', 'Cửa phụ Oak Street yêu cầu thẻ từ 24/24.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q152', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-03', 'Where should staff go if they forget their badge?', '[{"key":"A","text":"Oak Street side door"},{"key":"B","text":"HR office"},{"key":"C","text":"Main Lobby on Pine Street"},{"key":"D","text":"Parking garage"}]', 'C', 'Phải đăng ký tại quầy lễ tân sảnh chính trên đường Pine.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-04', id, 'toeic', 'part7', 'Part 7 — Single 4: Firmware Update', 'SYSTEM ALERT: ROUTER FIRMWARE
All branch offices must install Router Patch v3.8 by Friday at 6:00 P.M. The patch fixes a known Wi-Fi disconnection issue. Devices will reboot automatically for 2 minutes after installation.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q153', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-04', 'What problem does Patch v3.8 fix?', '[{"key":"A","text":"Slow printing"},{"key":"B","text":"Wi-Fi disconnections"},{"key":"C","text":"Email spam"},{"key":"D","text":"Battery drain"}]', 'B', 'Khắc phục lỗi ngắt kết nối Wi-Fi.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q154', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-04', 'What happens right after installation?', '[{"key":"A","text":"Passwords reset"},{"key":"B","text":"Devices restart for two minutes"},{"key":"C","text":"Branches lose email for an hour"},{"key":"D","text":"Technicians call each office"}]', 'B', 'Thiết bị tự khởi động lại trong 2 phút.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-05', id, 'toeic', 'part7', 'Part 7 — Single 5: Chemical Storage Guidelines', 'LABORATORY & PLANT SAFETY GUIDELINES
All cleaning solvents and industrial lubricants must be stored in the ventilated metal cabinets in Room 104. Containers must remain tightly sealed when not in use and labeled with both the chemical name and hazard symbol.
Never store flammable liquids near heat sources or electrical panels. Spill response kits are mounted beside the north and south exits of Room 104.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q155', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-05', 'Where must industrial lubricants be stored?', '[{"key":"A","text":"Near electrical panels"},{"key":"B","text":"In ventilated metal cabinets in Room 104"},{"key":"C","text":"On the assembly floor"},{"key":"D","text":"Outside the north exit"}]', 'B', 'Lưu trữ trong tủ kim loại thông gió ở Room 104.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q156', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-05', 'What must appear on each container label?', '[{"key":"A","text":"Purchase price"},{"key":"B","text":"Chemical name and hazard symbol"},{"key":"C","text":"Supervisor signature"},{"key":"D","text":"Expiration date only"}]', 'B', 'Ghi tên hóa chất và ký hiệu cảnh báo nguy hiểm.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q157', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-05', 'Where are spill response kits located?', '[{"key":"A","text":"Inside metal cabinets"},{"key":"B","text":"At security desk"},{"key":"C","text":"Beside the north and south exits of Room 104"},{"key":"D","text":"In the cafeteria"}]', 'C', 'Gắn cạnh lối ra phía bắc và nam của Room 104.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-06', id, 'toeic', 'part7', 'Part 7 — Single 6: Employee Referral Program', 'EARN A $1,000 REFERRAL BONUS!
Do you know a talented engineer or designer? Submit their résumé through the internal HR portal before interviewing begins. If your referred candidate is hired for a full-time role and completes 90 days of employment, you will receive a $1,000 bonus in your next paycheck. Note: Hiring managers are not eligible for bonuses on roles within their own department.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q158', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-06', 'When must a candidate’s résumé be submitted?', '[{"key":"A","text":"After the 90-day probation"},{"key":"B","text":"Before interviews start"},{"key":"C","text":"On the candidate’s first day"},{"key":"D","text":"At the end of the fiscal year"}]', 'B', 'Nộp qua cổng HR nội bộ trước khi phỏng vấn bắt đầu.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q159', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-06', 'When is the $1,000 bonus paid?', '[{"key":"A","text":"Immediately upon hiring"},{"key":"B","text":"After the candidate works 90 days"},{"key":"C","text":"Before the interview"},{"key":"D","text":"Only in December"}]', 'B', 'Sau khi ứng viên hoàn thành 90 ngày làm việc.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q160', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-06', 'Who is ineligible for this bonus?', '[{"key":"A","text":"Part-time staff"},{"key":"B","text":"New hires"},{"key":"C","text":"Managers referring for their own department"},{"key":"D","text":"Software engineers"}]', 'C', 'Quản lý tuyển dụng không được nhận thưởng cho vị trí thuộc phòng mình.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-07', id, 'toeic', 'part7', 'Part 7 — Single 7: Equipment Calibration Notice', 'ANNUAL INSTRUMENT CALIBRATION
Technicians from MetroTest Labs will visit Plant C on Thursday, September 24, to calibrate all digital scales and torque wrenches. Department leads must deliver portable tools to Calibration Bay 2 by 8:30 A.M. Tools not calibrated by 4:00 P.M. cannot be used on Friday''s production line.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q161', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-07', 'Who will perform the calibration?', '[{"key":"A","text":"Plant C supervisors"},{"key":"B","text":"MetroTest Labs technicians"},{"key":"C","text":"Assembly line operators"},{"key":"D","text":"Shipping clerks"}]', 'B', 'Kỹ thuật viên từ MetroTest Labs.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q162', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-07', 'By what time must portable tools reach Bay 2?', '[{"key":"A","text":"8:00 A.M."},{"key":"B","text":"8:30 A.M."},{"key":"C","text":"4:00 P.M."},{"key":"D","text":"5:00 P.M."}]', 'B', 'Phải đưa tới Calibration Bay 2 trước 8:30 sáng.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q163', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-07', 'What happens if a tool is not calibrated on Thursday?', '[{"key":"A","text":"It will be discarded."},{"key":"B","text":"It cannot be used on Friday."},{"key":"C","text":"It is sent to Bay 1."},{"key":"D","text":"A fine is charged."}]', 'B', 'Không được phép dùng trên dây chuyền sản xuất ngày thứ Sáu.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-08', id, 'toeic', 'part7', 'Part 7 — Single 8: Company Newsletter (Remote Policy)', 'FLEXIBLE WORK POLICY UPDATE
Starting July 1, Vanguard Tech will adopt a permanent 3-2 hybrid schedule. All corporate employees will work in the office on Tuesdays, Wednesdays, and Thursdays, with the option to work remotely on Mondays and Fridays.
To support home-office setups, each full-time employee may claim up to $500 for ergonomic chairs, monitors, or desk lamps by submitting receipts in ExpenseHub before September 30.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q164', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-08', 'Which days are required in the office?', '[{"key":"A","text":"Monday, Wednesday, Friday"},{"key":"B","text":"Tuesday, Wednesday, Thursday"},{"key":"C","text":"Monday through Thursday"},{"key":"D","text":"Friday only"}]', 'B', 'Làm việc tại văn phòng vào thứ Ba, Tư, Năm.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q165', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-08', 'How much is the home-office stipend?', '[{"key":"A","text":"$200"},{"key":"B","text":"$300"},{"key":"C","text":"$500"},{"key":"D","text":"$1,000"}]', 'C', 'Tối đa $500 cho mỗi nhân viên toàn thời gian.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q166', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-08', 'Which item is covered by the stipend?', '[{"key":"A","text":"Internet bills"},{"key":"B","text":"Monitors and desk lamps"},{"key":"C","text":"Coffee makers"},{"key":"D","text":"Laptop bags"}]', 'B', 'Gồm ghế công thái học, màn hình hoặc đèn bàn.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q167', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-08', 'What is the deadline for submitting receipts?', '[{"key":"A","text":"July 1"},{"key":"B","text":"August 31"},{"key":"C","text":"September 30"},{"key":"D","text":"December 31"}]', 'C', 'Nộp hóa đơn trên ExpenseHub trước ngày 30/9.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-09', id, 'toeic', 'part7', 'Part 7 — Single 9: Hardware Warranty Policy', 'APEX WORKSTATION LIMITED WARRANTY
Apex Computers warrants all ProStation desktops against manufacturing defects for three years from the original purchase date. During the warranty period, Apex will repair or replace defective parts at no charge.
This warranty does not cover accidental liquid spills, unauthorized internal modifications, or power-surge damage. To initiate a claim, register your serial number at apexcomputers.com/support and include proof of purchase.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q168', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-09', 'How long is the ProStation warranty?', '[{"key":"A","text":"One year"},{"key":"B","text":"Two years"},{"key":"C","text":"Three years"},{"key":"D","text":"Five years"}]', 'C', 'Bảo hành 3 năm kể từ ngày mua.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q169', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-09', 'What will Apex do for covered defects?', '[{"key":"A","text":"Issue a full cash refund"},{"key":"B","text":"Repair or replace parts for free"},{"key":"C","text":"Send a newer model automatically"},{"key":"D","text":"Provide a loaner laptop"}]', 'B', 'Sửa chữa hoặc thay thế linh kiện miễn phí.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q170', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-09', 'Which issue is NOT covered?', '[{"key":"A","text":"Faulty motherboard"},{"key":"B","text":"Defective cooling fan"},{"key":"C","text":"Accidental liquid spills"},{"key":"D","text":"Broken power button"}]', 'C', 'Không bảo hành đổ chất lỏng do tai nạn.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q171', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-09', 'What is needed to file a claim?', '[{"key":"A","text":"Original packaging box"},{"key":"B","text":"Serial number and proof of purchase"},{"key":"C","text":"Technician letter"},{"key":"D","text":"Credit card statement only"}]', 'B', 'Cần đăng ký số sê-ri và đính kèm hóa đơn mua hàng.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-10', id, 'toeic', 'part7', 'Part 7 — Single 10: Plant Expansion Article', 'TITAN MOTORS OPENS AUTOMATED BATTERY FACILITY
DETROIT — Titan Motors celebrated the opening of its $120 million battery assembly plant yesterday. The 250,000-square-foot facility employs 400 technicians and uses 60 robotic welding arms to produce 80,000 battery packs annually.
Plant Director Helen Cho noted that rooftop solar panels supply 30% of the building''s electricity, cutting carbon emissions by 4,500 tons per year. Hiring for a second evening shift will begin in January.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q172', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-10', 'How much did the new facility cost to build?', '[{"key":"A","text":"$60 million"},{"key":"B","text":"$80 million"},{"key":"C","text":"$120 million"},{"key":"D","text":"$250 million"}]', 'C', 'Nhà máy trị giá 120 triệu USD.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q173', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-10', 'How many technicians currently work at the plant?', '[{"key":"A","text":"60"},{"key":"B","text":"250"},{"key":"C","text":"400"},{"key":"D","text":"800"}]', 'C', 'Tuyển dụng 400 kỹ thuật viên.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q174', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-10', 'What powers 30% of the building’s electricity?', '[{"key":"A","text":"Wind turbines"},{"key":"B","text":"Rooftop solar panels"},{"key":"C","text":"Natural gas generators"},{"key":"D","text":"Hydroelectric dams"}]', 'B', 'Pin mặt trời trên mái cung cấp 30% điện năng.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q175', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-10', 'What is planned for January?', '[{"key":"A","text":"Installing 60 more robots"},{"key":"B","text":"Hiring for an evening shift"},{"key":"C","text":"Opening a second plant"},{"key":"D","text":"Reducing production targets"}]', 'B', 'Bắt đầu tuyển dụng cho ca tối thứ hai vào tháng Một.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-11', id, 'toeic', 'part7', 'Part 7 — Double 1: IT Support Ticket & Technician Log', '--- Document 1: IT Ticket #IT-309 ---
From: Rachel Kim (Sales) | Tuesday, 9:15 A.M.
Issue: My Floor 3 HP LaserJet printer shows "Offline", and none of my contracts are printing. I have a client presentation at 11:00 A.M.

--- Document 2: Resolution Note ---
Technician: Omar Hassan | Completed: Tuesday, 9:50 A.M.
Action: Found the Ethernet cable connecting the printer to the wall port was loose after cleaning staff moved the cart. Reconnected cable, assigned a static IP address so it stays online, and confirmed Ms. Kim''s contracts printed cleanly.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q176', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-11', 'What problem did Ms. Kim report?', '[{"key":"A","text":"Dead laptop battery"},{"key":"B","text":"Unable to print contracts"},{"key":"C","text":"Deleted slides"},{"key":"D","text":"No Wi-Fi on Floor 3"}]', 'B', 'Máy in báo Offline không in được hợp đồng.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q177', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-11', 'Why was it urgent?', '[{"key":"A","text":"Flight at noon"},{"key":"B","text":"Client presentation at 11:00 A.M."},{"key":"C","text":"IT closes at 10:00 A.M."},{"key":"D","text":"Scanner broke"}]', 'B', 'Cô có buổi thuyết trình lúc 11:00 sáng.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q178', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-11', 'What caused the error?', '[{"key":"A","text":"Failed update"},{"key":"B","text":"Empty toner"},{"key":"C","text":"Loose Ethernet cable"},{"key":"D","text":"Damaged outlet"}]', 'C', 'Dây mạng Ethernet bị lỏng.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q179', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-11', 'How long did resolution take?', '[{"key":"A","text":"15 minutes"},{"key":"B","text":"35 minutes"},{"key":"C","text":"50 minutes"},{"key":"D","text":"95 minutes"}]', 'B', 'Từ 9:15 đến 9:50 -> 35 phút.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q180', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-11', 'How did Mr. Hassan prevent recurrence?', '[{"key":"A","text":"Replaced printer"},{"key":"B","text":"Assigned a static IP address"},{"key":"C","text":"Moved printer to Floor 2"},{"key":"D","text":"Installed wireless drivers"}]', 'B', 'Gán địa chỉ IP tĩnh cho máy in.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-12', id, 'toeic', 'part7', 'Part 7 — Double 2: Production Summary & Maintenance Email', '--- Document 1: Plant Production Summary (Wednesday) ---
Line 1 (Packaging): 4,200 / 4,200 (On Target)
Line 2 (Assembly): 3,100 / 3,800 (Delayed: 75-min stoppage)
Line 3 (Testing): 4,000 / 4,000 (On Target)

--- Document 2: Email ---
To: maintenance@ironworks.com | From: line2.lead@ironworks.com
Robotic Arm #2B on Line 2 made a loud grinding noise and paused for 75 minutes, leaving us 700 units short. We restarted it at reduced speed to finish the shift, but we need a full bearing inspection tonight before Thursday''s 6:00 A.M. shift.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q181', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-12', 'Which lines met their Wednesday targets?', '[{"key":"A","text":"Line 1 only"},{"key":"B","text":"Line 2 and 3"},{"key":"C","text":"Line 1 and 3"},{"key":"D","text":"All lines"}]', 'C', 'Line 1 và Line 3 đạt mục tiêu.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q182', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-12', 'By how many units did Line 2 miss its target?', '[{"key":"A","text":"75"},{"key":"B","text":"310"},{"key":"C","text":"700"},{"key":"D","text":"800"}]', 'C', 'Thiếu 700 units (3,800 - 3,100).', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q183', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-12', 'What caused the delay?', '[{"key":"A","text":"Box shortage"},{"key":"B","text":"Faulty robotic arm"},{"key":"C","text":"Fire drill"},{"key":"D","text":"Power outage"}]', 'B', 'Cánh tay robot #2B gặp sự cố.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q184', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-12', 'How did Line 2 finish the shift?', '[{"key":"A","text":"Borrowed workers"},{"key":"B","text":"Ran the arm at reduced speed"},{"key":"C","text":"Used Line 1"},{"key":"D","text":"Worked overtime"}]', 'B', 'Khởi động lại ở tốc độ giảm.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q185', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-12', 'When must the bearing inspection finish?', '[{"key":"A","text":"Before 6:00 A.M. Thursday"},{"key":"B","text":"Thursday afternoon"},{"key":"C","text":"Friday morning"},{"key":"D","text":"During lunch"}]', 'A', 'Trước ca 6:00 sáng thứ Năm.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-13', id, 'toeic', 'part7', 'Part 7 — Triple 1: Job Ad, Applicant Email & Interview Invite', '--- Document 1: Job Ad ---
DATA ENGINEER — CloudScale Inc.
Requirements: 3+ years SQL/Python; AWS certification preferred.
Salary: $95,000–$115,000.

--- Document 2: Applicant Email ---
Dear Hiring Team, I have 4 years of SQL and Python experience and hold an AWS Solutions Architect certificate. I am available for interviews any afternoon next week.
Best, Tariq Mansour

--- Document 3: HR Response ---
Dear Tariq, Thank you for applying. Our Engineering Lead would like to interview you via video call on Wednesday at 2:00 P.M. Please confirm by Tuesday noon.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q186', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-13', 'What is preferred for the Data Engineer role?', '[{"key":"A","text":"A PhD"},{"key":"B","text":"AWS certification"},{"key":"C","text":"5 years Java"},{"key":"D","text":"Relocation to New York"}]', 'B', 'Ưu tiên chứng chỉ AWS.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q187', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-13', 'How many years of SQL/Python experience does Mr. Mansour have?', '[{"key":"A","text":"2 years"},{"key":"B","text":"3 years"},{"key":"C","text":"4 years"},{"key":"D","text":"5 years"}]', 'C', 'Anh có 4 năm kinh nghiệm.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q188', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-13', 'How will the interview be conducted?', '[{"key":"A","text":"In person at CloudScale"},{"key":"B","text":"By phone"},{"key":"C","text":"Via video call"},{"key":"D","text":"At a job fair"}]', 'C', 'Phỏng vấn qua video call.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q189', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-13', 'When is the interview scheduled?', '[{"key":"A","text":"Tuesday at noon"},{"key":"B","text":"Wednesday at 2:00 P.M."},{"key":"C","text":"Thursday morning"},{"key":"D","text":"Friday afternoon"}]', 'B', 'Thứ Tư lúc 2:00 P.M.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q190', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-13', 'What must Mr. Mansour do by Tuesday noon?', '[{"key":"A","text":"Submit references"},{"key":"B","text":"Confirm the interview slot"},{"key":"C","text":"Take a coding test"},{"key":"D","text":"Send his AWS certificate"}]', 'B', 'Xác nhận lịch phỏng vấn trước trưa thứ Ba.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-14', id, 'toeic', 'part7', 'Part 7 — Triple 2: Software Quote, Approval & Receipt', '--- Document 1: Vendor Quote ---
DataVault Enterprise: $180/seat/year (20+ seats get 15% off).

--- Document 2: Manager Approval ---
Approved for 20 seats for the Analytics Team. Please use corporate card #8821.

--- Document 3: Receipt ---
Paid: $3,060 for 20 annual seats (15% discount applied). Renewal Date: May 1 next year.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q191', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-14', 'What is the standard annual price per seat?', '[{"key":"A","text":"$153"},{"key":"B","text":"$180"},{"key":"C","text":"$200"},{"key":"D","text":"$360"}]', 'B', 'Giá gốc $180/seat/năm.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q192', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-14', 'Why did the team qualify for a 15% discount?', '[{"key":"A","text":"Paid by wire transfer"},{"key":"B","text":"Purchased 20 seats"},{"key":"C","text":"Early renewal"},{"key":"D","text":"Nonprofit rate"}]', 'B', 'Mua từ 20 seats trở lên được giảm 15%.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q193', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-14', 'Which team will use DataVault?', '[{"key":"A","text":"Sales"},{"key":"B","text":"HR"},{"key":"C","text":"Analytics"},{"key":"D","text":"Marketing"}]', 'C', 'Tài liệu 2 ghi "Analytics Team".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q194', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-14', 'How was the purchase paid?', '[{"key":"A","text":"Check"},{"key":"B","text":"Corporate card #8821"},{"key":"C","text":"Invoice Net 30"},{"key":"D","text":"Cash"}]', 'B', 'Thanh toán bằng thẻ công ty #8821.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q195', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-14', 'When is the subscription up for renewal?', '[{"key":"A","text":"May 1 next year"},{"key":"B","text":"In 90 days"},{"key":"C","text":"December 31"},{"key":"D","text":"June 15"}]', 'A', 'Hóa đơn ghi Renewal Date: May 1 next year.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset02-p7-15', id, 'toeic', 'part7', 'Part 7 — Triple 3: Safety Audit, Corrective Plan & Follow-up', '--- Document 1: Audit Finding (Oct 2) ---
Warehouse Zone C: Two exit signs had burned-out bulbs, and aisle 4 had stacked pallets blocking the fire hose.

--- Document 2: Corrective Action Plan (Oct 3) ---
1. Replace exit sign bulbs by Oct 4.
2. Relocate aisle 4 pallets to Zone D by Oct 5.

--- Document 3: Follow-Up Inspection (Oct 6) ---
All exit signs in Zone C are functioning. Aisle 4 is completely clear and fire hose access is unobstructed. Case closed.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q196', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-15', 'When was the initial safety audit conducted?', '[{"key":"A","text":"October 2"},{"key":"B","text":"October 3"},{"key":"C","text":"October 4"},{"key":"D","text":"October 6"}]', 'A', 'Audit ngày 2/10.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q197', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-15', 'What was wrong in Aisle 4?', '[{"key":"A","text":"Wet floor"},{"key":"B","text":"Pallets blocking the fire hose"},{"key":"C","text":"Broken exit door"},{"key":"D","text":"Missing extinguishers"}]', 'B', 'Các kiện hàng xếp chặn vòi chữa cháy.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q198', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-15', 'Where were the Aisle 4 pallets moved?', '[{"key":"A","text":"Zone A"},{"key":"B","text":"Zone B"},{"key":"C","text":"Zone D"},{"key":"D","text":"Loading Dock"}]', 'C', 'Chuyển sang Zone D.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q199', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-15', 'By what date were the exit sign bulbs scheduled for replacement?', '[{"key":"A","text":"October 2"},{"key":"B","text":"October 4"},{"key":"C","text":"October 5"},{"key":"D","text":"October 6"}]', 'B', 'Hạn thay bóng đèn là 4/10.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset02-q200', id, 'toeic', 'part7', 'pas-toeic-rset02-p7-15', 'What was the result of the October 6 inspection?', '[{"key":"A","text":"One issue remained"},{"key":"B","text":"A fine was issued"},{"key":"C","text":"All issues were resolved"},{"key":"D","text":"Zone C was closed"}]', 'C', 'Tất cả lỗi đã được khắc phục ("Case closed").', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- === Đề 03: Tài chính, Marketing & Du lịch (Chuẩn ETS 100 câu) ===
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q101', id, 'toeic', 'part5', NULL, 'The accounting team found a minor _______ between the bank statement and the ledger.', '[{"key":"A","text":"discrepancy"},{"key":"B","text":"discrepant"},{"key":"C","text":"discrepancies"},{"key":"D","text":"discrepantly"}]', 'A', 'Sau "a minor" cần danh từ số ít "discrepancy" (sự sai lệch).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q102', id, 'toeic', 'part5', NULL, 'Quarterly revenue increased _______ by 14 percent after launching our subscription plan.', '[{"key":"A","text":"steady"},{"key":"B","text":"steadily"},{"key":"C","text":"steadiness"},{"key":"D","text":"steadied"}]', 'B', 'Bổ nghĩa cho động từ "increased" cần trạng từ "steadily".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q103', id, 'toeic', 'part5', NULL, 'All invoices must be verified by a supervisor _______ payment is issued to the vendor.', '[{"key":"A","text":"before"},{"key":"B","text":"except"},{"key":"C","text":"despite"},{"key":"D","text":"within"}]', 'A', 'Liên từ "before" (trước khi thanh toán được phát hành).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q104', id, 'toeic', 'part5', NULL, 'Investors should review the annual financial report _______ before altering their portfolios.', '[{"key":"A","text":"careful"},{"key":"B","text":"carefully"},{"key":"C","text":"carefulness"},{"key":"D","text":"caring"}]', 'B', 'Bổ nghĩa cho "review" cần trạng từ "carefully".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q105', id, 'toeic', 'part5', NULL, 'If the audit _______ earlier than expected, the board meeting will move to Tuesday.', '[{"key":"A","text":"concludes"},{"key":"B","text":"concluded"},{"key":"C","text":"will conclude"},{"key":"D","text":"concluding"}]', 'A', 'Câu điều kiện loại 1: hiện tại đơn "concludes".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q106', id, 'toeic', 'part5', NULL, 'Operating costs remained _______ low throughout the first half of the fiscal year.', '[{"key":"A","text":"remark"},{"key":"B","text":"remarkable"},{"key":"C","text":"remarkably"},{"key":"D","text":"remarked"}]', 'C', 'Trước tính từ "low" cần trạng từ "remarkably".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q107', id, 'toeic', 'part5', NULL, 'Ms. Sato is responsible for _______ the quarterly tax filings for all three subsidiaries.', '[{"key":"A","text":"prepare"},{"key":"B","text":"preparing"},{"key":"C","text":"prepared"},{"key":"D","text":"preparation"}]', 'B', 'Sau giới từ "for" dùng V-ing "preparing".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q108', id, 'toeic', 'part5', NULL, 'Due to rising material prices, the board decided to _______ a three percent price adjustment.', '[{"key":"A","text":"implement"},{"key":"B","text":"hesitate"},{"key":"C","text":"withdraw"},{"key":"D","text":"postpone"}]', 'A', '"implement a price adjustment" (áp dụng điều chỉnh giá).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q109', id, 'toeic', 'part5', NULL, 'Guests wishing to extend their stay should notify the front desk _______ 11:00 A.M.', '[{"key":"A","text":"prior to"},{"key":"B","text":"in addition"},{"key":"C","text":"instead"},{"key":"D","text":"along"}]', 'A', '"prior to + mốc thời gian" (trước 11:00 sáng).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q110', id, 'toeic', 'part5', NULL, 'The complimentary airport shuttle departs from the lobby _______ thirty minutes.', '[{"key":"A","text":"every"},{"key":"B","text":"each of"},{"key":"C","text":"all"},{"key":"D","text":"several"}]', 'A', '"every thirty minutes" (mỗi 30 phút một chuyến).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q111', id, 'toeic', 'part5', NULL, 'The newly renovated spa offers a wide _______ of massage therapies and facials.', '[{"key":"A","text":"variety"},{"key":"B","text":"various"},{"key":"C","text":"varied"},{"key":"D","text":"vary"}]', 'A', 'Cụm cố định "a wide variety of".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q112', id, 'toeic', 'part5', NULL, 'Reservations canceled at least 48 hours before check-in qualify for a _______ refund.', '[{"key":"A","text":"complete"},{"key":"B","text":"completely"},{"key":"C","text":"completion"},{"key":"D","text":"completed"}]', 'A', 'Trước danh từ "refund" cần tính từ "complete" (hoàn tiền 100%).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q113', id, 'toeic', 'part5', NULL, 'Travelers _______ luggage exceeds the weight limit must pay an extra fee at the counter.', '[{"key":"A","text":"whose"},{"key":"B","text":"who"},{"key":"C","text":"whom"},{"key":"D","text":"which"}]', 'A', 'Đại từ quan hệ sở hữu "whose".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q114', id, 'toeic', 'part5', NULL, 'Our concierge can _______ restaurant reservations and theater tickets for hotel guests.', '[{"key":"A","text":"arrange"},{"key":"B","text":"attend"},{"key":"C","text":"resign"},{"key":"D","text":"manufacture"}]', 'A', '"arrange reservations" (đặt chỗ trước).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q115', id, 'toeic', 'part5', NULL, 'Our summer promotional campaign was _______ successful, attracting 15,000 subscribers.', '[{"key":"A","text":"remarkable"},{"key":"B","text":"remarkably"},{"key":"C","text":"remark"},{"key":"D","text":"remarks"}]', 'B', 'Trước tính từ "successful" cần trạng từ "remarkably".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q116', id, 'toeic', 'part5', NULL, 'The marketing director will _______ the new product line at next week’s trade expo.', '[{"key":"A","text":"unveil"},{"key":"B","text":"unveiling"},{"key":"C","text":"unveiled"},{"key":"D","text":"unveils"}]', 'A', 'Sau "will" dùng động từ nguyên mẫu "unveil" (ra mắt).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q117', id, 'toeic', 'part5', NULL, 'Customers spending over $100 will receive a free gift _______ supplies last.', '[{"key":"A","text":"while"},{"key":"B","text":"during"},{"key":"C","text":"unless"},{"key":"D","text":"despite"}]', 'A', 'Cụm "while supplies last" (trong khi quà vẫn còn).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q118', id, 'toeic', 'part5', NULL, 'To boost brand _______ among younger consumers, the agency launched short video ads.', '[{"key":"A","text":"aware"},{"key":"B","text":"awareness"},{"key":"C","text":"awares"},{"key":"D","text":"awaken"}]', 'B', 'Cụm danh từ "brand awareness" (nhận diện thương hiệu).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q119', id, 'toeic', 'part5', NULL, 'Sales representatives should follow up with leads _______ two days of a product demo.', '[{"key":"A","text":"within"},{"key":"B","text":"among"},{"key":"C","text":"until"},{"key":"D","text":"except"}]', 'A', '"within two days" (trong vòng 2 ngày).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q120', id, 'toeic', 'part5', NULL, 'Because the survey results were _______, the team scheduled additional focus groups.', '[{"key":"A","text":"inconclusive"},{"key":"B","text":"inconclusively"},{"key":"C","text":"conclusion"},{"key":"D","text":"conclude"}]', 'A', 'Sau "were" cần tính từ "inconclusive" (chưa ngã ngũ).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q121', id, 'toeic', 'part5', NULL, 'The retail chain expects holiday sales to surpass _______ of last year by 12 percent.', '[{"key":"A","text":"those"},{"key":"B","text":"that"},{"key":"C","text":"them"},{"key":"D","text":"they"}]', 'A', '"those" thay thế cho danh từ số nhiều "sales".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q122', id, 'toeic', 'part5', NULL, 'Clear product descriptions and verified reviews can _______ online conversion rates.', '[{"key":"A","text":"improve"},{"key":"B","text":"resign"},{"key":"C","text":"cancel"},{"key":"D","text":"obstruct"}]', 'A', '"improve conversion rates" (cải thiện tỷ lệ chuyển đổi).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q123', id, 'toeic', 'part5', NULL, 'Patients should arrive fifteen minutes _______ their scheduled appointment.', '[{"key":"A","text":"before"},{"key":"B","text":"since"},{"key":"C","text":"while"},{"key":"D","text":"among"}]', 'A', '"before their scheduled appointment" (trước giờ hẹn).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q124', id, 'toeic', 'part5', NULL, 'All medical records are kept strictly _______ under national privacy regulations.', '[{"key":"A","text":"confidential"},{"key":"B","text":"confidentially"},{"key":"C","text":"confidentiality"},{"key":"D","text":"confide"}]', 'A', 'Cấu trúc "keep + O + adj": "confidential" (bảo mật).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q125', id, 'toeic', 'part5', NULL, 'The dental plan covers 80% of cleanings, _______ orthodontic care is covered at 50%.', '[{"key":"A","text":"whereas"},{"key":"B","text":"therefore"},{"key":"C","text":"because"},{"key":"D","text":"unless"}]', 'A', '"whereas" (trong khi đó) dùng để đối chiếu.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q126', id, 'toeic', 'part5', NULL, 'The keynote speaker will deliver an opening address _______ the sustainability summit.', '[{"key":"A","text":"at"},{"key":"B","text":"on"},{"key":"C","text":"into"},{"key":"D","text":"among"}]', 'A', '"at the summit" (tại hội nghị thượng đỉnh).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q127', id, 'toeic', 'part5', NULL, 'Both firms signed a five-year pact to _______ develop clean energy solutions.', '[{"key":"A","text":"jointly"},{"key":"B","text":"joint"},{"key":"C","text":"join"},{"key":"D","text":"joining"}]', 'A', 'Trạng từ "jointly" (cùng hợp tác).', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q128', id, 'toeic', 'part5', NULL, 'Attendees registering before August 1 receive a _______ 20% early-bird discount.', '[{"key":"A","text":"substantial"},{"key":"B","text":"substantially"},{"key":"C","text":"substance"},{"key":"D","text":"substantiate"}]', 'A', 'Tính từ "substantial" (đáng kể) bổ nghĩa cho "discount".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q129', id, 'toeic', 'part5', NULL, 'Please silence all mobile phones _______ the panel discussion is in progress.', '[{"key":"A","text":"while"},{"key":"B","text":"during"},{"key":"C","text":"despite"},{"key":"D","text":"until"}]', 'A', 'Trước mệnh đề dùng liên từ "while".', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q130', id, 'toeic', 'part5', NULL, 'The contract negotiation succeeded after both sides agreed to _______ on delivery dates.', '[{"key":"A","text":"compromise"},{"key":"B","text":"hesitate"},{"key":"C","text":"resign"},{"key":"D","text":"withdraw"}]', 'A', '"compromise" (thỏa hiệp) hợp ngữ cảnh đàm phán.', 0, 0
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p6-1', id, 'toeic', 'part6', 'Part 6 — Passage 1: Hotel Welcome Note', 'Welcome to the Maplewood Resort!

Breakfast is served daily in the Garden Pavilion from 6:30 A.M. to 10:00 A.M. Please present your room key card to the host [1] _______ entering the dining area.

Our heated outdoor pool and fitness center are open until 10:00 P.M. [2] _______.

If you plan to explore nearby mountain trails, our front desk staff can provide [3] _______ maps and weather updates. Simply dial "0" on your room phone for [4] _______ assistance.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q131', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-1', 'Blank [1]', '[{"key":"A","text":"upon"},{"key":"B","text":"since"},{"key":"C","text":"between"},{"key":"D","text":"without"}]', 'A', '"upon + V-ing" (khi vừa bước vào).', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q132', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-1', 'Blank [2]', '[{"key":"A","text":"Fresh towels are available at the poolside attendant station."},{"key":"B","text":"The airport is forty miles west."},{"key":"C","text":"Our accounting office processes invoices on Tuesdays."},{"key":"D","text":"Please submit your résumé to HR."}]', 'A', 'Nối tiếp thông tin về hồ bơi.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q133', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-1', 'Blank [3]', '[{"key":"A","text":"complimentary"},{"key":"B","text":"compliment"},{"key":"C","text":"compliments"},{"key":"D","text":"complimented"}]', 'A', 'Tính từ "complimentary" (miễn phí).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q134', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-1', 'Blank [4]', '[{"key":"A","text":"immediate"},{"key":"B","text":"immediately"},{"key":"C","text":"immediacy"},{"key":"D","text":"most immediate"}]', 'A', 'Tính từ "immediate" (ngay lập tức).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p6-2', id, 'toeic', 'part6', 'Part 6 — Passage 2: Employee Benefits Update', 'To: All Full-Time Staff
From: Wellness Committee
Subject: Free On-Site Flu Vaccination Clinic

We have partnered with CityCare Medical to offer free flu vaccinations on campus next Wednesday, October 16. Nurses will be in Conference Room A from 9:00 A.M. to 3:00 P.M.

[1] _______. Walk-ins are also welcome, though those with appointments will be served first.

Please bring your employee badge and wear a short-sleeved shirt for [2] _______ access. If you have any medical questions, our nurses will gladly [3] _______ them before administering the vaccine. Thank you for helping keep our workplace [4] _______ this season.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q135', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-2', 'Blank [1]', '[{"key":"A","text":"To reserve a 10-minute time slot, please sign up on the HR portal by Monday."},{"key":"B","text":"The parking garage will be repaved next month."},{"key":"C","text":"All expense reports require manager approval."},{"key":"D","text":"Our cafeteria serves vegetarian options."}]', 'A', 'Câu sau nhắc tới "appointments", nên câu [1] hướng dẫn đặt lịch hẹn.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q136', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-2', 'Blank [2]', '[{"key":"A","text":"easy"},{"key":"B","text":"easily"},{"key":"C","text":"ease"},{"key":"D","text":"easiness"}]', 'A', 'Trước danh từ "access" cần tính từ "easy".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q137', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-2', 'Blank [3]', '[{"key":"A","text":"address"},{"key":"B","text":"addressing"},{"key":"C","text":"addressed"},{"key":"D","text":"addresses"}]', 'A', 'Sau "will gladly" dùng động từ nguyên mẫu "address".', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q138', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-2', 'Blank [4]', '[{"key":"A","text":"healthy"},{"key":"B","text":"health"},{"key":"C","text":"healthily"},{"key":"D","text":"healthiness"}]', 'A', 'Cấu trúc "keep + O + adj": "healthy".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p6-3', id, 'toeic', 'part6', 'Part 6 — Passage 3: Conference Invitation', 'Dear Partner,

You are invited to the 8th Annual Pacific Trade Forum at the Grand Meridian Convention Center on November 14–15. This year’s theme focuses on supply chain resilience and cross-border digital commerce.

Over 40 industry leaders will share insights through keynotes and interactive workshops. [1] _______.

To confirm attendance, please complete the online registration form [2] _______ October 30. Hotel rooms at the Meridian are available at a [3] _______ corporate rate for guests. We look forward to [4] _______ you in November.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q139', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-3', 'Blank [1]', '[{"key":"A","text":"A networking dinner will also be held on the evening of November 14."},{"key":"B","text":"Please submit your timesheet by Friday."},{"key":"C","text":"The third-floor printer needs toner."},{"key":"D","text":"Laboratory samples must be labeled."}]', 'A', 'Bổ sung hoạt động tiệc tối giao lưu trong khuôn khổ diễn đàn.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q140', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-3', 'Blank [2]', '[{"key":"A","text":"by"},{"key":"B","text":"until"},{"key":"C","text":"during"},{"key":"D","text":"since"}]', 'A', '"by October 30" (chậm nhất 30/10).', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q141', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-3', 'Blank [3]', '[{"key":"A","text":"reduced"},{"key":"B","text":"reduce"},{"key":"C","text":"reducing"},{"key":"D","text":"reduction"}]', 'A', 'Tính từ "reduced" (giá ưu đãi/giảm).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q142', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-3', 'Blank [4]', '[{"key":"A","text":"welcoming"},{"key":"B","text":"welcome"},{"key":"C","text":"welcomed"},{"key":"D","text":"welcomes"}]', 'A', '"look forward to + V-ing": "welcoming".', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p6-4', id, 'toeic', 'part6', 'Part 6 — Passage 4: Retail Store Relocation', 'Dear Valued Customer,

After twelve wonderful years on Elm Street, Oakwood Books is moving to a larger, brighter space at 450 Market Avenue! Our new flagship store opens on Saturday, May 2, featuring an expanded children’s section and an in-store café.

[1] _______. Our Elm Street shop will remain open through April 26 with 30% off all remaining stock.

All gift cards and loyalty points will transfer [2] _______ to the new location. Bring this postcard on opening weekend to receive a free canvas tote bag with any purchase of $35 or [3] _______. Thank you for your continued [4] _______!'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q143', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-4', 'Blank [1]', '[{"key":"A","text":"To celebrate the move, we are hosting a clearance sale before we close our old doors."},{"key":"B","text":"Please submit your tax return by April 15."},{"key":"C","text":"All delivery trucks must use the rear loading dock."},{"key":"D","text":"The annual shareholders meeting is in June."}]', 'A', 'Giới thiệu đợt giảm giá 30% được nhắc ngay ở câu sau.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q144', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-4', 'Blank [2]', '[{"key":"A","text":"automatically"},{"key":"B","text":"automatic"},{"key":"C","text":"automate"},{"key":"D","text":"automation"}]', 'A', 'Bổ nghĩa cho "transfer" cần trạng từ "automatically".', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q145', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-4', 'Blank [3]', '[{"key":"A","text":"more"},{"key":"B","text":"most"},{"key":"C","text":"many"},{"key":"D","text":"much"}]', 'A', 'Cụm "$35 or more" (từ 35 USD trở lên).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q146', id, 'toeic', 'part6', 'pas-toeic-rset03-p6-4', 'Blank [4]', '[{"key":"A","text":"support"},{"key":"B","text":"supporting"},{"key":"C","text":"supported"},{"key":"D","text":"supportive"}]', 'A', 'Sau "continued" cần danh từ "support" (sự ủng hộ).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-01', id, 'toeic', 'part7', 'Part 7 — Single 1: Restaurant Promotion', 'HARBOR BISTRO — EARLY DINNER SPECIAL
Order any two main entrées between 5:00 P.M. and 6:30 P.M. (Tuesday–Friday) and receive a complimentary dessert platter. Reservations recommended; mention "Harbor Early" when booking.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q147', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-01', 'How can diners get a free dessert platter?', '[{"key":"A","text":"By dining on Saturday"},{"key":"B","text":"By ordering two main entrées between 5:00 and 6:30 P.M."},{"key":"C","text":"By ordering takeout online"},{"key":"D","text":"By joining the loyalty club"}]', 'B', 'Gọi 2 món chính trong khung 5:00–6:30 P.M. từ thứ Ba đến thứ Sáu.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q148', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-01', 'What should guests do when reserving a table?', '[{"key":"A","text":"Pay a deposit"},{"key":"B","text":"Mention \"Harbor Early\""},{"key":"C","text":"Select desserts in advance"},{"key":"D","text":"Arrive at 4:30 P.M."}]', 'B', 'Nhắc mã "Harbor Early" khi đặt bàn.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-02', id, 'toeic', 'part7', 'Part 7 — Single 2: Bank Branch Notice', 'CREST BANK — HOLIDAY HOURS
Our downtown branch will close at 1:00 P.M. on Wednesday, December 24, and remain closed on Thursday, December 25. ATMs and mobile check deposits remain available 24/7. Regular hours resume Friday, December 26 at 9:00 A.M.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q149', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-02', 'When will the branch close early?', '[{"key":"A","text":"December 24 at 1:00 P.M."},{"key":"B","text":"December 25 at 9:00 A.M."},{"key":"C","text":"December 26 at 1:00 P.M."},{"key":"D","text":"Every Wednesday"}]', 'A', 'Đóng cửa sớm lúc 1:00 chiều ngày 24/12.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q150', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-02', 'Which service is still available on December 25?', '[{"key":"A","text":"In-person teller service"},{"key":"B","text":"ATM and mobile check deposits"},{"key":"C","text":"Safe-deposit box access"},{"key":"D","text":"Loan interviews"}]', 'B', 'ATM và nộp séc qua ứng dụng vẫn hoạt động 24/7.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-03', id, 'toeic', 'part7', 'Part 7 — Single 3: Flight Alert', 'SKYLINE AIRWAYS — GATE CHANGE
Flight SA-214 to Denver (scheduled departure 3:40 P.M.) has moved from Gate B12 to Gate B19. Boarding begins at 3:05 P.M. Please proceed to Gate B19 immediately.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q151', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-03', 'What changed for Flight SA-214?', '[{"key":"A","text":"Its destination"},{"key":"B","text":"Its departure time"},{"key":"C","text":"Its boarding gate"},{"key":"D","text":"Its airline carrier"}]', 'C', 'Đổi cổng từ B12 sang B19.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q152', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-03', 'When does boarding start?', '[{"key":"A","text":"3:05 P.M."},{"key":"B","text":"3:15 P.M."},{"key":"C","text":"3:40 P.M."},{"key":"D","text":"4:00 P.M."}]', 'A', 'Lên máy bay lúc 3:05 P.M.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-04', id, 'toeic', 'part7', 'Part 7 — Single 4: Loyalty Card Message', 'CITY TRANSIT PASS — AUTO-RELOAD
Your monthly transit pass ($85) is set to auto-reload on the 1st of each month. If your linked credit card expires, update it at citytransit.gov at least 3 days before the 1st to avoid interruption.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q153', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-04', 'How much is the monthly transit pass?', '[{"key":"A","text":"$35"},{"key":"B","text":"$50"},{"key":"C","text":"$85"},{"key":"D","text":"$100"}]', 'C', 'Vé tháng giá $85.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q154', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-04', 'When should expired cards be updated?', '[{"key":"A","text":"On the 1st of the month"},{"key":"B","text":"At least 3 days before the 1st"},{"key":"C","text":"Once a year"},{"key":"D","text":"At any subway booth"}]', 'B', 'Cập nhật ít nhất 3 ngày trước ngày mùng 1.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-05', id, 'toeic', 'part7', 'Part 7 — Single 5: Clinic Evening Hours', 'OAKRIDGE FAMILY CLINIC — EXTENDED HOURS
Beginning November 1, Oakridge Family Clinic will remain open until 8:00 P.M. on Tuesdays and Thursdays to better serve working patients. Regular hours (8:30 A.M.–5:00 P.M.) continue on Mondays, Wednesdays, and Fridays.
Lab testing closes at 7:00 P.M. on extended-hour evenings. Book online at oakridgeclinic.org.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q155', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-05', 'On which days does the clinic stay open until 8:00 P.M.?', '[{"key":"A","text":"Mon & Wed"},{"key":"B","text":"Tue & Thu"},{"key":"C","text":"Fri & Sat"},{"key":"D","text":"Every weekday"}]', 'B', 'Thứ Ba và thứ Năm mở tới 8:00 P.M.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q156', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-05', 'Why did the clinic extend its hours?', '[{"key":"A","text":"To accommodate daytime workers"},{"key":"B","text":"To offer Sunday care"},{"key":"C","text":"To train new nurses"},{"key":"D","text":"To remodel the lobby"}]', 'A', 'Để phục vụ tốt hơn bệnh nhân đi làm ban ngày.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q157', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-05', 'When does lab testing close on Thursdays?', '[{"key":"A","text":"5:00 P.M."},{"key":"B","text":"7:00 P.M."},{"key":"C","text":"7:30 P.M."},{"key":"D","text":"8:00 P.M."}]', 'B', 'Xét nghiệm đóng cửa lúc 7:00 P.M.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-06', id, 'toeic', 'part7', 'Part 7 — Single 6: Summit Agenda', 'GLOBAL ALLIANCE SUMMIT — DAY 1 (Hall A)
08:30–09:00 | Registration & Coffee (Lobby)
09:00–10:15 | Keynote: Green Logistics — Dr. Kenji Sato
10:30–12:00 | Panel: Vendor Risk — Moderated by Lisa Tran
12:00–13:30 | Executive Luncheon (Garden Ballroom)
13:30–15:00 | Breakout Sessions (Rooms 201–204)
15:15–16:30 | Contract Signing & Closing Remarks'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q158', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-06', 'Who moderates the 10:30 A.M. panel?', '[{"key":"A","text":"Dr. Kenji Sato"},{"key":"B","text":"Lisa Tran"},{"key":"C","text":"A guest speaker"},{"key":"D","text":"The host"}]', 'B', 'Lisa Tran điều phối phiên 10:30–12:00.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q159', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-06', 'Where is the Executive Luncheon held?', '[{"key":"A","text":"Hall A"},{"key":"B","text":"Lobby"},{"key":"C","text":"Garden Ballroom"},{"key":"D","text":"Room 201"}]', 'C', 'Tổ chức tại Garden Ballroom.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q160', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-06', 'What follows the Breakout Sessions?', '[{"key":"A","text":"Registration"},{"key":"B","text":"Keynote speech"},{"key":"C","text":"Luncheon"},{"key":"D","text":"Contract Signing & Closing Remarks"}]', 'D', 'Sau 15:00 là Contract Signing & Closing Remarks.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-07', id, 'toeic', 'part7', 'Part 7 — Single 7: Museum Exhibition', 'METRO ART MUSEUM — AUTUMN EXHIBITION
"Light & Architecture" runs from September 10 through December 20 in the West Wing. Timed-entry tickets ($18 adults; $12 students; free for members) must be reserved online in advance. Audio guides are included with every ticket at no extra cost.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q161', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-07', 'How long does the exhibition run?', '[{"key":"A","text":"One month"},{"key":"B","text":"About three months"},{"key":"C","text":"Six months"},{"key":"D","text":"One year"}]', 'B', 'Từ 10/9 đến 20/12 (khoảng hơn 3 tháng).', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q162', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-07', 'Who gets free admission?', '[{"key":"A","text":"Students"},{"key":"B","text":"Senior citizens"},{"key":"C","text":"Museum members"},{"key":"D","text":"Tourists"}]', 'C', 'Miễn phí cho thành viên bảo tàng.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q163', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-07', 'What is included with every ticket?', '[{"key":"A","text":"A printed catalog"},{"key":"B","text":"An audio guide"},{"key":"C","text":"Café discount"},{"key":"D","text":"Valet parking"}]', 'B', 'Audio guide đi kèm miễn phí với mọi vé.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-08', id, 'toeic', 'part7', 'Part 7 — Single 8: Airline Baggage Policy', 'PACIFIC WINGS — CARRY-ON & CHECKED BAGGAGE
Economy passengers may bring one carry-on bag (max 10 kg) plus one personal item (such as a backpack or laptop bag) at no charge. Checked bags up to 23 kg cost $35 each if paid online at least 24 hours before departure, or $50 at the airport counter.
Bags exceeding 23 kg incur an additional $75 overweight fee.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q164', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-08', 'What is the maximum weight for a free carry-on bag?', '[{"key":"A","text":"7 kg"},{"key":"B","text":"10 kg"},{"key":"C","text":"23 kg"},{"key":"D","text":"35 kg"}]', 'B', 'Hành lý xách tay tối đa 10 kg.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q165', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-08', 'How much is a checked bag if paid online in advance?', '[{"key":"A","text":"$24"},{"key":"B","text":"$35"},{"key":"C","text":"$50"},{"key":"D","text":"$75"}]', 'B', 'Trả trực tuyến trước 24h là $35.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q166', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-08', 'How can passengers save $15 on a checked bag?', '[{"key":"A","text":"Travel on weekdays"},{"key":"B","text":"Pay online at least 24 hours early"},{"key":"C","text":"Join the loyalty program"},{"key":"D","text":"Pack under 10 kg"}]', 'B', '$35 online so với $50 tại quầy (tiết kiệm $15).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q167', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-08', 'What is the fee for a bag weighing 26 kg?', '[{"key":"A","text":"Only $35"},{"key":"B","text":"An extra $75 overweight fee"},{"key":"C","text":"No extra fee"},{"key":"D","text":"$50 total"}]', 'B', 'Vượt 23 kg bị tính thêm phí quá cân $75.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-09', id, 'toeic', 'part7', 'Part 7 — Single 9: Investment Seminar', 'RETIREMENT PLANNING WORKSHOP
Hosted by Horizon Wealth Advisors — Saturday, October 10, 10:00 A.M.–12:30 P.M. at Central Library Auditorium.
Topics include index fund strategies, tax-advantaged accounts, and inflation protection. Attendance is free, but seating is limited to 80 guests. Register at horizonwealth.com/events. Light refreshments will be served at 9:30 A.M.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q168', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-09', 'Where will the workshop take place?', '[{"key":"A","text":"Horizon Wealth offices"},{"key":"B","text":"Central Library Auditorium"},{"key":"C","text":"Grand Hotel"},{"key":"D","text":"City Hall"}]', 'B', 'Tại Central Library Auditorium.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q169', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-09', 'How much does it cost to attend?', '[{"key":"A","text":"Free"},{"key":"B","text":"$20"},{"key":"C","text":"$50"},{"key":"D","text":"$80"}]', 'A', 'Tham dự miễn phí ("Attendance is free").', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q170', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-09', 'What is the maximum capacity?', '[{"key":"A","text":"40 guests"},{"key":"B","text":"60 guests"},{"key":"C","text":"80 guests"},{"key":"D","text":"100 guests"}]', 'C', 'Giới hạn 80 khách.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q171', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-09', 'What happens at 9:30 A.M.?', '[{"key":"A","text":"The keynote begins"},{"key":"B","text":"Light refreshments are served"},{"key":"C","text":"Doors close"},{"key":"D","text":"Tax forms are collected"}]', 'B', 'Phục vụ đồ ăn nhẹ lúc 9:30 sáng.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-10', id, 'toeic', 'part7', 'Part 7 — Single 10: Restaurant Review', 'DINING SPOTLIGHT: VERDE BISTRO
Opened just four months ago on Oak Avenue, Verde Bistro has quickly earned praise for its seasonal farm-to-table menu. Chef Marco Rossi sources vegetables from local growers within 30 miles of the city.
Standout dishes include roasted herb chicken and wild mushroom risotto. While walk-in tables are hard to find on weekends, weekday lunches offer quick service and a $22 prix-fixe menu.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q172', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-10', 'How long has Verde Bistro been open?', '[{"key":"A","text":"Two weeks"},{"key":"B","text":"Four months"},{"key":"C","text":"One year"},{"key":"D","text":"Four years"}]', 'B', 'Mở cửa cách đây 4 tháng.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q173', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-10', 'Where does Chef Rossi get his vegetables?', '[{"key":"A","text":"Imported from Italy"},{"key":"B","text":"Local farms within 30 miles"},{"key":"C","text":"A wholesale warehouse"},{"key":"D","text":"The restaurant’s rooftop"}]', 'B', 'Từ nông trại địa phương trong bán kính 30 dặm.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q174', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-10', 'What does the reviewer say about weekends?', '[{"key":"A","text":"Lunch is $22."},{"key":"B","text":"The menu is shorter."},{"key":"C","text":"Walk-in tables are scarce."},{"key":"D","text":"The chef is off duty."}]', 'C', 'Cuối tuần rất khó tìm bàn nếu không đặt trước.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q175', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-10', 'What is offered during weekday lunches?', '[{"key":"A","text":"Free dessert"},{"key":"B","text":"A $22 prix-fixe menu"},{"key":"C","text":"Live music"},{"key":"D","text":"Half-price risotto"}]', 'B', 'Bữa trưa ngày thường có thực đơn trọn gói $22.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-11', id, 'toeic', 'part7', 'Part 7 — Double 1: Hotel Booking & Guest Review', '--- Document 1: Booking #SI-774 ---
Seaside Inn | Guest: Clara Bennett | Room: Deluxe Ocean-View King
Check-in: Aug 12 (3:00 P.M.) | Check-out: Aug 15 (11:00 A.M.)
Rate: $180/night (includes breakfast & Wi-Fi) | Airport pickup: Aug 12, 2:15 P.M.

--- Document 2: Guest Review (Aug 16) ---
"My three-night stay was wonderful. The ocean view was breathtaking and the breakfast fruit was fresh. Only minor issue: the airport shuttle arrived 25 minutes late on Aug 12 due to highway traffic. Still, the front desk gave me a free late check-out at 1:00 P.M. on Aug 15."'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q176', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-11', 'How many nights did Ms. Bennett stay?', '[{"key":"A","text":"Two"},{"key":"B","text":"Three"},{"key":"C","text":"Four"},{"key":"D","text":"Five"}]', 'B', 'Từ 12/8 đến 15/8 là 3 đêm.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q177', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-11', 'What was included in the $180 rate?', '[{"key":"A","text":"Spa access"},{"key":"B","text":"Breakfast and Wi-Fi"},{"key":"C","text":"Dinner buffet"},{"key":"D","text":"Parking"}]', 'B', 'Bao gồm bữa sáng và Wi-Fi.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q178', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-11', 'What went wrong on August 12?', '[{"key":"A","text":"No ocean view"},{"key":"B","text":"Slow Wi-Fi"},{"key":"C","text":"Airport shuttle was 25 minutes late"},{"key":"D","text":"Breakfast was cold"}]', 'C', 'Xe đón sân bay trễ 25 phút.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q179', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-11', 'How did the hotel compensate her?', '[{"key":"A","text":"Refunded one night"},{"key":"B","text":"Upgraded her room"},{"key":"C","text":"Gave a 2-hour late check-out"},{"key":"D","text":"Sent a gift basket"}]', 'C', 'Cho trả phòng trễ lúc 1:00 P.M. (muộn 2 tiếng so với 11:00 A.M.).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q180', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-11', 'What did Ms. Bennett compliment?', '[{"key":"A","text":"Quiet street"},{"key":"B","text":"Ocean view and breakfast fruit"},{"key":"C","text":"Indoor pool"},{"key":"D","text":"Fast elevator"}]', 'B', 'Khen cảnh biển và trái cây bữa sáng.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-12', id, 'toeic', 'part7', 'Part 7 — Double 2: Ad Channel Table & VP Email', '--- Document 1: Q2 Ad Performance ---
Email Campaigns: $4,000 spent | 1,200 leads | $3.33/lead
Social Media Ads: $6,000 spent | 1,500 leads | $4.00/lead
Search Engine Ads: $5,000 spent | 800 leads | $6.25/lead
Print Flyers: $2,500 spent | 250 leads | $10.00/lead

--- Document 2: Email from Elena Rostova ---
For Q3, we will discontinue Print Flyers entirely and reallocate that $2,500 budget: $1,500 to Email Campaigns and $1,000 to Social Media Ads. Let''s review new creatives at Thursday''s 2:00 P.M. meeting.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q181', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-12', 'Which channel produced the most leads in Q2?', '[{"key":"A","text":"Email Campaigns"},{"key":"B","text":"Social Media Ads"},{"key":"C","text":"Search Engine Ads"},{"key":"D","text":"Print Flyers"}]', 'B', 'Social Media Ads đạt 1,500 leads.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q182', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-12', 'Which channel had the lowest cost per lead?', '[{"key":"A","text":"Email Campaigns"},{"key":"B","text":"Social Media Ads"},{"key":"C","text":"Search Engine Ads"},{"key":"D","text":"Print Flyers"}]', 'A', 'Email Campaigns chỉ $3.33/lead.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q183', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-12', 'What will happen to Print Flyers in Q3?', '[{"key":"A","text":"Budget doubled"},{"key":"B","text":"Discontinued"},{"key":"C","text":"Used at expos only"},{"key":"D","text":"Moved to Q4"}]', 'B', 'Ngừng hoàn toàn Print Flyers.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q184', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-12', 'What will the Q3 Email Campaigns budget be?', '[{"key":"A","text":"$4,000"},{"key":"B","text":"$5,000"},{"key":"C","text":"$5,500"},{"key":"D","text":"$6,500"}]', 'C', '$4,000 + $1,500 = $5,500.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q185', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-12', 'When is the creative review meeting?', '[{"key":"A","text":"Tuesday morning"},{"key":"B","text":"Wednesday afternoon"},{"key":"C","text":"Thursday at 2:00 P.M."},{"key":"D","text":"Friday noon"}]', 'C', 'Thứ Năm lúc 2:00 P.M.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-13', id, 'toeic', 'part7', 'Part 7 — Triple 1: Vision Plan, Claim Email & HR Reply', '--- Document 1: Vision Plan ---
Annual Eye Exam: 100% covered (in-network) | Eyeglasses: Up to $200/year | Frame Replacement: Once every 24 months.

--- Document 2: Email from Maya Okafor ---
I saw an in-network optometrist yesterday and ordered $260 glasses. I haven''t used my allowance this year, and my last frame replacement was 3 years ago. How much will I pay out of pocket?

--- Document 3: HR Reply ---
Hi Maya, You qualify for frame replacement since it has been over 24 months. Because your exam was in-network, it is 100% covered. Your $200 allowance applies to the $260 glasses, so your out-of-pocket cost is $60. The clinic bills us directly.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q186', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-13', 'What is covered 100% for in-network visits?', '[{"key":"A","text":"Designer frames"},{"key":"B","text":"Annual eye exam"},{"key":"C","text":"Contact lens solution"},{"key":"D","text":"Laser surgery"}]', 'B', 'Khám mắt hàng năm được chi trả 100%.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q187', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-13', 'How often are frames covered?', '[{"key":"A","text":"Every 6 months"},{"key":"B","text":"Every 12 months"},{"key":"C","text":"Every 24 months"},{"key":"D","text":"Every 36 months"}]', 'C', 'Mỗi 24 tháng một lần.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q188', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-13', 'Why is Ms. Okafor eligible for new frames?', '[{"key":"A","text":"Her last replacement was 3 years ago."},{"key":"B","text":"She paid a higher premium."},{"key":"C","text":"She is a manager."},{"key":"D","text":"It is her first year."}]', 'A', 'Lần thay trước cách đây 3 năm (> 24 tháng).', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q189', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-13', 'How much will Ms. Okafor pay out of pocket?', '[{"key":"A","text":"$0"},{"key":"B","text":"$60"},{"key":"C","text":"$100"},{"key":"D","text":"$200"}]', 'B', '$260 - $200 = $60.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q190', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-13', 'Does Ms. Okafor need to submit a receipt?', '[{"key":"A","text":"Yes, within 7 days"},{"key":"B","text":"Yes, to HR"},{"key":"C","text":"No, the clinic bills HR directly"},{"key":"D","text":"Only for the eye exam"}]', 'C', 'Phòng khám xuất hóa đơn trực tiếp cho công ty.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-14', id, 'toeic', 'part7', 'Part 7 — Triple 2: Partnership Release, Internal Email & Status Note', '--- Document 1: Press Release ---
Orion Tech & Pacific Solar signed a 3-year deal for smart energy systems across 120 warehouses. Orion supplies cloud software; Pacific Solar handles hardware & maintenance.

--- Document 2: Internal Email ---
Phase 1 begins in Singapore next month with 25 warehouses. Software team must finish the multilingual dashboard by the 15th.

--- Document 3: Engineering Update (14th) ---
The multilingual dashboard passed QA testing today—one day ahead of schedule—supporting English, Malay, and Mandarin.'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q191', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-14', 'How long is the partnership?', '[{"key":"A","text":"1 year"},{"key":"B","text":"2 years"},{"key":"C","text":"3 years"},{"key":"D","text":"5 years"}]', 'C', 'Thỏa thuận 3 năm.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q192', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-14', 'What is Pacific Solar’s role?', '[{"key":"A","text":"Cloud software"},{"key":"B","text":"Hardware installation and maintenance"},{"key":"C","text":"Warehouse leasing"},{"key":"D","text":"Marketing"}]', 'B', 'Lắp đặt phần cứng và bảo trì.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q193', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-14', 'How many warehouses are in Phase 1?', '[{"key":"A","text":"15"},{"key":"B","text":"25"},{"key":"C","text":"100"},{"key":"D","text":"120"}]', 'B', 'Giai đoạn 1 tại Singapore gồm 25 kho.', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q194', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-14', 'When did the dashboard finish QA testing?', '[{"key":"A","text":"On the 14th"},{"key":"B","text":"On the 15th"},{"key":"C","text":"Next month"},{"key":"D","text":"On Friday"}]', 'A', 'Hoàn tất vào ngày 14 (sớm 1 ngày so với hạn 15).', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q195', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-14', 'Which languages are supported in the dashboard?', '[{"key":"A","text":"English and French"},{"key":"B","text":"English, Malay, and Mandarin"},{"key":"C","text":"Japanese and Korean"},{"key":"D","text":"Spanish only"}]', 'B', 'Hỗ trợ tiếng Anh, tiếng Mã Lai và tiếng Quan Thoại.', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO passages (id, dataset_id, module, part, title, content_text)
SELECT 'pas-toeic-rset03-p7-15', id, 'toeic', 'part7', 'Part 7 — Triple 3: Tour Itinerary, Traveler Email & Agency Reply', '--- Document 1: Coastal Tour Itinerary ---
Day 1: Ferry to Emerald Island (9:00 A.M.), Lunch at Harbor Grill, Cliff Walk.
Day 2: Lighthouse Visit, Museum Tour, Return Ferry (4:30 P.M.).

--- Document 2: Traveler Email ---
Hi SunTrail Tours, I booked the Coastal Tour for June 8–9 (#ST-502). Can I swap the Day 2 Museum Tour for a kayak rental? Also, I have a nut allergy.

--- Document 3: Agency Reply ---
Dear Guest, We have noted your nut allergy for Harbor Grill. Kayaking is available on Day 2 for an extra $25 (payable at the dock).'
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q196', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-15', 'When does the return ferry depart on Day 2?', '[{"key":"A","text":"9:00 A.M."},{"key":"B","text":"12:00 P.M."},{"key":"C","text":"4:30 P.M."},{"key":"D","text":"6:00 P.M."}]', 'C', 'Phà về lúc 4:30 P.M. ngày 2.', 0, 1
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q197', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-15', 'What is the traveler’s booking reference?', '[{"key":"A","text":"#ST-502"},{"key":"B","text":"#ST-205"},{"key":"C","text":"#CI-809"},{"key":"D","text":"#HG-25"}]', 'A', 'Mã đặt tour là #ST-502.', 0, 2
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q198', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-15', 'What dietary requirement did the traveler mention?', '[{"key":"A","text":"Vegetarian"},{"key":"B","text":"Gluten-free"},{"key":"C","text":"Nut allergy"},{"key":"D","text":"Dairy-free"}]', 'C', 'Dị ứng các loại hạt ("nut allergy").', 0, 3
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q199', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-15', 'How much extra does kayaking cost?', '[{"key":"A","text":"Free"},{"key":"B","text":"$15"},{"key":"C","text":"$25"},{"key":"D","text":"$50"}]', 'C', 'Phụ phí $25.', 0, 4
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
INSERT INTO questions (id, dataset_id, module, topic_or_part, passage_id, question_text, options_json, correct_key, explanation, is_critical, order_in_passage)
SELECT 'q-toeic-rset03-q200', id, 'toeic', 'part7', 'pas-toeic-rset03-p7-15', 'Where should the traveler pay for kayaking?', '[{"key":"A","text":"Online in advance"},{"key":"B","text":"At Harbor Grill"},{"key":"C","text":"At the dock"},{"key":"D","text":"At the museum"}]', 'C', 'Thanh toán tại bến tàu ("payable at the dock").', 0, 5
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
