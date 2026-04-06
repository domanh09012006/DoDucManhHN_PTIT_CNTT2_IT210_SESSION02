<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<header style="background: #f4f4f4; padding: 10px; border-bottom: 1px solid #ccc;">
    <nav>
        <strong>MINI HR PORTAL</strong> |
        <a href="<c:url value='/employees'/>">Danh sách NV</a>

        <%-- Chỉ Manager mới thấy menu quản lý nâng cao --%>
        <c:if test="${sessionScope.role == 'hr_manager'}">
            | <a href="#">Báo cáo lương</a> | <a href="#">Quản trị hệ thống</a>
        </c:if>
    </nav>

    <div style="float: right; margin-top: -20px;">
        Xin chào, <b><c:out value="${sessionScope.loggedUser}"/></b>
        (<i>${sessionScope.role}</i>) |
        <a href="<c:url value='/logout'/>" style="color: red;">Đăng xuất</a>
    </div>
</header>
<hr>