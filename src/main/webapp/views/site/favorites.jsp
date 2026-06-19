<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Video Yêu Thích</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-light">

    <jsp:include page="../common/_header.jsp" />

    <div class="container my-5">
        <h3 class="text-uppercase border-bottom pb-3 mb-4 text-danger">
            <i class="fa-solid fa-heart"></i> Video Yêu Thích Của Tôi
        </h3>

        <c:choose>
            <%-- TRƯỜNG HỢP 1: DANH SÁCH TRỐNG --%>
            <c:when test="${empty favVideos}">
                <div class="alert alert-warning text-center py-5 shadow-sm" role="alert">
                    <i class="fa-regular fa-folder-open fa-3x mb-3 text-secondary"></i>
                    <p class="fw-bold fs-5 mb-1">Bạn chưa bấm thích video nào cả!</p>
                    <p class="text-muted small">Hãy quay lại trang chủ và khám phá những video hấp dẫn nhé.</p>
                    <a href="${pageContext.request.contextPath}/HomeServlet" class="btn btn-warning btn-sm fw-bold mt-2">
                        Quay lại trang chủ
                    </a>
                </div>
            </c:when>

            <%-- TRƯỜNG HỢP 2: CÓ VIDEO TRONG DANH SÁCH --%>
            <c:otherwise>
                <div class="row row-cols-1 row-cols-md-3 g-4">
                    <%-- Duyệt qua từng video trong danh sách favVideos nhận được từ Servlet --%>
                    <c:forEach var="video" items="${favVideos}">
                        <div class="col">
                            <div class="card h-100 shadow-sm border-0">
                                <img src="${video.poster}" class="card-img-top" alt="${video.title}" style="height: 200px; object-fit: cover;">
                                
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="card-title text-dark fw-bold text-truncate">${video.title}</h5>
                                        <p class="card-text text-muted small text-truncate-2" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">
                                            ${video.description}
                                        </p>
                                    </div>
                                    
                                    <div class="d-flex justify-content-between align-items-center mt-3 border-top pt-2">
                                        <a href="${pageContext.request.contextPath}/VideoDetailServlet?id=${video.id}" class="btn btn-sm btn-outline-primary fw-bold">
                                            <i class="fa-solid fa-play"></i> Xem ngay
                                        </a>
                                        <a href="${pageContext.request.contextPath}/VideoInteract?action=like&videoId=${video.id}" class="btn btn-sm btn-link text-danger text-decoration-none fw-bold">
                                            <i class="fa-solid fa-heart-crack"></i> Bỏ thích
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>