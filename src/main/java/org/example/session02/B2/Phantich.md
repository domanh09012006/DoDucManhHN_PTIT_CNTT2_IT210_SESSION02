1. Lỗi Race Condition (Biến đếm)
-Vị trí: <%! private int requestCounter = 0; %>

-Loại vấn đề: Race Condition (Xung đột luồng).

-Mô tả: Biến khai báo trong thẻ <%! %> là biến instance của Servlet (chỉ tạo ra một lần duy nhất). Khi nhiều người dùng
truy cập cùng lúc, họ dùng chung một biến này dẫn đến số đếm bị sai lệch, không phản ánh đúng dữ liệu của từng phiên làm
việc.

2. Lỗi Chú thích nội bộ (Comment)
-Vị trí: ``

-Loại vấn đề: Sai loại Comment (Comment HTML).

-Mô tả: Đây là ghi chú cho lập trình viên nhưng lại dùng thẻ comment của HTML. Hậu quả là trình duyệt vẫn nhận được đoạn
text này (ấn F12 xem source sẽ thấy), gây lãng phí băng thông và có thể lộ thông tin nghiệp vụ.

3. Lỗi Bảo mật XSS
-Vị trí: <td><%= sv.getFullName() %></td>

-Loại vấn đề: XSS Vulnerability (Lỗ hổng Cross-Site Scripting).

-Mô tả: In trực tiếp dữ liệu từ đối tượng Java ra màn hình mà không qua bộ lọc. Nếu tên sinh viên chứa các thẻ <script>,
trình duyệt sẽ thực thi mã độc đó, cho phép hacker chiếm quyền điều khiển hoặc đánh cắp thông tin.

4. Lỗi Cú pháp (Syntax Error)
-Vị trí: <td><%= sv.getScore()%>;</td>

-Loại vấn đề: Syntax Error (Dư dấu chấm phẩy).

-Mô tả: Trong thẻ Expression <%= %>, mã Java không được kết thúc bằng dấu ;. Lỗi này không làm sập app nhưng khiến giao
diện hiển thị thừa ký tự ; gây mất thẩm mỹ (Ví dụ: 95;).

5. Lỗi Thiết kế (Logic in View)
-Vị trí: Đoạn code if (sv.getScore() >= 90) { ... }

-Loại vấn đề: Vi phạm nguyên tắc "Thin View" (MVC).

-Mô tả: Nhồi nhét quá nhiều logic nghiệp vụ (xếp loại sinh viên) vào trang hiển thị. Điều này làm file JSP trở nên cực kỳ
khó bảo trì, khó đọc và vi phạm sự phân tách trách nhiệm giữa Controller và View.