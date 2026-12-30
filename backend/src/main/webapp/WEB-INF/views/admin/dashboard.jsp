<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Admin dashboard"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>Admin dashboard</h1>
    <table>
        <tr><th>Total accounts (all roles)</th><td><c:out value="${totalUsers}"/></td></tr>
        <tr><th>Active users (USER role)</th><td><c:out value="${activeUsers}"/></td></tr>
        <tr><th>Inactive accounts</th><td><c:out value="${inactiveUsers}"/></td></tr>
        <tr><th>Searches recorded</th><td><c:out value="${searchCount}"/></td></tr>
    </table>
    <div class="actions">
        <a class="button" href="${base}/admin/users">Manage users</a>
        <a href="${base}/admin/guides">Manage guides</a>
    </div>
</main>

<%@ include file="../fragments/footer.jsp" %>
