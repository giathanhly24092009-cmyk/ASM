<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quên Mật Khẩu - Cosmic Galaxy</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --neon-blue: #00f0ff;
            --neon-pink: #ff007f;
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
        .forgot-card {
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

    <div class="forgot-card text-center">
        <h3 class="mb-4 text-uppercase fw-bold" style="color: var(--neon-blue); text-shadow: 0 0 10px var(--neon-blue);">
            <i class="fa-solid fa-user-astronaut"></i> Khôi phục mật khẩu
        </h3>
        <p class="text-muted small mb-4">Vui lòng nhập Email tài khoản của bạn để nhận lại mật khẩu hệ thống.</p>
        
        <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
            <div class="mb-4 text-start">
                <label class="form-label small fw-bold" style="color: var(--neon-blue);">EMAIL TỌA ĐỘ:</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary"><i class="fa-solid fa-envelope"></i></span>
                    <input type="email" name="email" class="form-control form-control-custom" placeholder="name@example.com" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-submit w-100 py-2 text-uppercase mb-3">
                <i class="fa-solid fa-paper-plane"></i> Gửi yêu cầu
            </button>
            
            <div class="mt-3">
                <a href="${pageContext.request.contextPath}/HomeServlet" class="back-link small">
                    <i class="fa-solid fa-arrow-left"></i> Quay lại trang chủ
                </a>
            </div>
        </form>
    </div>

</body>
</html>