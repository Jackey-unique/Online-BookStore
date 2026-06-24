package com.bookstore.servlet;

import com.bookstore.dao.UserDao;
import com.bookstore.model.User;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends BaseServlet {
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        prepareCommonData(request);
        ViewUtil.forward("login.jsp", request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        User user = userDao.findByUsernameAndPassword(username, password);
        if (user == null) {
            request.setAttribute("error", "Invalid username or password.");
            prepareCommonData(request);
            ViewUtil.forward("login.jsp", request, response);
            return;
        }
        request.getSession().setAttribute("currentUser", user);
        if ("ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/books");
        } else {
            response.sendRedirect(request.getContextPath() + "/catalog");
        }
    }
}
