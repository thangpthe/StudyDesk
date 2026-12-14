INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-grammar-01', id, 'toeic', 'grammar', 'Từ loại trong Part 5',
'Xác định vị trí trống cần danh từ, động từ, tính từ hay trạng từ.\n\n• a/an/the + danh từ\n• be + tính từ\n• động từ + trạng từ\n• giới từ + danh từ hoặc V-ing\n• to + động từ nguyên mẫu\n\nMẹo: nhìn từ ngay trước và sau chỗ trống trước khi dịch cả câu.', 10
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-grammar-02', id, 'toeic', 'grammar', 'Các thì thường gặp trong TOEIC',
'• Present simple: lịch trình, sự thật, thói quen.\n• Present perfect: have/has + V3, thường đi với since, for, already, yet.\n• Past simple: hành động đã kết thúc với yesterday, last week, ago.\n• Future: will + V hoặc be going to + V.\n\nLuôn kiểm tra trạng từ chỉ thời gian trước khi chọn thì.', 11
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-grammar-03', id, 'toeic', 'grammar', 'Subject–Verb Agreement',
'Động từ phải hòa hợp với chủ ngữ.\n\n• Each, every, anyone, information, equipment → động từ số ít.\n• A number of + danh từ số nhiều → động từ số nhiều.\n• The number of + danh từ số nhiều → động từ số ít.\n• Either A or B / Neither A nor B → động từ thường hòa hợp với chủ ngữ gần nhất.', 12
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-grammar-04', id, 'toeic', 'grammar', 'Mệnh đề quan hệ',
'who dùng cho người; which dùng cho vật; whose chỉ sở hữu; where chỉ nơi chốn; when chỉ thời gian.\n\nNếu đại từ quan hệ làm chủ ngữ, sau nó là động từ. Nếu làm tân ngữ, sau nó thường là một mệnh đề đã có chủ ngữ.', 13
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-grammar-05', id, 'toeic', 'grammar', 'Liên từ và giới từ',
'• because + mệnh đề; because of + danh từ.\n• although/even though + mệnh đề; despite/in spite of + danh từ hoặc V-ing.\n• during + danh từ; while + mệnh đề.\n• by = không muộn hơn; until = cho đến khi; within = trong vòng một khoảng thời gian.', 14
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-01', id, 'toeic', 'vocabulary', 'Từ vựng văn phòng',
'agenda: chương trình nghị sự\nappointment: cuộc hẹn\ndeadline: hạn chót\n Colleague: đồng nghiệp\nheadquarters: trụ sở chính\nminutes: biên bản cuộc họp\npolicy: chính sách\nprocedure: quy trình\nproposal: đề xuất\nrepresentative: đại diện', 20
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-02', id, 'toeic', 'vocabulary', 'Từ vựng tuyển dụng và nhân sự',
'applicant: ứng viên\nqualify: đủ điều kiện\nresume: sơ yếu lý lịch\nposition: vị trí công việc\npromotion: sự thăng chức\nrecruit: tuyển dụng\ntraining: đào tạo\nbenefit: phúc lợi\nsalary: lương\nretire: nghỉ hưu', 21
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-03', id, 'toeic', 'vocabulary', 'Collocations cần nhớ',
'meet a deadline: kịp hạn chót\nmake a reservation: đặt chỗ\nsubmit a report: nộp báo cáo\nattend a meeting: tham dự cuộc họp\nplace an order: đặt hàng\nreach an agreement: đạt thỏa thuận\nconduct a survey: tiến hành khảo sát\nprovide assistance: cung cấp hỗ trợ\nreduce costs: giảm chi phí\nlaunch a product: ra mắt sản phẩm', 22
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-04', id, 'toeic', 'vocabulary', 'Từ vựng email và lịch trình',
'confirm: xác nhận\n postpone: hoãn\n reschedule: đổi lịch\n available: rảnh/có sẵn\n tentative: tạm thời\n prior to: trước khi\n promptly: ngay lập tức\n regarding: liên quan đến\n enclosed: đính kèm\n itinerary: lịch trình chuyến đi', 23
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
