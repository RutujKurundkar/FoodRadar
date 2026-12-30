<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="Search"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>Find food places</h1>
    <%@ include file="../fragments/messages.jsp" %>

    <form id="searchForm" method="post" action="${base}/user/places/search"
          data-base="${base}/user/location/" data-demo="${demoMode}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <%-- The location script fills these fields after the user chooses a place. --%>
        <input type="hidden" name="latitude" id="latitude">
        <input type="hidden" name="longitude" id="longitude">
        <input type="hidden" name="selection" id="selection" disabled>

        <label for="locationText">Location</label>
        <div class="row">
            <input id="locationText" name="locationText" value="${fn:escapeXml(request.locationText)}"
                   maxlength="180" autocomplete="off" placeholder="Area, city or address"
                   aria-describedby="locationError locationStatus" aria-controls="suggestions"
                   class="${not empty locationError ? 'is-invalid' : ''}">
            <button type="button" class="secondary" id="locateBtn" hidden>Use My Location</button>
        </div>
        <div class="field-error" id="locationError" role="alert"><c:out value="${locationError}"/></div>
        <div id="suggestions" class="options" aria-label="Address suggestions"></div>
        <div id="choices" class="options">
            <c:forEach items="${choices}" var="option">
                <button type="submit" name="selection" value="${fn:escapeXml(option.selection)}">
                    <c:out value="${option.address}"/>
                </button>
            </c:forEach>
            <c:if test="${not empty choices and not demoMode}"><div class="maps-credit">Google Maps</div></c:if>
        </div>
        <div class="row">
            <span id="locationSpinner" hidden>…</span>
            <small id="locationStatus" role="status">
                ${demoMode ? 'Try Kharghar, Wakad or CBD Belapur.' : 'Try Sector 17, Vashi or Wakad, Pune.'}
            </small>
            <button type="button" class="secondary" id="verifyLocation" hidden>Check address</button>
        </div>
        <noscript>Enter an area and select Find places. GPS and suggestions require JavaScript.</noscript>
        <%@ include file="../fragments/location.jsp" %>

        <div class="filters">
            <div>
                <label for="keyword">Food or restaurant</label>
                <input id="keyword" name="keyword" maxlength="100" placeholder="e.g. dosa or café"
                       value="${fn:escapeXml(request.keyword)}">
            </div>
            <div>
                <label for="modeSelect">Search mode</label>
                <select name="mode" id="modeSelect">
                    <option value="nearby">Nearby (GPS)</option>
                    <option value="text" ${request.mode == 'text' ? 'selected' : ''}>Manual area / keyword</option>
                </select>
            </div>
            <div>
                <label for="priceLevel">Price level</label>
                <select id="priceLevel" name="priceLevel">
                    <option value="ANY" ${request.priceLevel == 'ANY' ? 'selected' : ''}>Any price level</option>
                    <option value="PRICE_LEVEL_INEXPENSIVE" ${request.priceLevel == 'PRICE_LEVEL_INEXPENSIVE' ? 'selected' : ''}>Inexpensive</option>
                    <option value="PRICE_LEVEL_MODERATE" ${request.priceLevel == 'PRICE_LEVEL_MODERATE' ? 'selected' : ''}>Moderate</option>
                    <option value="PRICE_LEVEL_EXPENSIVE" ${request.priceLevel == 'PRICE_LEVEL_EXPENSIVE' ? 'selected' : ''}>Expensive</option>
                    <option value="PRICE_LEVEL_VERY_EXPENSIVE" ${request.priceLevel == 'PRICE_LEVEL_VERY_EXPENSIVE' ? 'selected' : ''}>Very expensive</option>
                </select>
            </div>
            <div>
                <label for="radiusMeters">GPS search radius</label>
                <select id="radiusMeters" name="radiusMeters">
                    <option value="1000" ${request.radiusMeters == 1000 ? 'selected' : ''}>1 km</option>
                    <option value="3000" ${request.radiusMeters == 3000 ? 'selected' : ''}>3 km</option>
                    <option value="5000" ${request.radiusMeters == 5000 ? 'selected' : ''}>5 km</option>
                    <option value="10000" ${request.radiusMeters == 10000 ? 'selected' : ''}>10 km</option>
                    <option value="20000" ${request.radiusMeters == 20000 ? 'selected' : ''}>20 km</option>
                </select>
            </div>
            <div>
                <label for="minRating">Minimum rating</label>
                <select id="minRating" name="minRating">
                    <option value="">Any rating</option>
                    <option value="3" ${request.minRating == 3 ? 'selected' : ''}>3.0+</option>
                    <option value="3.5" ${request.minRating == 3.5 ? 'selected' : ''}>3.5+</option>
                    <option value="4" ${request.minRating == 4 ? 'selected' : ''}>4.0+</option>
                    <option value="4.5" ${request.minRating == 4.5 ? 'selected' : ''}>4.5+</option>
                </select>
            </div>
            <label class="check">
                <input type="checkbox" name="vegetarianOnly" value="true" id="vegOnly" ${request.vegetarianOnly ? 'checked' : ''}>
                Serves vegetarian food
            </label>
        </div>
        <p><small>Some places may have no price or dietary information.</small></p>
        <button type="submit">Find places</button>
    </form>
</main>
<script src="${base}/js/app.js"></script>

<%@ include file="../fragments/footer.jsp" %>
