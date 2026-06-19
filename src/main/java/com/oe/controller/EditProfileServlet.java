package com.oe.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.oe.entity.User;

@WebServlet("/edit-profile")
public class EditProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Kiểm tra xem user đã đăng nhập chưa từ Session
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser == null) {
            // Nếu chưa đăng nhập thì đá về trang chủ hoặc trang login tùy bạn
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }
        
        // Điều hướng sang file giao diện edit-profile.jsp
        request.getRequestDispatcher("/views/site/edit-profile.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null) {
            // Nhận dữ liệu cập nhật từ Form gửi lên
            String fullname = request.getParameter("fullname");
            String email = request.getParameter("email");
            
            // Gán lại giá trị mới cho đối tượng User hiện tại
            currentUser.setFullname(fullname);
            currentUser.setEmail(email);
            
            // TODO: Gọi UserDAO.update(currentUser) để cập nhật thực tế vào database tại đây
            
            // Cập nhật lại thông tin mới vào Session để Header hiển thị đúng
            session.setAttribute("currentUser", currentUser);
            
            request.setAttribute("message", "Cập nhật tọa độ hồ sơ thành công!");
        } else {
            request.setAttribute("error", "Phiên đăng nhập đã hết hạn!");
        }
        
        request.getRequestDispatcher("/views/site/edit-profile.jsp").forward(request, response);
    }
}