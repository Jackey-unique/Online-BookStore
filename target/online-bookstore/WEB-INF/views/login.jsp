<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Log In - Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>
<main class="auth-page">
    <section class="auth-card">
        <div>
            <p class="eyebrow">Member Access</p>
            <h1>Welcome Back</h1>
            <p class="hero-text">Log in to manage your cart, continue shopping, and keep your reading selections organized.</p>
        </div>
        <c:if test="${param.registered == '1'}">
            <div class="alert success">Registration complete. Please log in.</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert error">${error}</div>
        </c:if>
        <form class="form-grid" action="${pageContext.request.contextPath}/login" method="post">
            <label>Username
                <input type="text" name="username" placeholder="Enter your username" required>
            </label>
            <label>Password
                <input type="password" name="password" placeholder="Enter your password" required>
            </label>
            <button class="btn btn-primary btn-full" type="submit">Log In</button>
        </form>
    </section>
</main>
</body>
</html>
