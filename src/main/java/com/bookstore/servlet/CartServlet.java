package com.bookstore.servlet;

import com.bookstore.dao.BookDao;
import com.bookstore.model.CartItem;
import com.bookstore.model.Book;
import com.bookstore.util.CartUtil;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.Collection;

@WebServlet("/cart")
public class CartServlet extends BaseServlet {
    private final BookDao bookDao = new BookDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        prepareCommonData(request);
        request.setAttribute("items", CartUtil.items(request.getSession()));
        request.setAttribute("totalPrice", CartUtil.totalPrice(request.getSession()));
        ViewUtil.forward("cart.jsp", request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String action = request.getParameter("action");
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        if ("add".equals(action)) {
            Book book = bookDao.findById(bookId);
            if (book != null) {
                CartUtil.addBook(request.getSession(), book);
            }
        } else if ("update".equals(action)) {
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            CartUtil.updateQuantity(request.getSession(), bookId, quantity);
        } else if ("remove".equals(action)) {
            CartUtil.remove(request.getSession(), bookId);
        }

        if (isAjax(request)) {
            writeCartJson(request, response);
            return;
        }

        String redirect = request.getParameter("redirect");
        if (redirect != null && !redirect.isBlank()) {
            response.sendRedirect(redirect);
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private boolean isAjax(HttpServletRequest request) {
        return "XMLHttpRequest".equals(request.getHeader("X-Requested-With"));
    }

    private void writeCartJson(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Collection<CartItem> items = CartUtil.items(request.getSession());
        response.setContentType("application/json;charset=UTF-8");
        StringBuilder json = new StringBuilder();
        json.append("{\"count\":")
            .append(CartUtil.countItems(request.getSession()))
            .append(",\"total\":\"")
            .append(formatMoney(CartUtil.totalPrice(request.getSession())))
            .append("\",\"items\":[");

        boolean first = true;
        for (CartItem item : items) {
            if (!first) {
                json.append(',');
            }
            json.append("{\"bookId\":").append(item.getBookId())
                .append(",\"title\":\"").append(escapeJson(item.getTitle())).append('"')
                .append(",\"price\":\"").append(formatMoney(item.getPrice())).append('"')
                .append(",\"quantity\":").append(item.getQuantity())
                .append(",\"coverUrl\":\"").append(escapeJson(item.getCoverUrl())).append("\"}");
            first = false;
        }
        json.append("]}");
        response.getWriter().write(json.toString());
    }

    private String formatMoney(BigDecimal value) {
        return value.stripTrailingZeros().toPlainString();
    }

    private String escapeJson(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("\\", "\\\\")
            .replace("\"", "\\\"")
            .replace("\r", "\\r")
            .replace("\n", "\\n");
    }
}
