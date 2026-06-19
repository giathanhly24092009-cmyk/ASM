package com.oe.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Điều hướng sang file giao diện đổi mật khẩu trong thư mục site
        request.getRequestDispatcher("/views/site/change-password.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Nhận dữ liệu từ Form gửi lên
        String currentPass = request.getParameter("currentPassword");
        String newPass = request.getParameter("newPassword");
        String confirmPass = request.getParameter("confirmPassword");

        // TẠM THỜI: Kiểm tra trùng khớp cơ bản (Bạn sẽ kết hợp với UserDAO để update Database sau)
        if (!newPass.equals(confirmPass)) {
            request.setAttribute("error", "Xác nhận mật khẩu mới không trùng khớp!");
            request.getRequestDispatcher("/views/site/change-password.jsp").forward(request, response);
            return;
        }

        // Nếu thành công (Xử lý logic DAO ở đây)
        request.setAttribute("message", "Đổi mật khẩu thành công vũ trụ!");
        request.getRequestDispatcher("/views/site/change-password.jsp").forward(request, response);
    }
}
