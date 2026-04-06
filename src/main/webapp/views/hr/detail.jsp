<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 06/04/2026
  Time: 11:38 CH
  To change this template use File | Settings | File Templates.
--%>
<%-- Trong trang chi tiết, xử lý quyền hr_manager --%>
<p>Họ tên: <c:out value="${employee.name}"/></p>
<p>Lương:
    <c:choose>
        <c:when test="${sessionScope.role == 'hr_manager'}">
            <fmt:formatNumber value="${employee.salary}" type="currency" currencySymbol="VNĐ"/>
        </c:when>
        <c:otherwise>*** (Ẩn)</c:otherwise>
    </c:choose>
</p>
