<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 11:37 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%-- Nhúng Header dùng chung --%>
<c:import url="../layout/header.jsp" />

<h2>Danh sách Nhân viên</h2>
<table border="1" cellpadding="10">
    <tr>
        <th>STT</th><th>Họ tên</th><th>Phòng</th><th>Ngày làm</th><th>Trạng thái</th><th>Thao tác</th>
    </tr>
    <c:forEach var="e" items="${empList}" varStatus="s">
        <tr>
            <td>${s.count}</td>
            <td><c:out value="${e.name}"/></td>
            <td>${e.department}</td>
            <td><fmt:formatDate value="${e.joinDate}" pattern="dd/MM/yyyy"/></td>
            <td>
                <c:choose>
                    <c:when test="${e.status == 'Đang làm'}"><span style="color:green">${e.status}</span></c:when>
                    <c:when test="${e.status == 'Nghỉ phép'}"><span style="color:orange">${e.status}</span></c:when>
                    <c:otherwise><span style="color:blue">${e.status}</span></c:otherwise>
                </c:choose>
            </td>
            <td><a href="<c:url value='/employees/${e.code}'/>">Xem chi tiết</a></td>
        </tr>
    </c:forEach>
</table>
<p>Tổng lương Kỹ thuật: <fmt:formatNumber value="${techTotal}" type="currency" currencySymbol="VNĐ"/></p>

<c:import url="../layout/footer.jsp" />