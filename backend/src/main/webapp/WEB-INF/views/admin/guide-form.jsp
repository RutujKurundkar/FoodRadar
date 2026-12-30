<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="${pageTitle}"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1><c:out value="${pageTitle}"/></h1>
    <c:set var="formAction" value="${base}/admin/guides"/>
    <c:if test="${not empty guideId}">
        <c:set var="formAction" value="${base}/admin/guides/${guideId}"/>
    </c:if>

    <form:form method="post" action="${formAction}" modelAttribute="guideForm">
        <label for="title">Title</label>
        <form:input path="title"/>
        <form:errors path="title" cssClass="field-error"/>

        <label for="area">Area</label>
        <form:input path="area"/>
        <form:errors path="area" cssClass="field-error"/>

        <label for="category">Category or cuisine</label>
        <form:input path="category" placeholder="e.g. Street food"/>
        <form:errors path="category" cssClass="field-error"/>

        <label for="description">Description</label>
        <form:textarea path="description" rows="4"/>
        <form:errors path="description" cssClass="field-error"/>

        <label class="check"><form:checkbox path="active"/> Visible to users</label>
        <div class="actions">
            <button>Save guide</button>
            <a href="${base}/admin/guides">Cancel</a>
        </div>
    </form:form>
</main>

<%@ include file="../fragments/footer.jsp" %>
