<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 10:55 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- 1. Khai báo thư viện JSTL để dùng thẻ c:forEach, c:if... --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Báo cáo điểm</title>
</head>
<body>

<%-- 3. Dùng EL ${} để lấy dữ liệu từ Controller --%>
<h1>${reportTitle}</h1>

<table border="1" cellpadding="10">
    <thead>
    <tr>
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
        <th>Xếp loại</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="sv" items="${studentList}" varStatus="status">
        <tr>
            <td>${status.index + 1}</td>
            <td>
                <c:out value="${sv.fullName}" />
            </td>
            <td>${sv.score}</td>
            <td>
                <c:choose>
                    <c:when test="${sv.score >= 90}">Xuất sắc</c:when>
                    <c:when test="${sv.score >= 80}">Giỏi</c:when>
                    <c:when test="${sv.score >= 70}">Khá</c:when>
                    <c:when test="${sv.score >= 50}">Trung bình</c:when>
                    <c:otherwise>Yêu</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>
