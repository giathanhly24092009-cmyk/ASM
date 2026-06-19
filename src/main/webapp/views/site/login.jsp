<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập hệ thống - Cosmic Portal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* Bảng màu Neon Cosmic giống trang danh sách video */
        :root {
            --neon-pink: #ff007f;
            --neon-blue: #00f0ff;
            --neon-green: #39ff14;
            --neon-yellow: #ffb703;
            --space-dark: rgba(10, 10, 25, 0.82);
        }

        body {
            /* Đồng bộ ảnh nền vũ trụ deep space */
            background: linear-gradient(var(--space-dark), var(--space-dark)), 
                        url('https://images.unsplash.com/photo-1506318137071-a8e063b4bec0?q=80&w=1920') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            height: 100vh;
        }

        /* KHUNG ĐĂNG NHẬP PHONG CÁCH NEON GLASSMORPHISM */
        .login-card {
            background: rgba(15, 15, 30, 0.75);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: 16px;
            width: 100%;
            max-width: 420px;
            overflow: hidden;
            /* Viền phát sáng xanh neon huyền bí */
            border: 2px solid var(--neon-blue);
            box-shadow: 0 0 20px rgba(0, 240, 255, 0.4), inset 0 0 10px rgba(0, 240, 255, 0.1);
            transition: box-shadow 0.3s ease;
        }
        .login-card:hover {
            box-shadow: 0 0 30px var(--neon-blue), inset 0 0 15px rgba(0, 240, 255, 0.2);
        }

        /* Header của Card phát sáng hồng */
        .login-header {
            background: rgba(20, 20, 40, 0.8);
            border-bottom: 2px solid var(--neon-pink);
            color: #ffffff;
            text-shadow: 0 0 10px var(--neon-pink), 0 0 20px var(--neon-pink);
            font-weight: 800;
            letter-spacing: 1.5px;
        }

        /* Tinh chỉnh các ô Input nhận dữ liệu */
        .form-label-custom {
            color: var(--neon-green);
            text-shadow: 0 0 4px rgba(57, 255, 20, 0.4);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .input-group-text-custom {
            background-color: #0d0d1a !important;
            border: 1px solid rgba(255, 255, 255, 0.15) !important;
            color: var(--neon-blue) !important;
        }

        .form-control-custom {
            background-color: rgba(5, 5, 15, 0.8) !important;
            border: 1px solid rgba(255, 255, 255, 0.15) !important;
            color: #ffffff !important;
            font-size: 14px;
        }
        .form-control-custom::placeholder {
            color: rgba(255, 255, 255, 0.4);
        }
        /* Hiệu ứng khi nhấn vào ô nhập liệu sẽ phát sáng */
        .form-control-custom:focus {
            border-color: var(--neon-blue) !important;
            box-shadow: 0 0 12px var(--neon-blue) !important;
            outline: none;
        }

        /* Checkbox và Link phụ */
        .form-check-input {
            background-color: #0d0d1a;
            border-color: rgba(255,255,255,0.3);
        }
        .form-check-input:checked {
            background-color: var(--neon-pink);
            border-color: var(--neon-pink);
            box-shadow: 0 0 8px var(--neon-pink);
        }
        
        .link-secondary-custom {
            color: rgba(255, 255, 255, 0.6) !important;
            transition: color 0.2s;
        }
        .link-secondary-custom:hover {
            color: var(--neon-blue) !important;
            text-shadow: 0 0 5px var(--neon-blue);
        }

        .link-primary-custom {
            color: var(--neon-pink) !important;
            text-shadow: 0 0 2px rgba(255, 0, 127, 0.3);
            text-decoration: none;
            transition: all 0.2s;
        }
        .link-primary-custom:hover {
            text-shadow: 0 0 8px var(--neon-pink);
            color: #ffffff !important;
        }

        /* NÚT VÀO HỆ THỐNG - NEON YELLOW */
        .btn-neon-submit {
            background-color: transparent !important;
            border: 2px solid var(--neon-yellow) !important;
            color: var(--neon-yellow) !important;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
            box-shadow: 0 0 8px rgba(255, 183, 3, 0.2);
            transition: all 0.25s ease;
        }
        .btn-neon-submit:hover {
            background-color: var(--neon-yellow) !important;
            color: #050510 !important;
            box-shadow: 0 0 22px var(--neon-yellow);
            transform: scale(1.02);
        }

        /* Alert báo lỗi màu Neon hồng */
        .alert-neon-danger {
            background-color: rgba(255, 0, 127, 0.15);
            border: 1px solid var(--neon-pink);
            color: #ffffff;
            text-shadow: 0 0 5px var(--neon-pink);
            box-shadow: 0 0 10px rgba(255, 0, 127, 0.2);
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center">

    <div class="login-card">
        <!-- Header phát sáng hồng -->
        <div class="card-header login-header text-center py-3 text-uppercase">
            <i class="fa-solid fa-satellite-dish me-2"></i> Đăng nhập hệ thống
        </div>
        
        <div class="card-body p-4">
            <!-- Thông báo lỗi (nếu có) -->
            <c:if test="${not empty message}">
                <div class="alert alert-neon-danger p-2 small text-center mb-4">
                    <i class="fa-solid fa-triangle-exclamation me-1"></i> ${message}
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/AuthServlet" method="POST">
                <!-- Username -->
                <div class="mb-3">
                    <label class="form-label form-label-custom">TÊN ĐĂNG NHẬP (USERNAME)</label>
                    <div class="input-group">
                        <span class="input-group-text input-group-text-custom"><i class="fa-solid fa-user"></i></span>
                        <input type="text" class="form-control form-control-custom" name="username" required placeholder="Nhập username...">
                    </div>
                </div>
                
                <!-- Password -->
                <div class="mb-4">
                    <label class="form-label form-label-custom">MẬT KHẨU (PASSWORD)</label>
                    <div class="input-group">
                        <span class="input-group-text input-group-text-custom"><i class="fa-solid fa-lock"></i></span>
                        <input type="password" class="form-control form-control-custom" name="password" required placeholder="••••••••">
                    </div>
                </div>
                
                <!-- Ghi nhớ & Quên mật khẩu -->
                <div class="d-flex justify-content-between mb-4 small">
                    <div class="form-check">
                        <input type="checkbox" class="form-check-input" id="rem">
                        <label class="form-check-label text-light opacity-75" for="rem">Ghi nhớ tài khoản?</label>
                    </div>
                    <a href="#" class="text-decoration-none link-secondary-custom">Quên mật khẩu?</a>
                </div>
                
                <!-- Nút Submit -->
                <button type="submit" class="btn btn-neon-submit w-100 py-2.5 mb-3">
                    <i class="fa-solid fa-shuttle-space me-1"></i> Vào hệ thống
                </button>
                
                <!-- Đăng ký -->
                <div class="text-center small text-light opacity-75 mt-4">
                    Bạn chưa có tài khoản? 
                    <a href="#" class="link-primary-custom fw-bold ms-1">Đăng ký thành viên ngay</a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>