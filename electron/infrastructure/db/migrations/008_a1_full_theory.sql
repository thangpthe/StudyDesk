-- 008_a1_full_theory.sql: Nạp đầy đủ tài liệu lý thuyết ôn thi Bằng lái xe máy A1 theo 5 chủ đề

DELETE FROM learning_materials WHERE id LIKE 'mat-a1-%';

-- 1. QUY TẮC GIAO THÔNG (regulations)
INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-reg-01', id, 'a1', 'regulations', '1.1 Khái niệm cơ bản về đường bộ & làn đường',
'• Phần đường xe chạy: Là phần của đường bộ được sử dụng cho các phương tiện giao thông qua lại.
• Làn đường: Là một phần của phần đường xe chạy được chia theo chiều dọc của đường, có đủ bề rộng cho xe chạy an toàn.
• Vạch kẻ đường: Là vạch chỉ sự phân chia làn đường, vị trí hoặc hướng đi, vị trí dừng lại.
  - Vạch nét đứt: Được phép đè vạch, chuyển làn khi an toàn.
  - Vạch nét liền: Không được phép lấn làn, đè vạch.
• Đường ưu tiên: Là đường mà trên đó phương tiện tham gia giao thông đường bộ được các phương tiện giao thông đến từ hướng khác nhường đường khi qua nơi đường giao nhau, được cắm biển báo hiệu đường ưu tiên.', 1
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, media_paths_json, sort_order)
SELECT 'mat-a1-reg-02', id, 'a1', 'regulations', '1.2 Quy tắc nhường đường & chuyển hướng',
'• Tại nơi đường giao nhau KHÔNG có báo hiệu đi theo vòng xuyến: Phải nhường đường cho xe đi đến từ bên PHẢI.
• Tại nơi đường giao nhau CÓ báo hiệu đi theo vòng xuyến: Phải nhường đường cho xe đi bên TRÁI.
• Trên đường không ưu tiên giao với đường ưu tiên: Phải nhường đường cho xe đi trên đường ưu tiên hoặc đường chính từ bất kỳ hướng nào tới.
• Khi chuyển hướng (rẽ trái, rẽ phải, quay đầu):
  1. Giảm tốc độ và có tín hiệu báo hướng rẽ (xi nhan).
  2. Quan sát gương chiếu hậu, nhường đường cho người đi bộ, người đi xe đạp đang đi trên phần đường dành cho họ và các xe đi ngược chiều.
  3. Chỉ cho xe chuyển hướng khi quan sát thấy không gây trở ngại hoặc nguy hiểm cho người và phương tiện khác.',
'["diagram:intersection-right","diagram:roundabout"]', 2
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-reg-03', id, 'a1', 'regulations', '1.3 Tốc độ tối đa & khoảng cách an toàn',
'• Trong khu vực đông dân cư (trừ đường cao tốc):
  - Đường đôi (có dải phân cách giữa) hoặc đường một chiều có từ 2 làn xe cơ giới trở lên: Tối đa 60 km/h.
  - Đường hai chiều không có dải phân cách giữa hoặc đường một chiều có 1 làn xe cơ giới: Tối đa 50 km/h.
• Ngoài khu vực đông dân cư (xe mô tô hai bánh, ba bánh):
  - Đường đôi hoặc đường một chiều có từ 2 làn xe cơ giới trở lên: Tối đa 70 km/h.
  - Đường hai chiều hoặc đường một chiều có 1 làn xe cơ giới: Tối đa 60 km/h.
• Xe gắn máy (dung tích dưới 50cc hoặc xe máy điện công suất tương đương): Tối đa không quá 40 km/h.
• Khi trời mưa, có sương mù, mặt đường trơn trượt, đường có địa hình quanh co, đèo dốc: Phải giảm tốc độ thấp hơn tốc độ tối đa cho phép và giữ khoảng cách an toàn lớn hơn bình thường.', 3
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-reg-04', id, 'a1', 'regulations', '1.4 Độ tuổi, giấy tờ & nồng độ cồn',
'• Độ tuổi lái xe:
  - Người đủ 16 tuổi trở lên được lái xe gắn máy (dưới 50cc).
  - Người đủ 18 tuổi trở lên được lái xe mô tô hai bánh, ba bánh từ 50cc trở lên (hạng A1/A).
