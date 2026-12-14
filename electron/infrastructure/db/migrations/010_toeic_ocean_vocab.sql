-- 010_toeic_ocean_vocab.sql: Nạp toàn bộ từ vựng mới từ TOEIC Question Ocean theo chủ đề (Anh - Việt, bỏ qua từ đã có)

DELETE FROM learning_materials WHERE id LIKE 'mat-toeic-vocab-ocean-%';

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-01', id, 'toeic', 'vocabulary', 'Ocean Vocab — Văn phòng, Nhân sự & Quản lý', 'analyst: chuyên viên phân tích
application: đơn xin việc; ứng dụng
assistant: trợ lý
candidate: ứng cử viên; thí sinh
consultant: chuyên gia tư vấn
department: phòng ban; khoa
employee: nhân viên
employer: người sử dụng lao động
executive: giám đốc điều hành; cấp quản lý
hire: thuê; tuyển dụng
human: con người; nhân lực
interview: phỏng vấn
manager: quản lý; giám đốc
meeting: cuộc họp
member: thành viên; hội viên
membership: tư cách hội viên
office: văn phòng
participant: người tham gia
personal: cá nhân; riêng tư
staff: đội ngũ nhân viên
team: nhóm; đội
training: đào tạo; tập huấn
visitor: khách tham quan
work: công việc; làm việc
workstation: trạm làm việc; bàn máy tính
chair: ghế; chủ tọa
desk: bàn làm việc; quầy tiếp tân
name: tên; đặt tên
woman: phụ nữ', 110
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-02', id, 'toeic', 'vocabulary', 'Ocean Vocab — Kinh doanh, Tài chính & Hợp đồng', 'agreement: thỏa thuận; hợp đồng
association: hiệp hội; sự liên kết
bidding: đấu thầu; bỏ giá
branch: chi nhánh
business: kinh doanh; doanh nghiệp
catalog: danh mục sản phẩm
company: công ty
estimate: ước tính; bảng báo giá
figure: con số; biểu đồ
financial: thuộc tài chính
forecast: dự báo
form: biểu mẫu; hình thức
impose: áp đặt; ban hành (thuế/quy định)
legal: hợp pháp; thuộc pháp lý
manufacturer: nhà sản xuất
market: thị trường; tiếp thị
marketing: tiếp thị; quảng bá
operation: hoạt động; vận hành
outcome: kết quả; đầu ra
percent: phần trăm
plan: kế hoạch; lên kế hoạch
process: quy trình; xử lý
project: dự án
record: hồ sơ; ghi chép
register: máy tính tiền; đăng ký
registration: sự đăng ký
restriction: sự hạn chế; quy định giới hạn
sales: doanh số; bán hàng
service: dịch vụ
sign: biển hiệu; ký tên
supplier: nhà cung cấp
supply: nguồn cung; vật tư
survey: khảo sát; bảng khảo sát', 111
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-03', id, 'toeic', 'vocabulary', 'Ocean Vocab — Công nghệ, Dữ liệu & Hỗ trợ kỹ thuật', 'access: quyền truy cập; truy cập
analytics: dữ liệu phân tích
automatically: một cách tự động
automation: sự tự động hóa
caption: chú thích; phụ đề
chatbot: trợ lý trò chuyện tự động
check: kiểm tra; séc thanh toán
code: mã; mật mã
dashboard: bảng điều khiển; tổng quan
data: dữ liệu
demo: bản dùng thử; trình diễn
device: thiết bị
digital: kỹ thuật số
display: trưng bày; hiển thị
displayed: được hiển thị
feature: tính năng; đặc điểm
filter: bộ lọc; lọc
install: cài đặt; lắp đặt
kiosk: quầy thông tin tự động
laboratory: phòng thí nghiệm
mobile: di động
online: trực tuyến
phone: điện thoại; gọi điện
platform: nền tảng
portal: cổng thông tin điện tử
print: in ấn; bản in
printer: máy in
program: chương trình; phần mềm
release: phát hành; công bố
resource: tài nguyên; nguồn lực
security: an ninh; bảo mật
sensor: cảm biến
software: phần mềm
support: hỗ trợ
sync: đồng bộ hóa
system: hệ thống
technology: công nghệ
template: biểu mẫu có sẵn
test: kiểm tra; bài kiểm tra
ticket: vé; phiếu yêu cầu hỗ trợ
tool: công cụ
trial: dùng thử; thử nghiệm
update: cập nhật
updated: đã được cập nhật
upload: tải lên
video: video; đoạn phim
webinar: hội thảo trực tuyến
website: trang web', 112
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-04', id, 'toeic', 'vocabulary', 'Ocean Vocab — Vận chuyển, Cơ sở vật chất & Địa điểm', 'area: khu vực; diện tích
beside: bên cạnh
box: hộp; thùng
building: tòa nhà
capacity: sức chứa; công suất
center: trung tâm
central: thuộc trung tâm; chính
city: thành phố
construction: công trình xây dựng
damage: thiệt hại; làm hư hỏng
delivery: sự giao hàng
district: quận; khu vực
driver: tài xế
east: phía đông
entrance: lối vào
equipment: trang thiết bị
floor: tầng; sàn nhà
harbor: bến cảng
hotel: khách sạn
item: món hàng; mục
label: nhãn dán; gắn nhãn
library: thư viện
location: vị trí; địa điểm
maintenance: sự bảo trì; bảo dưỡng
model: mẫu mã; mô hình
move: di chuyển; chuyển chỗ
near: gần
north: phía bắc
overseas: ở nước ngoài
package: bưu kiện; đóng gói
park: công viên; đỗ xe
parking: bãi đỗ xe
place: địa điểm; đặt để
repair: sửa chữa
restaurant: nhà hàng
room: phòng; không gian
safety: sự an toàn
shipping: việc vận chuyển
station: nhà ga; trạm
stop: điểm dừng; dừng lại
store: cửa hàng; lưu trữ
table: cái bàn; bảng biểu
train: tàu hỏa; đào tạo
travel: đi lại; công tác
visit: chuyến thăm; đến thăm
water: nước
west: phía tây', 113
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-05', id, 'toeic', 'vocabulary', 'Ocean Vocab — Thời gian, Sự kiện & Giao tiếp', 'address: địa chỉ; giải quyết
advance: trước; tiến bộ
afternoon: buổi chiều
announcement: thông báo; sự công bố
ask: hỏi; yêu cầu
august: tháng Tám
call: cuộc gọi; gọi điện
chat: trò chuyện; nhắn tin
contact: liên hệ; người liên hệ
course: khóa học; lộ trình
date: ngày tháng; ghi ngày
draft: bản nháp; soạn thảo
early: sớm
event: sự kiện
evening: buổi tối
explain: giải thích
five: số năm
forward: chuyển tiếp; về phía trước
guest: khách mời
history: lịch sử; lịch sử hoạt động
hour: giờ
information: thông tin
inquiry: câu hỏi; sự yêu cầu thông tin
instruction: chỉ dẫn; hướng dẫn
late: muộn; trễ
list: danh sách; liệt kê
lunch: bữa trưa
message: tin nhắn; thông điệp
minute: phút
month: tháng
morning: buổi sáng
note: ghi chú; lưu ý
notice: thông báo; nhận thấy
number: con số; số lượng
once: một lần; một khi
page: trang
period: giai đoạn; khoảng thời gian
picture: bức ảnh; hình ảnh
presentation: bài thuyết trình
report: báo cáo
response: câu trả lời; phản hồi
schedule: lịch trình; lên lịch
sentence: câu văn
session: phiên họp; buổi học
show: buổi triển lãm; trình bày
subject: chủ đề; tiêu đề
text: văn bản; nhắn tin
thank: cảm ơn
thirty: ba mươi
three: số ba
time: thời gian
twenty: hai mươi
week: tuần
weekend: cuối tuần
year: năm', 114
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;

INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT 'mat-toeic-vocab-ocean-06', id, 'toeic', 'vocabulary', 'Ocean Vocab — Động từ, Tính từ & Từ nối thông dụng', 'accurate: chính xác
achievement: thành tựu
additional: bổ sung; thêm vào
adjust: điều chỉnh
already: đã rồi
approve: phê duyệt; chấp thuận
arrange: sắp xếp
arrangement: sự sắp xếp; thỏa thuận
arrive: đến nơi
assistance: sự hỗ trợ
attend: tham dự
begin: bắt đầu
blue: màu xanh dương
cancel: hủy bỏ
cannot: không thể
change: thay đổi
choose: lựa chọn
close: đóng; gần
complete: hoàn thành; đầy đủ
current: hiện tại; hiện hành
describe: mô tả
design: thiết kế
despite: mặc dù
detailed: chi tiết
enter: đi vào; nhập dữ liệu
expect: mong đợi; dự kiến
experience: kinh nghiệm; trải nghiệm
extra: thêm; phụ trội
final: cuối cùng
free: miễn phí; rảnh rỗi
good: tốt; có ích
group: nhóm; phân nhóm
help: giúp đỡ
hold: tổ chức; nắm giữ
however: tuy nhiên
illuminate: chiếu sáng; làm rõ
illuminated: được chiếu sáng
immediately: ngay lập tức
improve: cải thiện
include: bao gồm
instead: thay vào đó
issue: vấn đề; phát hành
keep: giữ; duy trì
know: biết
limited: có giới hạn
look: nhìn; xem xét
main: chính; chủ yếu
missing: bị thiếu; thất lạc
need: cần; nhu cầu
open: mở; công khai
pilot: thí điểm; phi công
possible: có thể; khả thi
previous: trước đó
provide: cung cấp
rather: khá là; thay vì
ready: sẵn sàng
receive: nhận được
recommend: đề xuất; giới thiệu
reduce: giảm bớt
regional: thuộc khu vực
remain: vẫn còn; duy trì
require: yêu cầu; đòi hỏi
reserve: đặt trước; dự trữ
result: kết quả
return: trở lại; hoàn trả
review: xem xét; đánh giá
revise: chỉnh sửa; ôn lại
revised: đã được chỉnh sửa
routine: thường lệ; lịch trình hằng ngày
select: chọn lọc
send: gửi đi
several: một vài
short: ngắn; thiếu hụt
small: nhỏ
stand: đứng; gian hàng
take: lấy; mất (thời gian)
temporary: tạm thời
trouble: rắc rối; sự cố
unless: trừ khi
use: sử dụng
whether: liệu rằng
will: sẽ
without: không có', 115
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;
