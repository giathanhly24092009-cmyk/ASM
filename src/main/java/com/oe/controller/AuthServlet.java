package com.oe.controller;

import com.oe.dao.UserDAO;
import com.oe.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            request.getSession().removeAttribute("currentUser");
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        } else {
            request.getRequestDispatcher("/views/site/login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("username");
        String pass = request.getParameter("password");

        User user = userDAO.findById(id);
        if (user != null && user.getPassword().equals(pass)) {
            request.getSession().setAttribute("currentUser", user);
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        } else {
            request.setAttribute("message", "Sai tài khoản hoặc mật khẩu!");
            request.getRequestDispatcher("/views/site/login.jsp").forward(request, response);
        }
    }
}