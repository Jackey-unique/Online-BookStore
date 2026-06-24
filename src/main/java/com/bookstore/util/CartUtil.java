package com.bookstore.util;

import com.bookstore.model.Book;
import com.bookstore.model.CartItem;
import jakarta.servlet.http.HttpSession;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public final class CartUtil {
    private CartUtil() {
    }

    @SuppressWarnings("unchecked")
    public static Map<Integer, CartItem> getCart(HttpSession session) {
        Object cart = session.getAttribute("cart");
        if (cart == null) {
            Map<Integer, CartItem> newCart = new LinkedHashMap<>();
            session.setAttribute("cart", newCart);
            return newCart;
        }
        return (Map<Integer, CartItem>) cart;
    }

    public static void addBook(HttpSession session, Book book) {
        Map<Integer, CartItem> cart = getCart(session);
        CartItem item = cart.get(book.getId());
        if (item == null) {
            item = new CartItem();
            item.setBookId(book.getId());
            item.setTitle(book.getTitle());
            item.setPrice(book.getPrice());
            item.setQuantity(1);
            item.setCoverUrl(book.getCoverUrl());
            cart.put(book.getId(), item);
        } else {
            item.setQuantity(item.getQuantity() + 1);
        }
    }

    public static void updateQuantity(HttpSession session, int bookId, int quantity) {
        Map<Integer, CartItem> cart = getCart(session);
        if (quantity <= 0) {
            cart.remove(bookId);
        } else if (cart.containsKey(bookId)) {
            cart.get(bookId).setQuantity(quantity);
        }
    }

    public static void remove(HttpSession session, int bookId) {
        getCart(session).remove(bookId);
    }

    public static int countItems(HttpSession session) {
        return getCart(session).values().stream().mapToInt(CartItem::getQuantity).sum();
    }

    public static BigDecimal totalPrice(HttpSession session) {
        return getCart(session).values().stream()
            .map(CartItem::getSubtotal)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public static Collection<CartItem> items(HttpSession session) {
        return getCart(session).values();
    }
}
