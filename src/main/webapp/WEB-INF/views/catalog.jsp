<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalog - Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>
<c:set var="currentQuery" value="${empty param.categoryId ? '' : '?categoryId='.concat(param.categoryId)}"/>
<c:set var="returnUrl" value="${pageContext.request.contextPath}/catalog${currentQuery}"/>

<main class="page-shell">
    <section class="section-heading catalog-heading">
        <div>
            <p class="eyebrow">Shop Books</p>
            <h1>Find Your Next Read</h1>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/cart">View Cart</a>
    </section>

    <section class="catalog-layout cart-enabled">
        <aside class="sidebar">
            <div class="sidebar-card">
                <h3>Book Categories</h3>
                <a class="category-link ${empty selectedCategoryId ? 'active' : ''}" href="${pageContext.request.contextPath}/catalog">All Books</a>
                <c:forEach items="${categories}" var="category">
                    <a class="category-link ${selectedCategoryId == category.id ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/catalog?categoryId=${category.id}">
                        <span>${category.name}</span>
                        <small>${category.description}</small>
                    </a>
                </c:forEach>
            </div>
        </aside>

        <div class="content-area">
            <div class="book-grid">
                <c:forEach items="${books}" var="book">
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
                            <form class="ajax-add-form" action="${pageContext.request.contextPath}/cart" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="bookId" value="${book.id}">
                                <input type="hidden" name="redirect" value="${returnUrl}">
                                <button class="btn btn-primary btn-full add-to-cart-button"
                                        type="button"
                                        data-cart-action="${pageContext.request.contextPath}/cart"
                                        data-book-id="${book.id}"
                                        onclick="return addBookToCart(this);">Add to Cart</button>
                            </form>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </div>

        <aside class="floating-cart" data-cart-url="${pageContext.request.contextPath}/cart">
            <button class="floating-cart-toggle" type="button" aria-label="Open cart" aria-expanded="false">
                <span>Cart</span>
                <strong class="floating-cart-count">${cartCount}</strong>
            </button>
            <div class="floating-cart-card">
                <button class="floating-cart-close" type="button" aria-label="Close cart">Close</button>
                <div class="floating-cart-content">
                    <div class="floating-cart-head">
                        <div>
                            <p class="eyebrow">Live Cart</p>
                            <h3>Selected Books</h3>
                        </div>
                        <span class="cart-bubble">${cartCount}</span>
                    </div>

                    <c:choose>
                        <c:when test="${empty cartItems}">
                            <div class="floating-cart-empty">
                                <p>Your cart is empty</p>
                                <small>Add a book from the catalog and it will appear here immediately.</small>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="floating-cart-list">
                                <c:forEach items="${cartItems}" var="item">
                                    <div class="floating-cart-item">
                                        <img src="${item.coverUrl}" alt="${item.title}">
                                        <div class="floating-cart-copy">
                                            <strong>${item.title}</strong>
                                            <span>$${item.price} x ${item.quantity}</span>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <div class="floating-cart-footer">
                                <div class="summary-line">
                                    <span>Total</span>
                                    <strong>$${cartTotalPrice}</strong>
                                </div>
                                <a class="btn btn-primary btn-full" href="${pageContext.request.contextPath}/cart">Open Cart</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </aside>
    </section>