• Giấy tờ bắt buộc mang theo khi tham gia giao thông:
  1. Giấy đăng ký xe (cà vẹt xe).
  2. Giấy phép lái xe phù hợp với loại xe đang điều khiển.
  3. Giấy chứng nhận bảo hiểm trách nhiệm dân sự của chủ xe cơ giới còn hiệu lực.
• Nồng độ cồn: Nghiêm cấm tuyệt đối người điều khiển xe mô tô, xe gắn máy tham gia giao thông khi trong máu hoặc hơi thở có nồng độ cồn (mức 0 tuyệt đối).', 4
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-reg-05', id, 'a1', 'regulations', '1.5 Vượt xe, đèn còi & chở người/hàng hóa',
'• Vượt xe: Xe xin vượt chỉ được vượt khi không có chướng ngại vật phía trước, không có xe chạy ngược chiều, xe chạy trước không có tín hiệu vượt xe khác và đã tránh về bên phải. Phải vượt về bên TRÁI (trừ trường hợp xe phía trước đang rẽ trái hoặc có tín hiệu rẽ trái, hoặc xe chuyên dùng đang làm việc không thể vượt bên trái).
• Chở người trên xe mô tô hai bánh: Chỉ được chở tối đa 1 người, trừ các trường hợp sau được chở tối đa 2 người:
  - Chở người bệnh đi cấp cứu.
  - Áp giải người có hành vi vi phạm pháp luật.
  - Trẻ em dưới 14 tuổi.
• Đội mũ bảo hiểm: Cả người lái và người ngồi sau bắt buộc phải đội mũ bảo hiểm và cài quai đúng quy cách.', 5
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- 2. BIỂN BÁO ĐƯỜNG BỘ (signs)
INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, media_paths_json, sort_order)
SELECT 'mat-a1-sign-01', id, 'a1', 'signs', '2.1 Nhóm Biển báo cấm (Hình tròn, viền đỏ, nền trắng)',
'• Đặc điểm nhận dạng: Hình tròn, viền đỏ, nền trắng, hình vẽ màu đen (trừ một số biển đặc biệt như Biển STOP hình bát giác, Biển Cấm đi ngược chiều nền đỏ có gạch ngang trắng).
• Các biển cấm hay gặp trong đề A1:
  - Cấm đi ngược chiều: Nền đỏ, gạch ngang màu trắng ở giữa.
  - Đường cấm: Hình tròn viền đỏ, nền trắng trống (cấm tất cả các loại phương tiện đi lại cả hai hướng, trừ xe ưu tiên).
  - Cấm xe mô tô: Có hình xe máy bên trong (cấm xe mô tô hai bánh, ba bánh; không cấm xe gắn máy dưới 50cc nếu không có biển riêng).
  - Cấm rẽ trái / Cấm rẽ phải: Chú ý quy tắc mới — biển "Cấm rẽ trái" KHÔNG còn mặc nhiên cấm quay đầu nếu không đặt biển cấm quay đầu (và ngược lại, cần nhìn đúng hình vẽ trên biển).
  - Hạn chế tốc độ tối đa: Hình tròn viền đỏ, số đen ở giữa (không được chạy vượt quá trị số ghi trên biển).',
'["sign:P.101","sign:P.102","sign:P.104","sign:P.123a","sign:P.124a","sign:P.127","sign:R.122"]', 10
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, media_paths_json, sort_order)
SELECT 'mat-a1-sign-02', id, 'a1', 'signs', '2.2 Nhóm Biển báo nguy hiểm (Tam giác đều, viền đỏ, nền vàng)',
'• Đặc điểm nhận dạng: Hình tam giác đều, viền đỏ, nền màu vàng, hình vẽ màu đen báo trước tính chất nguy hiểm trên đường để người lái chủ động phòng ngừa.
• Các biển nguy hiểm thường thi:
  - Giao nhau với đường không ưu tiên: Trục dọc to đậm, có nhánh nhỏ cắt ngang (bạn đang trên đường ưu tiên).
  - Giao nhau với đường ưu tiên: Tam giác lộn ngược đỉnh xuống dưới (bạn phải nhường đường).
  - Giao nhau với đường hai chiều: Hai mũi tên ngược chiều thẳng đứng.
  - Giao nhau với đường sắt có rào chắn (hình hàng rào) / không có rào chắn (hình đầu tàu hỏa).
  - Đường trơn trượt, Dốc xuống nguy hiểm, Công trường đang thi công, Trẻ em qua đường.',
