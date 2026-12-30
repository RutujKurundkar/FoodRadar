<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="Search results"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <div class="row">
        <h1>Search results (<c:out value="${resultCount}"/>)</h1>
        <a href="${base}/user/search">Change search</a>
    </div>
    <%@ include file="../fragments/location.jsp" %>

    <c:if test="${empty places}">
        <p>No matching places. Try a different area or change your filters.</p>
        <a href="${base}/user/search">Try another search</a>
    </c:if>

    <c:forEach items="${places}" var="place">
        <article>
            <h2><c:out value="${place.name}"/></h2>
            <p><c:out value="${place.address}"/></p>
            <p>
                <strong>Rating</strong> <c:out value="${place.rating}" default="N/A"/>
                (<c:out value="${place.userRatingCount}" default="0"/> reviews)
                · ${place.openNow == 'OPEN' ? 'Open now' : place.openNow == 'CLOSED' ? 'Closed' : 'Hours unknown'}
                <c:if test="${place.distanceKm != null}"> · <c:out value="${place.distanceKm}"/> km approx.</c:if>
            </p>
            <p>
                <strong>Price</strong>
                <c:out value="${empty place.priceLevel ? 'Unavailable' : fn:replace(place.priceLevel, 'PRICE_LEVEL_', '')}"/>
                · <c:choose>
                    <c:when test="${place.servesVegetarianFood == null}">Dietary info unknown</c:when>
                    <c:when test="${place.servesVegetarianFood}">Serves vegetarian food</c:when>
                    <c:otherwise>Vegetarian options not indicated</c:otherwise>
                </c:choose>
            </p>
            <div class="actions">
                <a class="button" href="${base}/user/places/${fn:escapeXml(place.id)}">View details</a>
                <c:if test="${not empty place.googleMapsUri}">
                    <a href="${fn:escapeXml(place.googleMapsUri)}" target="_blank" rel="noopener noreferrer">Directions</a>
                </c:if>
                <%@ include file="../fragments/save-favourite.jsp" %>
            </div>
        </article>
    </c:forEach>
    <p><small>Results may be limited or ranked. Distances are in a straight line. Prices are approximate.</small></p>
</main>

<%@ include file="../fragments/footer.jsp" %>
