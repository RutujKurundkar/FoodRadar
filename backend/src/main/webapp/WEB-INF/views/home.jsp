
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:set var="title" value="Home"/>

<%@ include file="fragments/header.jsp"%>

<main class="simple-home">

    <!-- Hero Section -->
    <section class="simple-hero">

        <span class="simple-label">WELCOME TO FOODRADAR</span>

        <h1>Find good food near you.</h1>

        <p>
            Discover nearby restaurants and cafés, compare ratings
            and prices, and save your favourite places.
        </p>

        <c:choose>

            <c:when test="${currentRole == 'ADMIN'}">
                <a href="${base}/admin/dashboard" class="simple-button">
                    Open Dashboard
                </a>
            </c:when>

            <c:when test="${currentRole == 'USER'}">
                <a href="${base}/user/search" class="simple-button">
                    Find Restaurants
                </a>
            </c:when>

            <c:otherwise>
                <a href="${base}/register" class="simple-button">
                    Get Started
                </a>

                <a href="${base}/login" class="simple-login-link">
                    Already have an account? Log in
                </a>
            </c:otherwise>

        </c:choose>

    </section>

    <!-- Features -->
    <section class="simple-features" id="how">

        <h2>What you can do</h2>

        <div class="simple-feature-grid">

            <div class="simple-feature-card">
                <i class="fa-solid fa-location-dot"></i>
                <h3>Find Nearby</h3>
                <p>Discover restaurants around your location.</p>
            </div>

            <div class="simple-feature-card">
                <i class="fa-solid fa-star"></i>
                <h3>Compare Places</h3>
                <p>Check ratings, reviews and price levels.</p>
            </div>

            <div class="simple-feature-card">
                <i class="fa-solid fa-heart"></i>
                <h3>Save Favourites</h3>
                <p>Save places you would like to visit.</p>
            </div>

        </div>

    </section>

</main>

<%@ include file="fragments/footer.jsp"%>
