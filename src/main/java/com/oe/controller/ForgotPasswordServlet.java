package com.oe.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// BẮT BUỘC: Khai báo đúng URL pattern trùng với đường dẫn bị lỗi 404
@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Điều hướng sang file giao diện quên mật khẩu của bạn (ví dụ đặt trong views/site/forgot.jsp)
        request.getRequestDispatcher("/views/site/forgot.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Xử lý logic gửi mail/đổi mật khẩu ở đây
    }
}