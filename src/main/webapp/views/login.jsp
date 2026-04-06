<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 11:22 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<body>
<h2>Đăng nhập hệ thống</h2>
<p style="color:red">${error}</p>
<form action="login" method="post">
    User: <input type="text" name="username"><br>
    Pass: <input type="password" name="password"><br>
    <button type="submit">Vào hệ thống</button>
</form>
</body>
</html>
