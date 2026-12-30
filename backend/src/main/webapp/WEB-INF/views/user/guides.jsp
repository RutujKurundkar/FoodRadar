<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="title" value="Food guides"/>
<%@ include file="../fragments/header.jsp" %>

<main class="medium">
    <h1>Food guides</h1>
    <form class="row" method="get">
        <input name="q" value="${fn:escapeXml(q)}" aria-label="Area or guide title" placeholder="Search by area or guide title">
        <button>Search guides</button>
    </form>
    <c:if test="${empty guides}">
        <p>No guides found. <a href="${base}/guides">View all guides</a></p>
    </c:if>
    <c:forEach items="${guides}" var="g">
        <article>
            <h2><c:out value="${g.title}"/></h2>
            <small><c:out value="${g.area}"/> · <c:out value="${g.category}"/></small>
            <p><c:out value="${g.description}"/></p>
        </article>
    </c:forEach>
</main>

<%@ include file="../fragments/footer.jsp" %>
