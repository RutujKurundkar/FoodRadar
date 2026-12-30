<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="Place details"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <a href="${base}/user/search">Back to search</a>
    <c:set var="place" value="${details.place}"/>
    <h1><c:out value="${place.name}"/></h1>
    <p><c:out value="${place.address}"/></p>
    <table>
        <tr><th>Rating</th><td><c:out value="${place.rating}" default="Not rated"/></td></tr>
        <tr>
            <th>Price level</th>
            <td><c:out value="${empty place.priceLevel ? 'Not available' : fn:replace(place.priceLevel, 'PRICE_LEVEL_', '')}"/></td>
        </tr>
        <tr><th>Opening status</th><td><c:out value="${place.openNow == 'UNKNOWN' ? 'Not available' : place.openNow}"/></td></tr>
        <tr><th>Phone</th><td><c:out value="${empty details.phone ? 'Not available' : details.phone}"/></td></tr>
        <tr>
            <th>Website</th>
            <td>
                <c:choose>
                    <c:when test="${not empty details.website}">
                        <a href="${fn:escapeXml(details.website)}" target="_blank" rel="noopener noreferrer">Visit website</a>
                    </c:when>
                    <c:otherwise>Not available</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
    <h2>Opening hours</h2>
    <c:if test="${empty details.weekdayDescriptions}"><p>Hours unavailable.</p></c:if>
    <ul>
        <c:forEach items="${details.weekdayDescriptions}" var="line">
            <li><c:out value="${line}"/></li>
        </c:forEach>
    </ul>
    <div class="actions">
        <c:if test="${not empty place.googleMapsUri}">
            <a href="${fn:escapeXml(place.googleMapsUri)}" target="_blank" rel="noopener noreferrer">Open in Google Maps</a>
        </c:if>
        <%@ include file="../fragments/save-favourite.jsp" %>
    </div>
    <p><small>${demoMode ? 'Sample place details.' : 'Place details and ratings supplied by Google.'} Information varies by place.</small></p>
</main>

<%@ include file="../fragments/footer.jsp" %>
