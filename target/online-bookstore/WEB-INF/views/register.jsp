<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>
<main class="auth-page">
    <section class="auth-card">
        <div>
            <p class="eyebrow">Create Account</p>
            <h1>Create Your Account</h1>
            <p class="hero-text">Create an account to save your cart and enjoy a smoother bookstore experience.</p>
        </div>
        <c:if test="${not empty error}">
            <div class="alert error">${error}</div>
        </c:if>
        <form class="form-grid" action="${pageContext.request.contextPath}/register" method="post">
            <label>Full Name
                <input type="text" name="fullName" placeholder="Enter your full name" required>
            </label>
            <label>Username
                <input type="text" name="username" placeholder="Choose a username" required>
            </label>
            <label>Password
                <input type="password" name="password" placeholder="Choose a password" required>
            </label>
            <button class="btn btn-primary btn-full" type="submit">Create Account</button>
        </form>
    </section>
</main>
</body>
</html>
