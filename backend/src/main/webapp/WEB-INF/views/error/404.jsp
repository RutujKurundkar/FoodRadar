<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Page unavailable"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>Page unavailable</h1>
    <p>The requested item may have been removed.</p>
    <a href="${base}/">Back to FoodRadar</a>
</main>

<%@ include file="../fragments/footer.jsp" %>
