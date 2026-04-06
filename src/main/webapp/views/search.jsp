<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 11:34 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>Tìm kiếm sự kiện</title>
    <style>
        .red { color: red; font-weight: bold; }
        .orange { color: orange; }
        .green { color: green; }
    </style>
</head>
<body>
<h2>Kết quả tìm kiếm cho: <c:out value="${keyword}" /></h2>
<p>Tìm thấy <b>${totalFound}</b> sự kiện.</p>

<c:choose>
    <c:when test="${empty events}">
        <p>Không tìm thấy sự kiện nào phù hợp.</p>
    </c:when>
    <c:otherwise>
        <table border="1" cellpadding="10">
            <thead>
            <tr>
                <th>STT</th>
                <th>Tên sự kiện</th>
                <th>Ngày tổ chức</th>
                <th>Giá vé</th>
                <th>Vé còn lại</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="event" items="${events}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td><c:out value="${event.name}" /></td>
                    <td>${event.eventDate}</td>
                    <td>
                        <c:choose>
                            <c:when test="${event.price == 0}">
                                <b>MIỄN PHÍ</b>
                            </c:when>
                            <c:otherwise>
                                <fmt:formatNumber value="${event.price}" type="number" /> VNĐ
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${event.remainingTickets == 0}">
                                <span class="red">HẾT VÉ</span>
                            </c:when>
                            <c:when test="${event.remainingTickets < 10}">
                                <span class="orange">Sắp hết (còn ${event.remainingTickets} vé)</span>
                            </c:when>
                            <c:otherwise>
                                <span class="green">${event.remainingTickets}</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:url var="bookUrl" value="/events/${event.id}/book" />
                        <a href="${bookUrl}" ${event.remainingTickets == 0 ? 'onclick="return false;" style="color:gray;"' : ''}>
                            Đặt vé
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>
<hr>
<c:if test="${not empty events}">
    <p>Sự kiện nổi bật: <b>${fn:toUpperCase(events[0].name)}</b></p>
</c:if>
<p>Độ dài từ khóa: ${fn:length(keyword)} ký tự.</p>

</body>
</html>
