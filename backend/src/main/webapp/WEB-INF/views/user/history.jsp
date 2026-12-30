<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="My searches"/>
<%@ include file="../fragments/header.jsp" %>

<main>
    <h1>My recent searches</h1>
    <c:if test="${empty history}">
        <p>No searches recorded yet. <a href="${base}/user/search">Find places</a></p>
    </c:if>
    <c:if test="${not empty history}">
        <div class="scroll">
            <table>
                <thead>
                    <tr>
                        <th>Keyword</th><th>Location</th><th>Radius</th>
                        <th>Price filter</th><th>Min. rating</th><th>When</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${history}" var="h">
                        <tr>
                            <td><c:out value="${empty h.searchKeyword ? 'Restaurants' : h.searchKeyword}"/></td>
                            <td><c:out value="${empty h.locationLabel ? 'Current location' : h.locationLabel}"/></td>
                            <td>
                                <c:choose>
                                    <c:when test="${empty h.radiusMeters}">Area search</c:when>
                                    <c:otherwise><c:out value="${h.radiusMeters}"/> m</c:otherwise>
                                </c:choose>
                            </td>
                            <td><c:out value="${empty h.priceFilter ? 'Any' : h.priceFilter}"/></td>
                            <td><c:out value="${empty h.ratingFilter ? 'Any' : h.ratingFilter}"/></td>
                            <td><c:out value="${h.createdAt}"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
</main>

<%@ include file="../fragments/footer.jsp" %>
