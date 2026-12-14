DELETE FROM learning_materials
WHERE id = 'mat-toeic-theory-vocab-02';

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-05', id, 'toeic', 'vocabulary', 'Bán hàng và đơn hàng',
'purchase: mua hàng\norder: đơn hàng\ncustomer: khách hàng\nproduct: sản phẩm\ndiscount: giảm giá\nrefund: hoàn tiền\nreceipt: biên lai\nshipment: lô hàng\ninvoice: hóa đơn\nwarehouse: nhà kho', 24
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-06', id, 'toeic', 'vocabulary', 'Tài chính và thanh toán',
'account: tài khoản\nbalance: số dư\nbudget: ngân sách\ncharge: khoản phí\nfee: lệ phí\nprofit: lợi nhuận\nexpense: chi phí\npayment: khoản thanh toán\nmonthly: hàng tháng\nannual: hàng năm', 25
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-07', id, 'toeic', 'vocabulary', 'Du lịch và khách sạn',
'accommodation: chỗ ở\nreservation: đặt chỗ\narrival: sự đến nơi\ndeparture: sự khởi hành\npassenger: hành khách\nflight: chuyến bay\nluggage: hành lý\nfacility: cơ sở vật chất\ncomplimentary: miễn phí\navailable: còn phòng/có sẵn', 26
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-08', id, 'toeic', 'vocabulary', 'Vận chuyển và kho hàng',
'deliver: giao hàng\ndistribute: phân phối\ncontainer: thùng chứa\nfreight: hàng hóa vận chuyển\nload: chất hàng\nunload: dỡ hàng\ndestination: điểm đến\ndelay: sự trì hoãn\ndamaged: bị hư hỏng\ntrack: theo dõi', 27
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-theory-vocab-09', id, 'toeic', 'vocabulary', 'Họp hành và giao tiếp công sở',
'agenda: chương trình nghị sự\nattendee: người tham dự\nconference: hội nghị\ndiscuss: thảo luận\nannounce: thông báo\nrequest: yêu cầu\nrespond: phản hồi\nconfirm: xác nhận\npostpone: hoãn lại\nattachment: tệp đính kèm', 28
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
