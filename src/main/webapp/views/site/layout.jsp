<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Entertainment - Night Sky Edition</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* Bảng màu Bầu trời đêm tự nhiên (Night Sky Palette) */
        :root {
            --night-deep: #0B132B;       /* Xanh đen thẳm của bầu trời đêm */
            --night-mid: #1C2541;        /* Xanh mực huyền bí */
            --starlight: #F1E3A1;        /* Vàng nhạt của ánh sao, ánh trăng */
            --aurora-soft: #48CAE4;      /* Xanh lam dịu như dải cực quang xa xa */
            --cloud-grey: #6C7A89;       /* Xám mây đêm */
        }

        body {
            /* Nền bầu trời đêm tự nhiên với ngàn sao lấp lánh */
            background: linear-gradient(rgba(11, 19, 43, 0.9), rgba(28, 37, 65, 0.95)), 
                        url('https://images.unsplash.com/photo-1506703719100-a0f3a48c0f86?q=80&w=1920') no-repeat center center fixed;
            background-size: cover;
            color: #E0E1DD;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        /* Tên thương hiệu phát sáng nhẹ như ánh trăng */
        h2 {
            color: var(--starlight);
            text-shadow: 0 0 8px rgba(241, 227, 161, 0.6);
            font-weight: 700;
            margin-top: 20px;
            letter-spacing: 1px;
        }

        /* Tiêu đề danh sách mang sắc màu mây đêm thanh tịnh */
        .main-title {
            color: #FFFFFF !important;
            text-shadow: 0 0 12px rgba(255, 255, 255, 0.3);
            font-weight: 700;
            letter-spacing: 1.5px;
        }

        /* Bộ chọn lọc nhanh tựa sương đêm */
        .filter-label {
            color: var(--aurora-soft);
            text-shadow: 0 0 4px rgba(72, 202, 228, 0.4);
        }

        .filter-select {
            width: 280px; 
            font-size: 13px; 
            border-radius: 6px;
            background-color: var(--night-deep);
            color: #FFFFFF;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
        }
        .filter-select:focus {
            background-color: var(--night-mid);
            color: #FFFFFF;
            border-color: var(--aurora-soft);
            box-shadow: 0 0 10px rgba(72, 202, 228, 0.5);
        }

        /* CARD VIDEO PHONG CÁCH ĐÊM THANH TỊNH */
        .video-card {
            background: rgba(28, 37, 65, 0.85); /* Khối màu xanh mực có độ trong suốt nhẹ */
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
            height: 100%;
            display: flex;
            flex-direction: column;
            border: 1px solid rgba(255, 255, 255, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease, border-color 0.3s ease;
        }

        /* Hiệu ứng hover như có ánh trăng lướt qua */
        .video-card:hover {
            transform: translateY(-5px);
            border-color: rgba(241, 227, 161, 0.5);
            box-shadow: 0 12px 30px rgba(241, 227, 161, 0.15);
        }

        /* Khung chứa ảnh - mờ ảo sương đêm */
        .poster-wrapper {
            background-color: #050914;
            width: 100%;
            height: 190px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            overflow: hidden;
        }
        
        .poster-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }
        .video-card:hover .poster-img {
            transform: scale(1.05);
        }

        /* Thân dưới của Card */
        .card-body-custom {
            padding: 18px 15px 15px 15px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .video-title {
            font-size: 15px;
            font-weight: 600;
            color: #FFFFFF;
            text-align: center;
            margin-bottom: 8px;
            line-height: 1.5;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            height: 45px;
        }

        /* Thống kê tương tác ánh sao */
        .like-count-text {
            font-size: 13px;
            color: #A5A9B4;
            text-align: center;
            margin-bottom: 15px;
        }

        /* Hệ thống nút bấm êm dịu hài hòa */
        .card-actions {
            display: flex;
            justify-content: space-between;
            gap: 10px;
        }
        
        .card-actions .btn {
            flex: 1;
            font-size: 12px;
            font-weight: 600;
            padding: 8px 10px;
            border-radius: 6px;
            text-transform: uppercase;
            transition: all 0.2s ease;
        }

        /* Nút Like chưa bấm - Viền sáng thanh lịch */
        .btn-like-status {
            background-color: transparent;
            color: var(--aurora-soft) !important;
            border: 1px solid var(--aurora-soft) !important;
        }
        .btn-like-status:hover {
            background-color: var(--aurora-soft);
            color: var(--night-deep) !important;
        }

        /* Nút Đã Like - Sắc vàng ấm áp của ánh trăng đầy đặn */
        .btn-liked-status {
            background-color: var(--starlight) !important;
            border: 1px solid var(--starlight) !important;
            color: var(--night-deep) !important;
        }
        .btn-liked-status:hover {
            background-color: transparent !important;
            color: var(--starlight) !important;
        }

        /* Nút Share - Sắc xám mây bạc nhẹ nhàng */
        .btn-share-custom {
            background-color: transparent !important;
            border: 1px solid rgba(255, 255, 255, 0.3) !important;
            color: #FFFFFF !important;
        }
        .btn-share-custom:hover {
            background-color: rgba(255, 255, 255, 0.1) !important;
            border-color: #FFFFFF !important;
        }

        /* Thanh phân trang */
        .pagination-custom .page-link {
            background-color: var(--night-deep);
            color: #A5A9B4;
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 6px 12px;
            font-size: 13px;
            transition: all 0.2s ease;
        }
        .pagination-custom .page-link:hover {
            background-color: var(--aurora-soft);
            color: var(--night-deep);
            border-color: var(--aurora-soft);
        }
        .pagination-custom .page-item.active .page-link {
            background-color: var(--starlight);
            border-color: var(--starlight);
            color: var(--night-deep);
            font-weight: bold;
        }
    </style>
</head>
<body>

    <jsp:include page="/views/common/_header.jsp" />

    <div class="container my-5">
        
        <div class="d-flex justify-content-center align-items-center gap-2 mb-5">
            <span class="filter-label font-monospace" style="font-size: 14px;">🌙 ĐỊA ĐIỂM QUAN SÁT:</span>
            <select class="form-select filter-select">
                <option selected>-- Chọn thể loại tiểu phẩm --</option>
                <option value="1">Hài kịch ngắn</option>
                <option value="2">Tiểu phẩm doanh nghiệp</option>
            </select>
        </div>

        <h3 class="text-center main-title text-uppercase mb-5">
            Danh sách tiểu phẩm nổi bật
        </h3>
        
        <div class="row g-4 justify-content-center">

            <c:forEach var="video" items="${videos}" varStatus="status">
                <div class="col-12 col-md-6 col-lg-4">
                    
                    <div class="video-card">
                        
                        <div class="poster-wrapper">
                            <img src="${video.poster}" class="poster-img" alt="${video.title}">
                        </div>
                        
                        <div class="card-body-custom">
                            <div class="video-title">${video.title}</div>
                            
                            <div class="like-count-text">
                                <i class="fa-regular fa-star text-warning"></i> Điểm yêu thích: 
                                <span class="fw-bold text-white">${not empty likeCountMap[video.id] ? likeCountMap[video.id] : 0}</span> lượt
                            </div>
                            
                            <div class="card-actions">
                                <c:choose>
                                    <c:when test="${likedMap[video.id]}">
                                        <a href="${pageContext.request.contextPath}/VideoInteract?action=like&videoId=${video.id}" 
                                           class="btn btn-liked-status d-flex align-items-center justify-content-center gap-1">
                                            <i class="fa-solid fa-heart"></i> Liked
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/VideoInteract?action=like&videoId=${video.id}" 
                                           class="btn btn-like-status d-flex align-items-center justify-content-center gap-1">
                                            <i class="fa-regular fa-heart"></i> Like
                                        </a>
                                    </c:otherwise>
                                </c:choose>

                                <a href="${pageContext.request.contextPath}/views/site/share.jsp?videoId=${video.id}&videoTitle=${video.title}" 
                                   class="btn btn-share-custom d-flex align-items-center justify-content-center gap-1">
                                    <i class="fa-regular fa-share-from-square"></i> Share
                                </a>
                            </div>
                        </div>
                        
                    </div>
                </div>
            </c:forEach>

        </div> 

        <nav class="d-flex justify-content-center mt-5">
            <ul class="pagination pagination-custom gap-2">
                <li class="page-item"><a class="page-link" href="#" aria-label="First"><i class="fa-solid fa-angles-left"></i></a></li>
                <li class="page-item"><a class="page-link" href="#" aria-label="Previous"><i class="fa-solid fa-angle-left"></i></a></li>
                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#" aria-label="Next"><i class="fa-solid fa-angle-right"></i></a></li>
                <li class="page-item"><a class="page-link" href="#" aria-label="Last"><i class="fa-solid fa-angles-right"></i></a></li>
            </ul>
        </nav>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>