'["sign:W.207a","sign:W.208","sign:W.210","sign:W.222a"]', 11
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, media_paths_json, sort_order)
SELECT 'mat-a1-sign-03', id, 'a1', 'signs', '2.3 Biển hiệu lệnh & Biển chỉ dẫn (Nền xanh lam)',
'• Biển hiệu lệnh (Hình tròn, nền xanh lam, hình vẽ trắng): Bắt buộc người tham gia giao thông phải thi hành.
  - Hướng đi phải theo (chỉ đi thẳng, chỉ rẽ phải, rẽ trái...).
  - Nơi giao nhau chạy theo vòng xuyến (mũi tên xoay vòng tròn ngược chiều kim đồng hồ).
  - Đường dành cho xe thô sơ / người đi bộ.
  - Tốc độ tối thiểu cho phép (xe không được chạy chậm hơn trị số trên biển).
• Biển chỉ dẫn (Hình vuông hoặc chữ nhật, nền xanh lam): Hướng dẫn hướng đi hoặc thông tin cần thiết.
  - Bắt đầu đường ưu tiên (hình thoi nền vàng viền trắng).
  - Đường một chiều (mũi tên trắng thẳng đứng trong hình vuông xanh).
  - Khu vực đông dân cư / Hết khu vực đông dân cư.',
'["sign:R.301a","sign:R.303","sign:I.401","sign:I.407a"]', 12
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-sign-04', id, 'a1', 'signs', '2.4 Biển phụ & mẹo phân biệt các biển dễ nhầm',
'• Biển phụ (Hình chữ nhật nền trắng, chữ/hình đen đặt dưới biển chính): Thuyết minh bổ sung phạm vi áp dụng, thời gian, khoảng cách hoặc loại xe cho biển chính.
  - Mũi tên chỉ hướng + khoảng cách (ví dụ "500m"): Đoạn đường phía trước có hiệu lực.
  - Hình chiếc xe dưới biển cấm: Biển chính chỉ áp dụng cho loại xe vẽ trên biển phụ.
• Mẹo tránh nhầm trong đề A1:
  - Phân biệt "Đường ưu tiên" (hình thoi vàng) vs "Giao nhau với đường không ưu tiên" (tam giác viền đỏ nền vàng).
  - Phân biệt "Biển hiệu lệnh" (hình tròn xanh — PHẢI theo) vs "Biển chỉ dẫn" (hình vuông/chữ nhật xanh — HƯỚNG DẪN).', 13
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- 3. SA HÌNH & TÌNH HUỐNG (situations)
INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, media_paths_json, sort_order)
SELECT 'mat-a1-sit-01', id, 'a1', 'situations', '3.1 Quy tắc 5 bước giải nhanh Sa hình A1',
'Khi gặp câu hỏi sa hình (thứ tự xe đi thế nào là đúng quy tắc giao thông), áp dụng đúng 5 bước theo thứ tự ưu tiên từ 1 đến 5:
1. NHẤT CHỚM (Xe đã vào giao lộ): Xe nào đã đi vào trong phạm vi ngã tư/giao lộ trước thì được quyền đi trước.
2. NHÌ ƯU (Xe ưu tiên): Thứ tự xe ưu tiên:
   Hỏa (Cứu hỏa) → Quân (Quân sự) → Công (Công an) → Thương (Cứu thương) → Hộ đê / Khắc phục sự cố.
