<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 11:21 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head><title>Quản lý đơn hàng</title></head>
<body>
<h2>Xin chào: ${loggedUser} (${role})</h2>

<table border="1" cellpadding="10">
    <tr>
        <th>Mã đơn</th><th>Sản phẩm</th><th>Giá tiền</th><th>Ngày mua</th>
    </tr>
    <c:forEach var="o" items="${orderList}">
        <tr>
            <td>${o.id}</td>
            <td>${o.productName}</td>
            <td><fmt:formatNumber value="${o.amount}" type="currency" currencySymbol="đ"/></td>
            <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy"/></td>
        </tr>
    </c:forEach>
</table>

<h3>tong luot xem: ${totalViewCount}</h3>
<a href="logout">Đăng xuất</a>
</body>
</html>
