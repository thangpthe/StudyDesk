-- Bổ sung các bài học TOEIC chuyên sâu, không thay đổi dữ liệu cũ.

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-01', id, 'toeic', 'grammar', 'Thể bị động trong thông báo và quy trình',
'Quy tắc:\nDùng bị động khi người thực hiện không quan trọng hoặc muốn nhấn mạnh quy trình, tài liệu và kết quả.\n\nCấu trúc:\n• Hiện tại: am/is/are + V3/ed\n• Quá khứ: was/were + V3/ed\n• Modal: modal + be + V3/ed\n• Hoàn thành: have/has been + V3/ed\n\nVí dụ:\n• The invoice is sent by email every month.\n• All applications must be reviewed by the manager.\n\nMẹo: Sau chủ ngữ là vật hoặc tài liệu, kiểm tra xem nó nhận hành động hay thực hiện hành động.\n\nCâu hỏi: The documents must be ______ before the meeting.\nA. review\nB. reviewed\nC. reviewing\nD. reviewer\nĐáp án: B\nGiải thích: Sau must be cần V3/ed để tạo bị động.\n\nCâu hỏi: The new policy was ______ to all employees yesterday.\nA. announce\nB. announcing\nC. announced\nD. announcement\nĐáp án: C\nGiải thích: Was + V3/ed là bị động quá khứ.', 101
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-02', id, 'toeic', 'grammar', 'Gerund và infinitive sau động từ',
'Quy tắc:\nMột số động từ đi với V-ing, một số động từ đi với to + V nguyên mẫu. Trong Part 5, cần nhận diện động từ đứng trước chỗ trống.\n\nCấu trúc:\n• avoid, consider, suggest, finish + V-ing\n• want, need, decide, plan, agree + to + V\n• be interested in + V-ing\n\nVí dụ:\n• We decided to postpone the meeting.\n• The manager suggested reducing costs.\n\nMẹo: Không chọn dạng từ chỉ vì dịch nghĩa; hãy kiểm tra động từ phía trước.\n\nCâu hỏi: The company plans to ______ a new branch next year.\nA. open\nB. opening\nC. opened\nD. opens\nĐáp án: A\nGiải thích: Plan + to + V nguyên mẫu.\n\nCâu hỏi: The manager suggested ______ the contract.\nA. revise\nB. to revise\nC. revising\nD. revised\nĐáp án: C\nGiải thích: Suggest + V-ing.', 102
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-03', id, 'toeic', 'grammar', 'Tính từ phân từ V-ing và V-ed',
'Quy tắc:\nV-ing mô tả tính chất gây ra cảm xúc hoặc tác động. V-ed mô tả cảm nhận của người hoặc trạng thái đã chịu tác động.\n\nCấu trúc:\n• an interesting presentation: bài thuyết trình gây hứng thú\n• interested attendees: người tham dự cảm thấy hứng thú\n• be + V-ing: hành động đang diễn ra\n\nVí dụ:\n• The training session was interesting.\n• The new employees were interested in the workshop.\n\nCâu hỏi: The seminar was very ______, so everyone took notes.\nA. inform\nB. informed\nC. informative\nD. informing\nĐáp án: C\nGiải thích: Sau was cần tính từ mô tả seminar.\n\nCâu hỏi: The attendees were ______ by the presentation.\nA. impressed\nB. impressing\nC. impression\nD. impress\nĐáp án: A\nGiải thích: Người nhận cảm xúc dùng V-ed.', 103
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-04', id, 'toeic', 'grammar', 'Mệnh đề quan hệ rút gọn',
'Quy tắc:\nMệnh đề quan hệ giúp nối danh từ với thông tin bổ sung. Có thể rút gọn thành V-ing khi danh từ chủ động hoặc V3/ed khi danh từ bị động.\n\nCấu trúc:\n• N + who/which/that + V\n• N + V-ing: danh từ chủ động\n• N + V3/ed: danh từ bị động\n\nVí dụ:\n• The employee who manages the account is on leave.\n• The files stored on the server are confidential.\n\nCâu hỏi: The products ______ in this catalog are on sale.\nA. listing\nB. listed\nC. list\nD. lists\nĐáp án: B\nGiải thích: Products nhận hành động được liệt kê nên dùng V3/ed.', 104
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-05', id, 'toeic', 'grammar', 'So sánh và số lượng trong báo cáo',
'Quy tắc:\nDùng comparative để so sánh hai đối tượng và superlative để nói đối tượng cao nhất trong một nhóm.\n\nCấu trúc:\n• more + adjective + than\n• the most + adjective\n• fewer + danh từ đếm được; less + danh từ không đếm được\n• as + adjective + as\n\nVí dụ:\n• Online sales are higher than last year.\n• This is the most efficient solution.\n\nCâu hỏi: The updated system is ______ efficient than the old one.\nA. most\nB. more\nC. much\nD. many\nĐáp án: B\nGiải thích: More + tính từ dài + than tạo so sánh hơn.', 105
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-06', id, 'toeic', 'grammar', 'Liên từ chỉ nguyên nhân và kết quả',
'Quy tắc:\nPhân biệt liên từ nối hai mệnh đề với giới từ đi trước danh từ hoặc cụm danh từ.\n\nCấu trúc:\n• because/although/while + S + V\n• because of/despite/during + N hoặc V-ing\n• therefore/consequently + mệnh đề mới\n\nVí dụ:\n• Because the shipment was delayed, we contacted the carrier.\n• Because of the delay, we contacted the carrier.\n\nCâu hỏi: The flight was canceled ______ bad weather.\nA. because\nB. because of\nC. although\nD. while\nĐáp án: B\nGiải thích: Sau chỗ trống là cụm danh từ bad weather nên dùng because of.', 106
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-07', id, 'toeic', 'grammar', 'Đại từ và từ hạn định trong email',
'Quy tắc:\nĐại từ phải phù hợp với vai trò trong câu. Từ hạn định phải phù hợp với danh từ đếm được hoặc không đếm được.\n\nCấu trúc:\n• each/every + danh từ số ít\n• many/few + danh từ đếm được số nhiều\n• much/little + danh từ không đếm được\n• their/their own + danh từ\n\nVí dụ:\n• Each applicant must submit a resume.\n• We received several requests from our clients.\n\nCâu hỏi: Each of the applicants ______ required to attend an interview.\nA. are\nB. were\nC. is\nD. be\nĐáp án: C\nGiải thích: Each + danh từ số nhiều nhưng động từ chia số ít.', 107
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-grammar-rich-08', id, 'toeic', 'grammar', 'Cụm giới từ và collocation trong Part 5',
'Quy tắc:\nNhiều câu TOEIC kiểm tra cụm từ cố định. Hãy học cả cụm thay vì dịch từng từ.\n\nCấu trúc quan trọng:\n• be responsible for + N/V-ing\n• be eligible for + N\n• comply with + N\n• apply for + N\n• participate in + N/V-ing\n\nVí dụ:\n• Employees are responsible for protecting customer data.\n• Applicants may apply for the position online.\n\nCâu hỏi: All staff must comply ______ the safety regulations.\nA. at\nB. with\nC. to\nD. for\nĐáp án: B\nGiải thích: Comply with là collocation cố định.', 108
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-01', id, 'toeic', 'vocabulary', 'Technology và hệ thống văn phòng',
'software: phần mềm\nhardware: phần cứng\nserver: máy chủ\nnetwork: mạng lưới\npassword: mật khẩu\nbackup: bản sao lưu\nupdate: cập nhật\ninstall: cài đặt\naccess: truy cập\nattachment: tệp đính kèm\nmalfunction: sự cố kỹ thuật\nwireless: không dây\n\nCollocations:\naccess a database: truy cập cơ sở dữ liệu\ninstall software: cài đặt phần mềm\nback up files: sao lưu tệp', 109
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-02', id, 'toeic', 'vocabulary', 'Customer service và xử lý khiếu nại',
'complaint: khiếu nại\nrefund: khoản hoàn tiền\nexchange: đổi hàng\nreplacement: hàng thay thế\n warranty: bảo hành\nissue: vấn đề\nresolve: giải quyết\nrespond: phản hồi\napologize: xin lỗi\nsatisfaction: sự hài lòng\nrepresentative: nhân viên đại diện\nfeedback: phản hồi\n\nCollocations:\nhandle a complaint: xử lý khiếu nại\nissue a refund: hoàn tiền\nresolve an issue: giải quyết vấn đề', 110
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-03', id, 'toeic', 'vocabulary', 'Manufacturing và kiểm soát chất lượng',
'manufacture: sản xuất\nassembly: lắp ráp\nfactory: nhà máy\nequipment: thiết bị\nmachinery: máy móc\ninspection: kiểm tra\ndefect: lỗi sản phẩm\nquality: chất lượng\nproduction: sản xuất\noperate: vận hành\nmaintain: bảo trì\nsafety: an toàn\n\nCollocations:\nquality control: kiểm soát chất lượng\nproduction line: dây chuyền sản xuất\nconduct an inspection: tiến hành kiểm tra', 111
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-04', id, 'toeic', 'vocabulary', 'Contracts và pháp lý',
'contract: hợp đồng\nclause: điều khoản\nagreement: thỏa thuận\nobligation: nghĩa vụ\npermission: sự cho phép\nlegal: hợp pháp\nvalid: có hiệu lực\nexpire: hết hạn\nrenew: gia hạn\nterminate: chấm dứt\ncomply: tuân thủ\nconfidential: bảo mật\n\nCollocations:\nsign a contract: ký hợp đồng\nrenew an agreement: gia hạn thỏa thuận\nterminate a contract: chấm dứt hợp đồng', 112
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-05', id, 'toeic', 'vocabulary', 'Marketing và thương hiệu',
'campaign: chiến dịch\nbrand: thương hiệu\nadvertise: quảng cáo\nlaunch: ra mắt\nmarket: thị trường\nconsumer: người tiêu dùng\nsurvey: khảo sát\npromotion: chương trình khuyến mãi\ncompetitor: đối thủ cạnh tranh\nrevenue: doanh thu\ntarget: mục tiêu\ncommercial: quảng cáo thương mại\n\nCollocations:\nlaunch a campaign: triển khai chiến dịch\nconduct a survey: tiến hành khảo sát\ntarget customers: nhắm đến khách hàng', 113
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-06', id, 'toeic', 'vocabulary', 'Training và phát triển nhân sự',
'orientation: định hướng\ntrainee: học viên\ninstructor: người hướng dẫn\nworkshop: hội thảo thực hành\nseminar: hội thảo\nskill: kỹ năng\nqualification: trình độ\ncertificate: chứng chỉ\nperformance: hiệu suất\nappraisal: đánh giá\ncareer: sự nghiệp\nmentor: người cố vấn\n\nCollocations:\nattend a workshop: tham dự hội thảo\nreceive training: được đào tạo\nevaluate performance: đánh giá hiệu suất', 114
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-07', id, 'toeic', 'vocabulary', 'Property và xây dựng',
'property: bất động sản\nconstruction: xây dựng\nfacility: cơ sở vật chất\nrenovate: cải tạo\nlease: hợp đồng thuê\ntenant: người thuê\nlandlord: chủ nhà\narchitect: kiến trúc sư\nsite: công trường\nspacious: rộng rãi\nmaintenance: bảo trì\noccupancy: tình trạng sử dụng\n\nCollocations:\nlease an office: thuê văn phòng\nrenovate a building: cải tạo tòa nhà\nconstruction site: công trường xây dựng', 115
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT OR IGNORE INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-rich-08', id, 'toeic', 'vocabulary', 'Restaurant và dịch vụ ăn uống',
'menu: thực đơn\nbeverage: đồ uống\ningredient: nguyên liệu\nreservation: đặt chỗ\nappetizer: món khai vị\nentrée: món chính\ndessert: món tráng miệng\nwaiter: nhân viên phục vụ\ncatering: dịch vụ ăn uống\nbuffet: tiệc buffet\nportion: khẩu phần\nvegetarian: người ăn chay\n\nCollocations:\nmake a reservation: đặt chỗ\nserve a meal: phục vụ bữa ăn\norder a beverage: gọi đồ uống', 116
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