3. TAM ĐƯỜNG (Đường ưu tiên): Xe nằm trên đường có biển báo "Đường ưu tiên" hoặc "Giao nhau với đường không ưu tiên" được đi trước.
4. TỨ HƯỚNG (Quyền bên phải không vướng): Nếu các xe cùng cấp đường, xét xe nào bên PHẢI không có xe khác đang đi tới thì được đi trước (nếu có biển vòng xuyến thì nhường bên trái).
5. NGŨ HƯỚNG ĐI (Hướng rẽ): Rẽ phải → Đi thẳng → Rẽ trái.',
'["sign:I.401","sign:W.207a","diagram:intersection-right","diagram:roundabout"]', 20
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-sit-02', id, 'a1', 'situations', '3.2 Xử lý tình huống có CSGT & đèn tín hiệu',
'• Thứ tự hiệu lực của hệ thống báo hiệu đường bộ (từ cao xuống thấp):
  1. Hiệu lệnh của người điều khiển giao thông (Cảnh sát giao thông).
  2. Hiệu lệnh của đèn tín hiệu giao thông.
  3. Hiệu lệnh của biển báo hiệu.
  4. Hiệu lệnh của vạch kẻ đường.
• Quy tắc tay CSGT:
  - Giơ tay thẳng đứng: Tất cả các hướng đều phải dừng lại (trừ xe đã vào trong giao lộ được đi tiếp).
  - Giang ngang hai tay hoặc một tay: Xe phía trước và phía sau CSGT phải dừng lại; xe bên phải và bên trái được đi tất cả các hướng.', 21
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-sit-03', id, 'a1', 'situations', '3.3 Bẫy xe vi phạm trong đề Sa hình',
'• Luôn nhìn kỹ biển báo cấm, đèn tín hiệu và mũi tên chỉ hướng trên làn đường trước khi chọn thứ tự xe đi!
• Nếu một xe đang đứng ở làn có mũi tên chỉ rẽ trái nhưng lại bật xi nhan đi thẳng, hoặc đi vào làn có biển cấm loại xe đó → Xe đó VI PHẠM quy tắc giao thông.
• Với câu hỏi "Xe nào chấp hành đúng" hoặc "Xe nào vi phạm":
  - Đèn đỏ mà đi thẳng / rẽ trái (không có biển phụ cho phép) → Vi phạm.
  - Đèn xanh ở làn đi thẳng nhưng lại rẽ trái → Vi phạm sai làn.
  - Vượt xe trên cầu hẹp, nơi đường giao nhau, đường vòng khuất tầm nhìn → Vi phạm.', 22
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- 4. KỸ THUẬT LÁI XE (techniques)
INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-tech-01', id, 'a1', 'techniques', '4.1 Kỹ thuật phanh & giữ thăng bằng an toàn',
'• Khi giảm tốc độ hoặc dừng xe mô tô:
  - Giảm ga về hết, sử dụng đồng thời cả phanh trước và phanh sau (tăng dần lực phanh, không bóp phanh trước đột ngột khi đang vào cua hoặc trên đường trơn để tránh trượt ngã).
  - Với xe số: Kết hợp phanh với về số thấp để tận dụng lực hãm của động cơ, đặc biệt khi xuống dốc dài.
• Khi qua đường vòng, đoạn đường cua:
  - Giảm tốc độ trước khi vào cua, giữ đều ga trong cua và chỉ tăng tốc nhẹ khi đã thoát cua.', 30
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-tech-02', id, 'a1', 'techniques', '4.2 Điều khiển xe trời mưa, ban đêm & điểm mù',
'• Khi đi ban đêm hoặc trời mưa to, sương mù:
  - Bật đèn chiếu gần (cos), không bật đèn chiếu xa (pha) trong khu đông dân cư hoặc khi có xe đi ngược chiều để tránh gây chói mắt.
  - Giảm tốc độ, giữ khoảng cách an toàn lớn hơn bình thường, tránh phanh gấp trên vạch sơn ướt hoặc nắp cống kim loại.
