<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đổi Mật Khẩu - Cosmic Galaxy</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --neon-blue: #00f0ff;
            --neon-pink: #ff007f;
            --neon-green: #39ff14;
            --space-dark: rgba(10, 10, 25, 0.9);
        }
        body {
            background: linear-gradient(var(--space-dark), var(--space-dark)), 
                        url('https://images.unsplash.com/photo-1506318137071-a8e063b4bec0?q=80&w=1920') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
            font-family: 'Segoe UI', sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .change-card {
            background: rgba(15, 15, 30, 0.95);
            border: 2px solid var(--neon-blue);
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.5);
            border-radius: 14px;
            width: 100%;
            max-width: 450px;
            padding: 30px;
        }
        .form-control-custom {
            background-color: #0d0d1a;
            color: #ffffff;
            border: 1px solid var(--neon-blue);
        }
        .form-control-custom:focus {
            background-color: #14142b;
            color: #ffffff;
            border-color: var(--neon-pink);
            box-shadow: 0 0 15px var(--neon-pink);
        }
        .btn-submit {
            background-color: var(--neon-blue);
            color: #050510;
            font-weight: bold;
            border: none;
            transition: all 0.3s ease;
        }
        .btn-submit:hover {
            background-color: var(--neon-pink);
            color: #ffffff;
            box-shadow: 0 0 15px var(--neon-pink);
        }
        .back-link {
            color: #a0a0c0;
            text-decoration: none;
        }
        .back-link:hover {
            color: var(--neon-blue);
            text-shadow: 0 0 5px var(--neon-blue);
        }
    </style>
</head>
<body>

    <div class="change-card">
        <h3 class="text-center mb-4 text-uppercase fw-bold" style="color: var(--neon-blue); text-shadow: 0 0 10px var(--neon-blue);">
            <i class="fa-solid fa-key"></i> Đổi mật khẩu
        </h3>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger bg-danger text-white border-0 py-2 small text-center">${error}</div>
        </c:if>
        <c:if test="${not empty message}">
            <div class="alert alert-success bg-success text-white border-0 py-2 small text-center">${message}</div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/change-password" method="POST">
            
            <div class="mb-3">
                <label class="form-label small fw-bold" style="color: var(--neon-blue);">MẬT KHẨU HIỆN TẠI:</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary"><i class="fa-solid fa-lock"></i></span>
                    <input type="password" name="currentPassword" class="form-control form-control-custom" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label small fw-bold" style="color: var(--neon-pink);">MẬT KHẨU MỚI:</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary"><i class="fa-solid fa-key"></i></span>
                    <input type="password" name="newPassword" class="form-control form-control-custom" required>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label small fw-bold" style="color: var(--neon-green);">XÁC NHẬN MẬT KHẨU MỚI:</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary"><i class="fa-solid fa-check-double"></i></span>
                    <input type="password" name="confirmPassword" class="form-control form-control-custom" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-submit w-100 py-2 text-uppercase mb-3">
                <i class="fa-solid fa-floppy-disk"></i> Cập nhật mật khẩu
            </button>
            
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/HomeServlet" class="back-link small">
                    <i class="fa-solid fa-arrow-left"></i> Trở về trạm không gian (Trang chủ)
                </a>
            </div>
        </form>
    </div>

</body>
</html>