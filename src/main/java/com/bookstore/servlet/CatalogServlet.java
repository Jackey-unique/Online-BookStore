package com.bookstore.servlet;

import com.bookstore.dao.BookDao;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/catalog")
public class CatalogServlet extends BaseServlet {
    private final BookDao bookDao = new BookDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        prepareCommonData(request);
        String categoryId = request.getParameter("categoryId");
        if (categoryId != null && !categoryId.isBlank()) {
            request.setAttribute("books", bookDao.findByCategory(Integer.parseInt(categoryId)));
            request.setAttribute("selectedCategoryId", Integer.parseInt(categoryId));
        } else {
            request.setAttribute("books", bookDao.findAll());
        }
        ViewUtil.forward("catalog.jsp", request, response);
    }
}
