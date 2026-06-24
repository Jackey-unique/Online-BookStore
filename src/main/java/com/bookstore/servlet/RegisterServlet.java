package com.bookstore.servlet;

import com.bookstore.dao.UserDao;
import com.bookstore.model.User;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends BaseServlet {
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        prepareCommonData(request);
        ViewUtil.forward("register.jsp", request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (userDao.existsByUsername(username)) {
            request.setAttribute("error", "That username is already taken. Please choose another one.");
            prepareCommonData(request);
            ViewUtil.forward("register.jsp", request, response);
            return;
        }

        User user = new User();
        user.setFullName(fullName);
        user.setUsername(username);
        user.setPassword(password);
        user.setRole("USER");
        userDao.save(user);
        response.sendRedirect(request.getContextPath() + "/login?registered=1");
    }
}