</main>
<script>
    var cartPanel = document.querySelector(".floating-cart");
    var cartContent = document.querySelector(".floating-cart-content");
    var cartToggle = document.querySelector(".floating-cart-toggle");
    var cartClose = document.querySelector(".floating-cart-close");
    var cartUrl = cartPanel ? cartPanel.getAttribute("data-cart-url") : "";

    function escapeHtml(value) {
        return String(value || "")
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#39;");
    }

    function setCartOpen(open) {
        if (!cartPanel || !cartToggle) {
            return;
        }
        if (open) {
            cartPanel.classList.add("is-open");
        } else {
            cartPanel.classList.remove("is-open");
        }
        cartToggle.setAttribute("aria-expanded", open ? "true" : "false");
    }

    function updateCartCount(count) {
        var countNode = document.querySelector(".floating-cart-count");
        if (countNode) {
            countNode.textContent = count;
        }
    }

    function cartHeader(count) {
        return '<div class="floating-cart-head">' +
            '<div><p class="eyebrow">Live Cart</p><h3>Selected Books</h3></div>' +
            '<span class="cart-bubble">' + escapeHtml(count) + '</span>' +
            '</div>';
    }

    function renderCart(cart, scrollX, scrollY) {
        var items = Array.isArray(cart.items) ? cart.items : [];
        var body = "";
        if (items.length === 0) {
            body = '<div class="floating-cart-empty">' +
                '<p>Your cart is empty</p>' +
                '<small>Add a book from the catalog and it will appear here immediately.</small>' +
                '</div>';
        } else {
            body = '<div class="floating-cart-list">' + items.map(function (item) {
                return '<div class="floating-cart-item">' +
                    '<img src="' + escapeHtml(item.coverUrl) + '" alt="' + escapeHtml(item.title) + '">' +
                    '<div class="floating-cart-copy">' +
                        '<strong>' + escapeHtml(item.title) + '</strong>' +
                        '<span>$' + escapeHtml(item.price) + ' x ' + escapeHtml(item.quantity) + '</span>' +
                    '</div>' +
                '</div>';
            }).join("") + '</div>' +
            '<div class="floating-cart-footer">' +
                '<div class="summary-line">' +
                    '<span>Total</span>' +
                    '<strong>$' + escapeHtml(cart.total) + '</strong>' +
                '</div>' +
                '<a class="btn btn-primary btn-full" href="' + escapeHtml(cartUrl) + '">Open Cart</a>' +
            '</div>';
        }

        cartContent.innerHTML = cartHeader(cart.count) + body;
        updateCartCount(cart.count);
        setCartOpen(true);
        cartContent.classList.remove("cart-updated");
        void cartContent.offsetWidth;
        cartContent.classList.add("cart-updated");
        window.scrollTo(scrollX, scrollY);
        setTimeout(function () {
            window.scrollTo(scrollX, scrollY);
        }, 0);
    }

    window.addBookToCart = function (button) {
        if (!button) {
            return false;
        }

        var scrollX = window.pageXOffset || document.documentElement.scrollLeft || 0;
        var scrollY = window.pageYOffset || document.documentElement.scrollTop || 0;
        var bookId = button.getAttribute("data-book-id");
        var actionUrl = button.getAttribute("data-cart-action") || cartUrl;
        if (!bookId || !actionUrl) {
            button.textContent = "Try Again";
            return false;
        }

        var originalText = button.textContent;
        button.disabled = true;
        button.textContent = "Adding...";

        var request = new XMLHttpRequest();
        request.open("POST", actionUrl, true);
        request.setRequestHeader("X-Requested-With", "XMLHttpRequest");
        request.setRequestHeader("Content-Type", "application/x-www-form-urlencoded;charset=UTF-8");
        request.onload = function () {
            button.disabled = false;
            if (request.status >= 200 && request.status < 300) {
                renderCart(JSON.parse(request.responseText), scrollX, scrollY);
                button.textContent = "Added";
                setTimeout(function () {
                    button.textContent = originalText;
                }, 700);
            } else {
                button.textContent = "Try Again";
            }
        };
        request.onerror = function () {
            button.disabled = false;
            button.textContent = "Try Again";
            window.scrollTo(scrollX, scrollY);
        };
        request.send("action=add&bookId=" + encodeURIComponent(bookId) + "&redirect=" + encodeURIComponent("${returnUrl}"));
        return false;
    };

    if (cartToggle) {
        cartToggle.onclick = function () {
            setCartOpen(!cartPanel.classList.contains("is-open"));
        };
    }

    if (cartClose) {
        cartClose.onclick = function () {
            setCartOpen(false);
        };
    }
</script>
</body>
</html>
