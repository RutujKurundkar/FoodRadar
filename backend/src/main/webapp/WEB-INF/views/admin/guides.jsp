<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Manage food guides"/>
<%@ include file="../fragments/header.jsp" %>

<main>
    <h1>Food guides</h1>
    <%@ include file="../fragments/messages.jsp" %>
    <a class="button" href="${base}/admin/guides/new">Add guide</a>
    <div class="scroll">
        <table>
            <thead>
                <tr><th>Title</th><th>Area</th><th>Category</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
                <c:forEach items="${guides}" var="g">
                    <tr>
                        <td><c:out value="${g.title}"/></td>
                        <td><c:out value="${g.area}"/></td>
                        <td><c:out value="${g.category}"/></td>
                        <td>${g.active ? 'Active' : 'Hidden'}</td>
                        <td>
                            <div class="row">
                                <a href="${base}/admin/guides/${g.id}/edit">Edit</a>
                                <form method="post" action="${base}/admin/guides/${g.id}/delete">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                    <button class="danger" onclick="return confirm('Delete this guide?')">Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty guides}"><tr><td colspan="5">No guides yet.</td></tr></c:if>
            </tbody>
        </table>
    </div>
</main>

<%@ include file="../fragments/footer.jsp" %>
