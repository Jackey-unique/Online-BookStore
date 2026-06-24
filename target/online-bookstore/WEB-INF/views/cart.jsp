<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cart - Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>
<main class="page-shell">
    <section class="section-heading">
        <div>
            <p class="eyebrow">Shopping Cart</p>
            <h1>Selected Books</h1>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/catalog">Continue Shopping</a>
    </section>

    <section class="cart-layout">
        <div class="cart-table-card">
            <c:choose>
                <c:when test="${empty items}">
                    <div class="empty-state">
                        <h3>Your cart is empty</h3>
                        <p>Return to the catalog and add a book you like.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="cart-table">
                        <thead>
                        <tr>
                            <th>Book</th>
                            <th>Unit Price</th>
                            <th>Quantity</th>
                            <th>Subtotal</th>
                            <th>Action</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${items}" var="item">
                            <tr>
                                <td class="book-cell">
                                    <img src="${item.coverUrl}" alt="${item.title}">
                                    <span>${item.title}</span>
                                </td>
                                <td>$${item.price}</td>
                                <td>
                                    <form class="inline-form" action="${pageContext.request.contextPath}/cart" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="bookId" value="${item.bookId}">
                                        <input class="qty-input" type="number" min="0" name="quantity" value="${item.quantity}">
                                        <button class="btn btn-secondary" type="submit">Update</button>
                                    </form>
                                </td>
                                <td>$${item.subtotal}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/cart" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="bookId" value="${item.bookId}">
                                        <button class="btn btn-danger" type="submit">Remove</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <aside class="summary-card">
            <p class="eyebrow">Summary</p>
            <h3>Order Summary</h3>
            <div class="summary-line">
                <span>Total Items</span>
                <strong>${cartCount}</strong>
            </div>
            <div class="summary-line">
                <span>Total Amount</span>
                <strong>$${totalPrice}</strong>
            </div>
            <button class="btn btn-primary btn-full" type="button">Place Order</button>
        </aside>
    </section>
</main>
</body>
</html>
