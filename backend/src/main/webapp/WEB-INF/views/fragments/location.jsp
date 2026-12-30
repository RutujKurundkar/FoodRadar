<%@ page pageEncoding="UTF-8" %>
<section id="addressCard" aria-live="polite" ${empty resolved ? 'hidden' : ''}>
    <div class="row">
        <strong id="addressTitle">${resolved.gps ? 'Your Current Location' : 'Selected Location'}</strong>
        <c:choose>
            <c:when test="${empty resolved}">
                <button type="button" id="changeLocation" class="secondary">Change Location</button>
            </c:when>
            <c:otherwise>
                <a href="${base}/user/search">Change Location</a>
            </c:otherwise>
        </c:choose>
    </div>
    <p id="fullAddress"><c:out value="${resolved.address}"/></p>
    <dl id="addressFields">
        <c:forEach items="${resolved.fields}" var="part">
            <div>
                <dt><c:out value="${part.key}"/></dt>
                <dd><c:out value="${part.value}"/></dd>
            </div>
        </c:forEach>
    </dl>
    <c:if test="${not demoMode}"><div class="maps-credit">Google Maps</div></c:if>
</section>
