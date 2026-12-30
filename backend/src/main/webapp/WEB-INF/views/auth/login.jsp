<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="title" value="Log in"/>
<%@ include file="../fragments/header.jsp" %>

<main class="narrow">
    <h1>Log in</h1>
    <c:if test="${param.expired != null}">
        <p class="field-error">Your session expired. Please log in again.</p>
    </c:if>
    <c:if test="${param.changed != null}">
        <p class="field-error">Your account changed. Log in again if your account is active.</p>
    </c:if>
    <c:if test="${param.error != null}">
        <p class="field-error">Invalid email or password, or your account is inactive.</p>
    </c:if>
    <c:if test="${param.disabled != null}">
        <p class="field-error">Your account is inactive. Please contact the administrator.</p>
    </c:if>
    <c:if test="${param.logout != null}">
        <p class="success">You have signed out.</p>
    </c:if>
    <c:if test="${param.registered != null}">
        <p class="success">Account created. You can log in now.</p>
    </c:if>

    <form id="loginForm" method="post" action="${base}/login">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

        <label for="loginEmail">Email address</label>
        <input id="loginEmail" name="username" inputmode="email" autocomplete="username"
               autocapitalize="none" spellcheck="false" required maxlength="190"
               class="${param.invalidEmail != null ? 'is-invalid' : ''}" aria-describedby="loginEmailFeedback">
        <div class="field-error" id="loginEmailFeedback" aria-live="polite">
            <c:if test="${param.invalidEmail != null}">Invalid email address. Try a name like suraj@gmail.com.</c:if>
        </div>

        <label for="loginPassword">Password</label>
        <input id="loginPassword" type="password" name="password" required
               autocomplete="current-password" aria-describedby="loginPasswordFeedback">
        <div class="field-error" id="loginPasswordFeedback" aria-live="polite"></div>

        <button type="submit">Log in</button>
    </form>
    <p>New to FoodRadar? <a href="${base}/register">Create an account</a></p>
</main>
<script src="${base}/js/login-validation.js"></script>

<%@ include file="../fragments/footer.jsp" %>
