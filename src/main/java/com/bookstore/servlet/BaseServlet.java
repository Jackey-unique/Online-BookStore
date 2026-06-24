package com.bookstore.servlet;

import com.bookstore.dao.CategoryDao;
import com.bookstore.util.CartUtil;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;

public abstract class BaseServlet extends HttpServlet {
    protected void prepareCommonData(HttpServletRequest request) {
        request.setAttribute("categories", new CategoryDao().findAll());
        request.setAttribute("cartCount", CartUtil.countItems(request.getSession()));
        request.setAttribute("cartItems", CartUtil.items(request.getSession()));
        request.setAttribute("cartTotalPrice", CartUtil.totalPrice(request.getSession()));
        request.setAttribute("currentUser", request.getSession().getAttribute("currentUser"));
    }
}
