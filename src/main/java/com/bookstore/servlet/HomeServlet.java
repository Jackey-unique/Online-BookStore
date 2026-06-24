package com.bookstore.servlet;

import com.bookstore.dao.BookDao;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/home")
public class HomeServlet extends BaseServlet {
    private final BookDao bookDao = new BookDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        prepareCommonData(request);
        request.setAttribute("featuredBooks", bookDao.findAll().stream().limit(3).toList());
        ViewUtil.forward("index.jsp", request, response);
    }
}
