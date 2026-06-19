<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Send Video to Friend</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-light">

    <jsp:include page="/views/common/_header.jsp" />

    <div class="container my-5 d-flex justify-content-center">
        <div class="card shadow-sm" style="width: 100%; max-width: 500px; border-radius: 8px; overflow: hidden;">
            <div class="card-header text-white text-center py-3 fw-bold" style="background-color: #b31d1d;">
                <i class="fa-solid fa-paper-plane me-1"></i> SEND VIDEO TO FRIEND
            </div>
            <div class="card-body p-4 bg-white">
                <form action="${pageContext.request.contextPath}/VideoInteract?action=share" method="POST">
                    <input type="hidden" name="videoId" value="${param.videoId}" />

                    <div class="mb-3 p-3 rounded" style="background-color: #f8f9fa; border-left: 4px solid #b31d1d;">
                        <label class="form-label text-secondary small mb-1">Tiểu phẩm đang chọn:</label>
                        <div class="fw-bold text-dark text-uppercase"><i class="fa-solid fa-circle-play text-danger me-2"></i>${param.videoTitle}</div>
                    </div>

                    <div class="mb-3">
                        <label for="emails" class="form-label fw-semibold text-secondary">Your Friend's Email Address</label>
                        <input type="text" class="form-control" id="emails" name="emails" placeholder="email1@gmail.com, email2@gmail.com" required>
                        <div class="form-text mt-2 small text-muted"><i class="fa-solid fa-info-circle me-1"></i>Các địa chỉ email cách nhau bằng dấu phẩy (,).</div>
                    </div>

                    <button type="submit" class="btn btn-warning w-100 py-2 fw-bold text-dark"><i class="fa-solid fa-share-from-square me-1"></i> Send Now</button>
                    <div class="text-center mt-3"><a href="${pageContext.request.contextPath}/HomeServlet" class="text-decoration-none small text-secondary">Quay lại trang chủ</a></div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>