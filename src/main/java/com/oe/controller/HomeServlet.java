package com.oe.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.oe.dao.FavoriteDAO;
import com.oe.dao.VideoDAO;
import com.oe.entity.Favorite;
import com.oe.entity.User;
import com.oe.entity.Video;

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private VideoDAO videoDAO = new VideoDAO();
    private FavoriteDAO favoriteDAO = new FavoriteDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Lấy toàn bộ danh sách video đang hoạt động (Active = true)
        List<Video> videos = videoDAO.findAllActive(); 
        
        // 2. Kiểm tra trạng thái cá nhân (Đã Like chưa) nếu user đã đăng nhập
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        Map<String, Boolean> likedMap = new HashMap<>();
        if (currentUser != null) {
            List<Favorite> favorites = favoriteDAO.findVideosLikedByUser(currentUser.getId());
            for (Favorite fav : favorites) {
                if (fav.getVideo() != null) {
                    likedMap.put(fav.getVideo().getId(), true);
                }
            }
        }
        
        // --- ĐOẠN ĐÃ THÊM: ĐẾM TỔNG SỐ LƯỢT LIKE CỦA TỪNG VIDEO ---
        // Tạo một Map để lưu trữ: Key = VideoId, Value = Tổng số lượt thích (Like)
        Map<String, Long> likeCountMap = new HashMap<>();
        for (Video video : videos) {
            Long totalLikes = favoriteDAO.countLikesByVideoId(video.getId());
            likeCountMap.put(video.getId(), totalLikes);
        }
        // --------------------------------------------------------
        
        // 3. Đẩy dữ liệu sang giao diện JSP
        request.setAttribute("videos", videos);
        request.setAttribute("likedMap", likedMap);
        request.setAttribute("likeCountMap", likeCountMap); // Đẩy Map đếm lượt thích sang JSP
        
        // Điều hướng sang file layout hoặc trang chủ của bạn
        request.getRequestDispatcher("/views/site/layout.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}