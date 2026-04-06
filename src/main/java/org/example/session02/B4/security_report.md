I. XSS là gì? Tại sao <c:out> lại an toàn?
XSS (Cross-Site Scripting): Là lỗ hổng cho phép kẻ tấn công chèn các đoạn mã script độc hại (thường là JavaScript) vào
trang web. Khi người dùng khác xem trang này, trình duyệt của họ sẽ thực thi mã đó.

So sánh:

${keyword}: In trực tiếp nội dung. Nếu input là <script>alert(1)</script>, trình duyệt sẽ thực thi và hiện popup.

<c:out value="${keyword}"/>: Tự động chuyển đổi (escape) các ký tự đặc biệt.

Output HTML sinh ra: &lt;script&gt;alert(1)&lt;/script&gt;. Trình duyệt sẽ hiển thị nó như một đoạn văn bản bình thường
thay vì thực thi mã.

II. So sánh <c:if> và <c:choose>
<c:if>: Dùng cho các điều kiện đơn lẻ (đúng thì làm, sai thì thôi).

<c:choose>: Giống như switch-case hoặc if-else if-else trong Java.

Ứng dụng: Trong bài này, phần "Giá vé" và "Vé còn lại" nên dùng <c:choose> vì chúng ta có nhiều trường hợp loại trừ lẫn
nhau (Miễn phí vs Có phí; Hết vé vs Sắp hết vs Còn vé).

III. Lợi ích của <c:url>
Vấn đề: Nếu hardcode href="/events/1/book", khi deploy ứng dụng lên một server có context path là /ticketing, link sẽ bị
sai (dẫn đến 404).

Giải pháp: <c:url> tự động thêm context path của ứng dụng vào trước đường dẫn. Nó giúp code linh hoạt, chạy được trên
mọi môi trường deploy mà không cần sửa code.