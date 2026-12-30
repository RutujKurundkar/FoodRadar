<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="${empty userId ? 'Add user' : 'Edit user'}"/>
<%@ include file="../fragments/header.jsp" %>

<main class="narrow">
    <h1><c:out value="${title}"/></h1>
    <c:set var="formAction" value="${base}/admin/users"/>
    <c:if test="${not empty userId}">
        <c:set var="formAction" value="${base}/admin/users/${userId}"/>
    </c:if>

    <form:form method="post" action="${formAction}" modelAttribute="userForm">
        <label for="name">Name</label>
        <form:input path="name"/>
        <form:errors path="name" cssClass="field-error"/>

        <label for="email">Email</label>
        <form:input path="email" type="email"/>
        <form:errors path="email" cssClass="field-error"/>

        <label for="password">Password
            <c:if test="${not empty userId}"><small>(leave blank to keep current)</small></c:if>
        </label>
        <form:password path="password"/>
        <form:errors path="password" cssClass="field-error"/>

        <label for="role">Role</label>
        <form:select path="role">
            <form:option value="USER">USER</form:option>
            <form:option value="ADMIN">ADMIN</form:option>
        </form:select>
        <form:errors path="role" cssClass="field-error"/>

        <label class="check"><form:checkbox path="active"/> Active account</label>
        <form:errors path="active" cssClass="field-error"/>
        <div class="actions">
            <button>Save account</button>
            <a href="${base}/admin/users">Cancel</a>
        </div>
    </form:form>
</main>

<%@ include file="../fragments/footer.jsp" %>
