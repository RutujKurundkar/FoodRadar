<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="User accounts"/>
<%@ include file="../fragments/header.jsp" %>

<main>
    <h1>User accounts</h1>
    <%@ include file="../fragments/messages.jsp" %>
    <div class="row">
        <form class="row" method="get">
            <input name="q" value="${fn:escapeXml(q)}" aria-label="Name or email" placeholder="Search name or email">
            <button>Search</button>
        </form>
        <a href="${base}/admin/users/new">Add user</a>
    </div>
    <div class="scroll">
        <table>
            <thead>
                <tr><th>Name</th><th>Email</th><th>Role</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="u">
                    <tr>
                        <td><c:out value="${u.name}"/></td>
                        <td><c:out value="${u.email}"/></td>
                        <td><c:out value="${u.role}"/></td>
                        <td>${u.active ? 'Active' : 'Inactive'}</td>
                        <td>
                            <div class="row">
                                <a href="${base}/admin/users/${u.id}/edit">Edit</a>
                                <form method="post" action="${base}/admin/users/${u.id}/delete">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                    <button class="danger" onclick="return confirm('Delete this user?')">Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty users}"><tr><td colspan="5">No users found.</td></tr></c:if>
            </tbody>
        </table>
    </div>
</main>

<%@ include file="../fragments/footer.jsp" %>
