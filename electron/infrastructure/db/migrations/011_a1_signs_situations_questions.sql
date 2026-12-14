-- 011_a1_signs_situations_questions.sql: Bổ sung bộ câu hỏi Luyện tập Biển báo & Tình huống Sa hình A1

DELETE FROM questions WHERE id LIKE 'q-a1-ext-%';

-- 1. NHÓM CÂU HỎI BIỂN BÁO ĐƯỜNG BỘ (signs)
INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-01', id, 'a1', 'signs',
'Biển báo này có ý nghĩa gì?',
'[{"key":"A","text":"Đường cấm (cấm các loại phương tiện đi lại cả hai hướng, trừ xe ưu tiên)"},{"key":"B","text":"Cấm đi ngược chiều"},{"key":"C","text":"Đường dành cho người đi bộ"}]',
'A', 'Biển P.101 (hình tròn viền đỏ, nền trắng trống) là biển Đường cấm: cấm tất cả các loại phương tiện đi lại cả hai hướng, trừ xe ưu tiên theo quy định.', 0, 'sign:P.101'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-02', id, 'a1', 'signs',
'Khi gặp biển báo này, người điều khiển xe mô tô phải xử lý như thế nào?',
'[{"key":"A","text":"Được phép đi vào nếu không có xe ngược chiều"},{"key":"B","text":"Không được phép đi vào theo chiều đặt biển (Cấm đi ngược chiều)"},{"key":"C","text":"Chỉ cấm xe ô tô, xe máy được đi"}]',
'B', 'Biển P.102 (nền đỏ có vạch ngang trắng) là biển Cấm đi ngược chiều: cấm tất cả các loại xe (cơ giới và thô sơ) đi vào theo chiều đặt biển, trừ xe ưu tiên.', 0, 'sign:P.102'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-03', id, 'a1', 'signs',
'Biển báo này cấm loại phương tiện nào đi vào?',
'[{"key":"A","text":"Cấm xe mô tô (hai bánh, ba bánh)"},{"key":"B","text":"Cấm xe đạp và xe thô sơ"},{"key":"C","text":"Cấm tất cả các loại xe ô tô"}]',
'A', 'Biển P.104 là biển Cấm xe mô tô: cấm các loại xe mô tô (trừ xe ưu tiên theo quy định).', 0, 'sign:P.104'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-04', id, 'a1', 'signs',
'Biển báo dưới đây báo hiệu điều gì?',
'[{"key":"A","text":"Cấm quay đầu xe"},{"key":"B","text":"Cấm rẽ trái"},{"key":"C","text":"Chỉ được phép rẽ trái"}]',
'B', 'Biển P.123a có mũi tên rẽ trái bị gạch chéo đỏ: Cấm rẽ trái.', 0, 'sign:P.123a'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-05', id, 'a1', 'signs',
'Biển báo này có ý nghĩa gì?',
'[{"key":"A","text":"Cấm rẽ phải"},{"key":"B","text":"Cấm quay đầu xe"},{"key":"C","text":"Nơi quay đầu xe an toàn"}]',
'B', 'Biển P.124a có mũi tên quay đầu bị gạch chéo đỏ: Cấm quay đầu xe (không cấm rẽ trái).', 0, 'sign:P.124a'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-06', id, 'a1', 'signs',
'Gặp biển báo này, tốc độ tối đa cho phép xe cơ giới chạy là bao nhiêu?',
'[{"key":"A","text":"Tối thiểu 50 km/h"},{"key":"B","text":"Tối đa 50 km/h"},{"key":"C","text":"Từ 50 km/h trở lên"}]',
'B', 'Biển P.127 (hình tròn viền đỏ, số đen 50) là biển Tốc độ tối đa cho phép: không được chạy vượt quá 50 km/h.', 0, 'sign:P.127'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-07', id, 'a1', 'signs',
'Biển báo hình bát giác màu đỏ có chữ STOP yêu cầu người lái xe làm gì?',
'[{"key":"A","text":"Giảm tốc độ và đi chậm qua ngã tư"},{"key":"B","text":"Dừng lại trước vạch dừng hoặc trước biển báo, chỉ đi tiếp khi đảm bảo an toàn"},{"key":"C","text":"Bấm còi báo hiệu rồi đi thẳng"}]',
'B', 'Biển R.122 (STOP) buộc các xe cơ giới và thô sơ kể cả xe ưu tiên phải dừng lại trước biển hoặc trước vạch dừng.', 0, 'sign:R.122'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-08', id, 'a1', 'signs',
'Biển báo nguy hiểm này báo hiệu sắp tới đoạn đường như thế nào?',
'[{"key":"A","text":"Giao nhau với đường không ưu tiên"},{"key":"B","text":"Giao nhau với đường ưu tiên"},{"key":"C","text":"Đường bị thu hẹp về hai phía"}]',
'A', 'Biển W.207a (trục dọc đậm, nhánh ngang mảnh) báo hiệu sắp giao nhau với đường không ưu tiên — bạn đang đi trên đường ưu tiên.', 0, 'sign:W.207a'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-09', id, 'a1', 'signs',
'Khi gặp biển tam giác lộn ngược đỉnh hướng xuống dưới này, bạn phải làm gì?',
'[{"key":"A","text":"Được quyền đi trước qua nơi giao nhau"},{"key":"B","text":"Nhường đường cho xe đi trên đường ưu tiên qua nơi giao nhau"},{"key":"C","text":"Cấm rẽ phải ở ngã tư phía trước"}]',
'B', 'Biển W.208 (Giao nhau với đường ưu tiên): bạn đang ở đường nhánh không ưu tiên, phải nhường đường cho xe trên đường ưu tiên.', 0, 'sign:W.208'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-10', id, 'a1', 'signs',
'Biển báo này cảnh báo nguy hiểm gì phía trước?',
'[{"key":"A","text":"Giao nhau với đường sắt có rào chắn"},{"key":"B","text":"Đường có cầu hẹp"},{"key":"C","text":"Công trường đang thi công"}]',
'A', 'Biển W.210 (hình hàng rào trong tam giác vàng viền đỏ) báo hiệu Giao nhau với đường sắt có rào chắn.', 0, 'sign:W.210'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-11', id, 'a1', 'signs',
'Biển hiệu lệnh hình tròn nền xanh mũi tên trắng hướng thẳng có ý nghĩa gì?',
'[{"key":"A","text":"Đường một chiều"},{"key":"B","text":"Các xe chỉ được đi thẳng (trừ xe ưu tiên)"},{"key":"C","text":"Bắt đầu đường ưu tiên"}]',
'B', 'Biển R.301a (hình tròn nền xanh) là Biển hiệu lệnh: các xe chỉ được đi thẳng. (Phân biệt với biển I.407a hình vuông xanh là Đường một chiều).', 0, 'sign:R.301a'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sign-12', id, 'a1', 'signs',
'Biển hình thoi nền vàng viền trắng này có ý nghĩa gì?',
'[{"key":"A","text":"Bắt đầu đường ưu tiên"},{"key":"B","text":"Hết đoạn đường ưu tiên"},{"key":"C","text":"Khu vực cấm đỗ xe"}]',
'A', 'Biển I.401 là biển chỉ dẫn Bắt đầu đường ưu tiên: các xe trên đường này được quyền ưu tiên đi trước khi qua nơi giao nhau.', 0, 'sign:I.401'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- 2. NHÓM CÂU HỎI SA HÌNH & TÌNH HUỐNG (situations)
INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-01', id, 'a1', 'situations',
'Trong tình huống ngã tư đồng cấp không có vòng xuyến như hình minh họa, xe nào được quyền đi trước?',
'[{"key":"A","text":"Xe của bạn được đi trước"},{"key":"B","text":"Xe bên phải (Đi 1) được đi trước vì bên phải của xe bạn đang vướng"},{"key":"C","text":"Xe nào bấm còi trước thì đi trước"}]',
'B', 'Tại nơi giao nhau không có báo hiệu vòng xuyến, áp dụng quy tắc "Tứ hướng": phải nhường đường cho xe đi đến từ bên phải.', 0, 'diagram:intersection-right'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-02', id, 'a1', 'situations',
'Tại nơi đường giao nhau có báo hiệu đi theo vòng xuyến như hình, bạn phải nhường đường cho xe nào?',
'[{"key":"A","text":"Nhường đường cho xe đi bên trái (đang đi trong vòng xuyến)"},{"key":"B","text":"Nhường đường cho xe đi từ bên phải"},{"key":"C","text":"Không phải nhường xe nào"}]',
'A', 'Khi có biển báo hiệu đi theo vòng xuyến (R.303), người lái xe phải nhường đường cho xe đi đến từ bên trái.', 0, 'diagram:roundabout'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-03', id, 'a1', 'situations',
'Tại ngã tư có biển W.208 (tam giác lộn ngược) trước mặt bạn và xe cứu thương đang hú còi ưu tiên đi tới, thứ tự đi đúng là gì?',
'[{"key":"A","text":"Xe của bạn đi trước vì gần ngã tư hơn"},{"key":"B","text":"Xe cứu thương đi trước, xe của bạn phải dừng lại nhường đường"},{"key":"C","text":"Hai xe cùng đi song song qua ngã tư"}]',
'B', 'Theo quy tắc 5 bước sa hình: Xe cứu thương là xe ưu tiên (Nhì ưu) và bạn còn gặp biển giao với đường ưu tiên W.208 nên phải nhường đường tuyệt đối.', 0, 'sign:W.208'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-04', id, 'a1', 'situations',
'Khi đi trên đường có cắm biển này vào trời mưa lớn, người lái xe mô tô cần xử lý tình huống thế nào?',
'[{"key":"A","text":"Giảm tốc độ, giữ khoảng cách an toàn lớn hơn và tránh phanh gấp"},{"key":"B","text":"Bóp chặt phanh trước để dừng thật nhanh"},{"key":"C","text":"Tăng ga đi nhanh cho qua đoạn đường trơn"}]',
'A', 'Biển W.222a cảnh báo Đường trơn. Phải giảm ga, giữ khoảng cách an toàn và phanh đều cả hai phanh để tránh trượt bánh.', 0, 'sign:W.222a'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-05', id, 'a1', 'situations',
'Trong khu vực có biển báo hiệu lệnh R.303 đặt trước ngã tư, xe mô tô muốn rẽ trái phải đi như thế nào?',
'[{"key":"A","text":"Rẽ tắt trực tiếp sang trái trước đảo giao thông"},{"key":"B","text":"Đi vòng theo chiều mũi tên quanh đảo giao thông (ngược chiều kim đồng hồ) rồi rẽ trái"},{"key":"C","text":"Quay đầu lại ngay trước vòng xuyến"}]',
'B', 'Biển R.303 buộc mọi xe phải chạy vòng theo đảo an toàn ngược chiều kim đồng hồ và nhường đường cho xe đi bên trái.', 0, 'sign:R.303'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-06', id, 'a1', 'situations',
'Tại ngã tư có Cảnh sát giao thông giơ tay thẳng đứng, đồng thời đèn tín hiệu đang bật màu xanh, người lái xe phải chấp hành hiệu lệnh nào?',
'[{"key":"A","text":"Đi tiếp vì đèn đang màu xanh"},{"key":"B","text":"Chấp hành hiệu lệnh của Cảnh sát giao thông: tất cả các hướng dừng lại (trừ xe đã vào giao lộ)"},{"key":"C","text":"Chỉ nhường cho xe rẽ phải"}]',
'B', 'Thứ tự hiệu lực cao nhất là Người điều khiển giao thông (CSGT) → Đèn tín hiệu → Biển báo → Vạch kẻ đường.', 0, NULL
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-07', id, 'a1', 'situations',
'Thứ tự ưu tiên của các loại xe ưu tiên khi làm nhiệm vụ khẩn cấp qua nơi giao nhau là gì?',
'[{"key":"A","text":"Cứu thương → Công an → Quân sự → Cứu hỏa"},{"key":"B","text":"Cứu hỏa → Quân sự → Công an → Cứu thương"},{"key":"C","text":"Công an → Cứu hỏa → Cứu thương → Quân sự"}]',
'B', 'Ghi nhớ mẹo "Hỏa – Quân – Công – Thương": Xe chữa cháy đi trước tiên, tiếp theo là Quân sự, Công an, rồi mới đến Cứu thương.', 0, NULL
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path)
SELECT 'q-a1-ext-sit-08', id, 'a1', 'situations',
'Khi tới đường giao nhau cùng mức với đường sắt có biển W.210 và rào chắn đang hạ xuống, người lái xe mô tô phải làm gì?',
'[{"key":"A","text":"Cố lách qua khe hở rào chắn trước khi tàu tới"},{"key":"B","text":"Dừng lại ngay, giữ khoảng cách tối thiểu 5m tính từ ray gần nhất"},{"key":"C","text":"Dắt xe lên vỉa hè đi vòng qua"}]',
'B', 'Phương tiện đường sắt được quyền ưu tiên tuyệt đối. Khi rào chắn đang đóng hoặc có chuông đèn báo, phải dừng cách ray gần nhất tối thiểu 5m.', 1, 'sign:W.210'
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
