<%@ page pageEncoding="UTF-8" %>
<c:set var="base" value="${pageContext.request.contextPath}"/>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${title}"/> | FoodRadar</title>
    <link rel="stylesheet" href="${base}/css/app.css">
</head>
<body>
<header>
    <nav>
        <a class="brand" href="${base}/">FoodRadar</a>
        <%-- Show links for the signed-in person's role. --%>
        <c:choose>
            <c:when test="${currentRole == 'ADMIN'}">
                <a href="${base}/admin/dashboard">Dashboard</a>
                <a href="${base}/admin/users">Users</a>
                <a href="${base}/admin/guides">Food guides</a>
            </c:when>
            <c:when test="${currentRole == 'USER'}">
                <a href="${base}/user/search">Search</a>
                <a href="${base}/user/favourites">Favourites</a>
                <a href="${base}/user/history">My searches</a>
                <a href="${base}/guides">Food guides</a>
            </c:when>
            <c:otherwise>
                <a href="${base}/#how">How it works</a>
                <a href="${base}/login">Log in</a>
                <a href="${base}/register">Create account</a>
            </c:otherwise>
        </c:choose>
        <c:if test="${currentUserName != null}">
            <span>Hi, <c:out value="${currentUserName}"/></span>
            <form method="post" action="${base}/logout">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                <button class="secondary">Sign out</button>
            </form>
        </c:if>
    </nav>
</header>
<c:if test="${demoMode}">
    <div class="demo">Demo mode · Sample places and temporary data</div>
</c:if>
