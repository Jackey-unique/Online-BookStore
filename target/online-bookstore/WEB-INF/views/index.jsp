<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>

<main class="page-shell">
    <section class="hero">
        <div class="hero-copy">
            <p class="eyebrow">Independent Bookstore</p>
            <h1>Readers' Market</h1>
            <p class="hero-text">Discover carefully selected books across fiction, business, technology, design, and personal growth. Build your reading list and shop with a fast, focused catalog experience.</p>
            <div class="hero-actions">
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/catalog">Browse Books</a>
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/login">Member Sign In</a>
            </div>
        </div>
        <div class="hero-panel">
            <div class="metric-card">
                <span>Categories</span>
                <strong>${categories.size()}</strong>
            </div>
            <div class="metric-card">
                <span>Curated Picks</span>
                <strong>${featuredBooks.size()}</strong>
            </div>
            <div class="metric-card accent">
                <span>Items in Cart</span>
                <strong>${cartCount}</strong>
            </div>
        </div>
    </section>

    <section class="feature-strip">
        <article>
            <h3>Curated Selection</h3>
            <p>Browse a focused catalog shaped for readers who want strong recommendations without clutter.</p>
        </article>
        <article>
            <h3>Fast Shopping</h3>
            <p>Add books from anywhere in the catalog and review your selections in the floating cart.</p>
        </article>
        <article>
            <h3>Fresh Inventory</h3>
            <p>New arrivals and staff picks are easy to manage so the storefront always feels current.</p>
        </article>
    </section>

    <section class="section-heading">
        <div>
            <p class="eyebrow">Staff Picks</p>
            <h2>Featured Books</h2>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/catalog">View Full Catalog</a>
    </section>

    <section class="book-grid home-preview">
        <c:forEach items="${featuredBooks}" var="book">
            <article class="book-card">
                <div class="book-cover">
                    <img src="${book.coverUrl}" alt="${book.title}">
                    <span class="badge">${book.categoryName}</span>
                </div>
                <div class="book-body">
                    <h3>${book.title}</h3>
                    <p class="author">${book.author}</p>
                    <p class="desc">${book.description}</p>
                    <div class="book-meta">
                        <strong>$${book.price}</strong>
                        <span>Stock ${book.stock}</span>
                    </div>
                    <a class="btn btn-primary btn-full" href="${pageContext.request.contextPath}/catalog">Choose in Catalog</a>
                </div>
            </article>
        </c:forEach>
    </section>
</main>
</body>
</html>
