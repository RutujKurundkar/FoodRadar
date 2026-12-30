<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="Favourites"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>Favourites</h1>
    <%@ include file="../fragments/messages.jsp" %>
    <c:if test="${empty favourites}">
        <p>No favourites yet. Save a place from your search results to see it here.</p>
        <a href="${base}/user/search">Find places</a>
    </c:if>
    <c:forEach items="${favourites}" var="f">
        <article class="row">
            <strong><c:out value="${f.placeName}"/></strong>
            <a href="${base}/user/places/${fn:escapeXml(f.googlePlaceId)}">View details</a>
            <form method="post" action="${base}/user/favourites/${f.id}/delete">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                <button class="danger">Remove</button>
            </form>
        </article>
    </c:forEach>
</main>

<%@ include file="../fragments/footer.jsp" %>
