package com.oe.controller;

import com.oe.dao.FavoriteDAO;
import com.oe.entity.User;
import com.oe.entity.Video;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/FavoriteServlet")
public class FavoriteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // 1. Bảo mật: Nếu chưa đăng nhập, không cho xem danh sách yêu thích
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/AuthServlet?action=login");
            return;
        }

        // 2. Gọi hàm từ FavoriteDAO để lấy danh sách các Video mà User này đã thích
        // Sử dụng hàm lấy trực tiếp List<Video> đã tối ưu ở các bước trước
        List<Video> favoriteVideos = favoriteDAO.findFavoriteVideosByUserId(currentUser.getId());

        // 3. Đẩy danh sách video này sang giao diện JSP dưới dạng một thuộc tính (Attribute)
        request.setAttribute("favVideos", favoriteVideos);

        // 4. Đường dẫn dẫn tới file giao diện hiển thị (Đặt trong thư mục views/site giống các file của bạn)
        request.getRequestDispatcher("/views/site/favorites.jsp").forward(request, response);
    }
}