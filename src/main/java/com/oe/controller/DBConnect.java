package com.oe.controller;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {

    // Gom nhóm cấu hình để dễ quản lý
    public static final String HOSTNAME = "localhost";
    public static final String PORT = "1433";
    public static final String DBNAME = "Assignment_JavaWeb"; 
    public static final String USERNAME = "sa";
    public static final String PASSWORD = "123"; 

    public static Connection getConnection() {
        // Sử dụng cấu trúc chuỗi kết nối an toàn cho các bản Driver mới (10.x trở lên)
        // Lưu ý: trustServerCertificate=true cực kỳ quan trọng khi chạy ở localhost
        String connectionURL = String.format(
            "jdbc:sqlserver://%s:%s;databaseName=%s;user=%s;password=%s;encrypt=true;trustServerCertificate=true;",
            HOSTNAME, PORT, DBNAME, USERNAME, PASSWORD
        );

        try {
            // Bước 1: Nạp Driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Bước 2: Thực hiện kết nối
            return DriverManager.getConnection(connectionURL);

        } catch (ClassNotFoundException e) {
            System.err.println("LỖI: Không tìm thấy Driver! Hãy kiểm tra Build Path/Deployment Assembly.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("LỖI: Kết nối thất bại! Hãy kiểm tra:");
            System.err.println("- Database '" + DBNAME + "' đã được tạo chưa?");
            System.err.println("- Tài khoản '" + USERNAME + "' và mật khẩu có đúng không?");
            System.err.println("- SQL Server đã bật TCP/IP và khởi động lại chưa?");
            e.printStackTrace(); 
        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public static void main(String[] args) {
        System.out.println("--- Đang kiểm tra kết nối... ---");
        try (Connection conn = getConnection()) { // Dùng try-with-resources để tự động đóng kết nối khi test xong
            if (conn != null) {
                System.out.println("THÀNH CÔNG: Đã kết nối tới SQL Server!");
            } else {
                System.out.println("THẤT BẠI: Kết nối trả về NULL.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
