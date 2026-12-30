<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Place unavailable"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>We couldn't load the place details</h1>
    <p class="field-error"><c:out value="${error}"/></p>
    <a href="${base}/user/search">Back to search</a>
</main>

<%@ include file="../fragments/footer.jsp" %>
