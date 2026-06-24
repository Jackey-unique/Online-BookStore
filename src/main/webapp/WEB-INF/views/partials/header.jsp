<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header class="site-header">
    <a class="brand" href="${pageContext.request.contextPath}/home">
        <span class="brand-mark">OB</span>
        <span>
            <strong>Readers' Market</strong>
            <small>Books, curated daily</small>
        </span>
    </a>
    <nav class="nav-links">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/catalog">Catalog</a>
        <a href="${pageContext.request.contextPath}/cart">Cart (${cartCount})</a>
        <a href="${pageContext.request.contextPath}/admin/books">Admin</a>
        <c:choose>
            <c:when test="${not empty currentUser}">
                <span class="user-chip">${currentUser.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout">Log out</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login">Log in</a>
                <a href="${pageContext.request.contextPath}/register">Register</a>
            </c:otherwise>
        </c:choose>
    </nav>
</header>
