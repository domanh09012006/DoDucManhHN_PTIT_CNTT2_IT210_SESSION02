1. Request Scope cho thông báo lỗi
   Tại sao: Request Scope chỉ tồn tại trong một chu kỳ yêu cầu - phản hồi.

Hệ quả nếu dùng sai: Nếu lưu lỗi đăng nhập vào Session Scope, thông báo "Sai mật khẩu" sẽ tồn tại mãi ở đó. Ngay cả khi
người dùng đã đăng nhập thành công sau đó, hoặc quay lại trang login, dòng chữ báo lỗi vẫn hiện ra gây ức chế cho trải
nghiệm người dùng.

2. Application Scope cho bộ đếm tổng (totalViewCount)
   Tại sao: Đây là dữ liệu dùng chung cho toàn bộ ứng dụng, không phân biệt người dùng hay phiên làm việc.

Hệ quả nếu dùng sai: Nếu lưu vào Session Scope, mỗi nhân viên sẽ có một bộ đếm riêng (nhân viên A thấy 1, nhân viên B
thấy 1). Điều này khiến cửa hàng không thể thống kê được tổng cộng đã có bao nhiêu lượt xem trên toàn hệ thống.

3. Race Condition & Giải pháp
   Race Condition: Là hiện tượng dữ liệu bị sai lệch khi nhiều "luồng" (users) cùng đọc và ghi vào một biến Application
   cùng một lúc.

Ví dụ: Hai nhân viên cùng thấy count = 10, cả hai cùng cộng 1 thành 11 và ghi đè lên nhau. Kết quả là 11 thay vì 12.

Giải pháp: Sử dụng khối lệnh synchronized(application) { ... } để khóa tài nguyên lại, bắt các yêu cầu phải xếp hàng
thực hiện lần lượt.