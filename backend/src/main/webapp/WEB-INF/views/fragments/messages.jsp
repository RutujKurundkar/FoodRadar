<%@ page pageEncoding="UTF-8" %>
<c:if test="${not empty error}">
    <p class="field-error" role="alert"><c:out value="${error}"/></p>
</c:if>
<c:if test="${not empty success}">
    <p class="success" role="status"><c:out value="${success}"/></p>
</c:if>
