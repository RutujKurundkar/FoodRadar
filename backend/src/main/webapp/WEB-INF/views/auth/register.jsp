<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<c:set var="title" value="Create account"/>
<%@ include file="../fragments/header.jsp" %>

<main class="narrow">
    <h1>Create account</h1>
    <%@ include file="../fragments/messages.jsp" %>

    <form:form method="post" id="registerForm" modelAttribute="registerRequest">
        <label for="name">Full name</label>
        <form:input path="name" required="required" maxlength="100" autocomplete="name"
                    cssErrorClass="is-invalid" aria-describedby="nameFeedback" placeholder="Letters and spaces only"/>
        <div class="field-error" id="nameFeedback" aria-live="polite"><form:errors path="name"/></div>

        <label for="email">Email address</label>
        <form:input path="email" required="required" maxlength="190" autocomplete="email" inputmode="email"
                    autocapitalize="none" spellcheck="false" cssErrorClass="is-invalid"
                    aria-describedby="emailFeedback" placeholder="you@example.com"/>
        <div class="field-error" id="emailFeedback" aria-live="polite"><form:errors path="email"/></div>

        <label for="password">Password</label>
        <form:password path="password" required="required" minlength="8" maxlength="72" autocomplete="new-password"
                       cssErrorClass="is-invalid" aria-describedby="passwordFeedback" placeholder="At least 8 characters"/>
        <div class="field-error" id="passwordFeedback" aria-live="polite"><form:errors path="password"/></div>

        <label for="confirmPassword">Confirm password</label>
        <form:password path="confirmPassword" required="required" maxlength="72" autocomplete="new-password"
                       cssErrorClass="is-invalid" aria-describedby="confirmPasswordFeedback"/>
        <div class="field-error" id="confirmPasswordFeedback" aria-live="polite"><form:errors path="confirmPassword"/></div>

        <button type="submit">Create account</button>
    </form:form>
    <p>Already registered? <a href="${base}/login">Log in</a></p>
</main>
<script src="${base}/js/login-validation.js"></script>

<%@ include file="../fragments/footer.jsp" %>
