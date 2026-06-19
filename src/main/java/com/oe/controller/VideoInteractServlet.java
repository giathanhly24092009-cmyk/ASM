package com.oe.controller;

import com.oe.dao.FavoriteDAO;
import com.oe.dao.ShareDAO;
import com.oe.dao.VideoDAO;
import com.oe.entity.Favorite;
import com.oe.entity.Share;
import com.oe.entity.User;
import com.oe.entity.Video;
import com.oe.utils.EmailUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Date;

@WebServlet("/VideoInteract")
public class VideoInteractServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private FavoriteDAO favoriteDAO = new FavoriteDAO();
    private ShareDAO shareDAO = new ShareDAO();
    private VideoDAO videoDAO = new VideoDAO();

    // XỬ LÝ CHỨC NĂNG LIKE / UNLIKE
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        // ĐÃ SỬA: Đổi từ "id" thành "videoId" để khớp chính xác với luồng truyền dữ liệu
        String videoId = request.getParameter("videoId"); 
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // Nếu chưa đăng nhập, bắt buộc chuyển hướng đến trang Login
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/AuthServlet?action=login");
            return;
        }

        if ("like".equals(action) && videoId != null) {
            // Kiểm tra xem video này có tồn tại thật dưới DB hay không trước khi Like
            Video currentVideo = videoDAO.findById(videoId);
            
            if (currentVideo == null) {
                // Nếu không tìm thấy video (tránh lỗi sập hệ thống), chuyển hướng về Home
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
                return;
            }

            // Kiểm tra xem người dùng hiện tại đã từng Like video này chưa
            Favorite favorite = favoriteDAO.findByUserIdAndVideoId(currentUser.getId(), videoId);
            
            if (favorite == null) {
                // Trường hợp 1: Chưa Like -> Tiến hành lưu thông tin Like mới
                Favorite newFav = new Favorite();
                newFav.setUser(currentUser);
                newFav.setVideo(currentVideo); // Gán thực thể video hợp lệ (Không lo bị NULL nữa)
                newFav.setLikeDate(new Date());
                
                favoriteDAO.create(newFav);
            } else {
                // Trường hợp 2: Đã Like rồi -> Tiến hành Unlike (Xóa bản ghi khỏi CSDL)
                favoriteDAO.delete(favorite.getId());
            }
            
            // Quay lại trang trước đó người dùng đang xem (hoặc về Home nếu không lấy được trang trước)
            String referer = request.getHeader("Referer");
            response.sendRedirect(referer != null ? referer : request.getContextPath() + "/HomeServlet");
        } else {
            // Nếu không thỏa mãn điều kiện, chuyển hướng an toàn về trang chủ
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    // XỬ LÝ GỬI FORM SHARE MAIL
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/AuthServlet?action=login");
            return;
        }

        if ("share".equals(action)) {
            String videoId = request.getParameter("videoId");
            String emailsInput = request.getParameter("emails");

            Video video = videoDAO.findById(videoId);

            if (video != null && emailsInput != null && !emailsInput.trim().isEmpty()) {
                try {
                    // 1. Lưu lịch sử share vào CSDL
                    Share share = new Share();
                    share.setUser(currentUser);
                    share.setVideo(video);
                    share.setEmails(emailsInput);
                    share.setShareDate(new Date());
                    shareDAO.create(share);

                    // 2. Tạo nội dung Email HTML gửi đi
                    String subject = currentUser.getFullname() + " đã chia sẻ một video giải trí cho bạn!";
                    
                    // Tạo đường dẫn động dẫn thẳng tới trang xem chi tiết video đó
                    String currentUrl = request.getRequestURL().toString();
                    String videoUrl = currentUrl.replace(request.getRequestURI(), "") 
                                      + request.getContextPath() + "/VideoDetailServlet?id=" + video.getId();

                    String emailContent = "<div style='font-family: Arial, sans-serif; border: 1px solid #ddd; padding: 20px; max-width: 600px;'>"
                            + "<h2 style='color: #ff9900;'>ONLINE ENTERTAINMENT</h2>"
                            + "<p>Xin chào,</p>"
                            + "<p>Bạn của bạn (thành viên <b>" + currentUser.getFullname() + "</b>) vừa chia sẻ cho bạn một video hấp dẫn:</p>"
                            + "<h3 style='color: #333;'>" + video.getTitle() + "</h3>"
                            + "<p>Bấm vào liên kết dưới đây để thưởng thức ngay:</p>"
                            + "<p><a href='" + videoUrl + "' style='background: #ff9900; color: #fff; padding: 10px 20px; text-decoration: none; border-radius: 5px; display: inline-block;'>Xem Video Ngay</a></p>"
                            + "<hr/>"
                            + "<small style='color: #777;'>Đây là thư tự động từ hệ thống Assignment JavaWeb.</small>"
                            + "</div>";

                    // Gửi email thực tế thông qua JavaMail tiện ích
                    EmailUtils.sendEmail(emailsInput, subject, emailContent);
                    
                    request.setAttribute("message", "Chia sẻ và gửi mail thành công!");
                } catch (Exception e) {
                    e.printStackTrace();
                    request.setAttribute("error", "Lỗi gửi mail: " + e.getMessage());
                }
            }
            // Chuyển hướng người dùng về trang chủ sau khi xử lý thành công
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }
}