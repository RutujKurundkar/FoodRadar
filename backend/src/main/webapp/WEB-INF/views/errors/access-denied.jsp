<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Access denied"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>403 · Access denied</h1>
    <p>This area is unavailable to your account.</p>
    <a href="${base}/">Back to FoodRadar</a>
</main>

<%@ include file="../fragments/footer.jsp" %>