• Tránh điểm mù của xe lớn (xe tải, xe buýt, container):
  - Không đi sát ngay phía sau, ngay trước đầu hoặc bám sát hai bên hông xe lớn trong thời gian dài.
  - Khi cần vượt, bật tín hiệu rõ ràng và vượt dứt khoát khi đủ tầm nhìn an toàn.', 31
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-tech-03', id, 'a1', 'techniques', '4.3 Kiểm tra xe & xử lý tình huống khẩn cấp',
'• Kiểm tra xe trước khi khởi hành:
  - Kiểm tra áp suất lốp, độ mòn gai lốp, phanh trước/sau, đèn chiếu sáng, đèn xi nhan, còi và gương chiếu hậu.
• Khi quay đầu xe:
  - Bật tín hiệu báo rẽ, giảm tốc độ, quan sát cả phía trước và phía sau qua gương chiếu hậu; chỉ quay đầu tại nơi được phép, không quay đầu trên phần đường dành cho người đi bộ, trên cầu, đầu cầu, đường hầm hoặc nơi đường bộ giao nhau cùng mức với đường sắt.', 32
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

-- 5. CÂU ĐIỂM LIỆT (critical)
INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-crit-01', id, 'a1', 'critical', '5.1 Hành vi bị nghiêm cấm tuyệt đối (Điểm liệt)',
'Trong đề thi sát hạch A1, sai 1 câu điểm liệt sẽ bị đánh KHÔNG ĐẠT trực tiếp. Cần ghi nhớ các hành vi bị NGHIÊM CẤM tuyệt đối:
• Điều khiển xe khi trong máu hoặc hơi thở có nồng độ cồn, hoặc có chất ma túy.
• Sử dụng ô (dù), điện thoại di động hoặc thiết bị âm thanh (trừ thiết bị trợ thính) khi đang lái xe mô tô, xe gắn máy.
• Buông cả hai tay, đi xe bằng một bánh, lạng lách, đánh võng, đua xe trái phép.
• Giao xe cơ giới, xe máy chuyên dùng cho người không đủ điều kiện (chưa đủ tuổi, không có GPLX phù hợp) điều khiển tham gia giao thông.
• Bỏ trốn sau khi gây tai nạn để trốn tránh trách nhiệm; cố ý không cứu giúp người bị tai nạn giao thông khi có điều kiện.', 40
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-crit-02', id, 'a1', 'critical', '5.2 Tình huống nguy hiểm tại đường sắt & cao tốc',
'• Đường bộ giao nhau cùng mức với đường sắt:
  - Phương tiện giao thông đường sắt được quyền ưu tiên đi trước tuyệt đối.
  - Khi có chuông báo, đèn đỏ hoặc rào chắn đang dịch chuyển/đã đóng: PHẢI dừng lại ngay, giữ khoảng cách an toàn tối thiểu 5m tính từ ray gần nhất (không được cố vượt).
• Đường cao tốc:
  - Xe mô tô, xe gắn máy, xe thô sơ, người đi bộ KHÔNG được phép đi vào đường cao tốc (trừ người/xe phục vụ quản lý, bảo trì đường cao tốc).
• Khi xe bị hỏng trên đường giao nhau với đường sắt: Nhanh chóng đưa người và xe ra khỏi phạm vi đường sắt, đồng thời báo hiệu khẩn cấp cho tàu dừng lại.', 41
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-a1-crit-03', id, 'a1', 'critical', '5.3 Mẹo làm chắc chắn đúng 100% nhóm câu Điểm liệt',
'• Khi gặp câu hỏi về hành vi nguy hiểm (uống rượu bia, dùng điện thoại, dùng ô, đua xe, lạng lách, chở quá tải, đi vào cao tốc, vượt rào chắn tàu hỏa):
  → Chọn ngay đáp án có cụm từ "Bị nghiêm cấm" hoặc "Không được phép".
• Khi gặp câu hỏi "Người lái xe phải làm gì khi...":
  → Chọn đáp án thể hiện sự an toàn cao nhất: "Giảm tốc độ", "Dừng lại nhường đường", "Quan sát an toàn".
• Tuyệt đối không chọn các đáp án mang tính chủ quan như "Chỉ cấm vào ban đêm", "Được phép nếu đi chậm", "Tăng tốc vượt nhanh qua".', 42
FROM datasets WHERE module = 'a1' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
