package com.oe.utils;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailUtils {
    // Thay bằng thông tin thực tế của bạn
    private static final String FROM_EMAIL = "polyentertainment.oe@gmail.com"; 
    private static final String APP_PASSWORD = "abcd efgh ijkl mnop"; // Mật khẩu ứng dụng 16 ký tự của Gmail

    public static void sendEmail(String toEmail, String subject, String body) throws Exception {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(FROM_EMAIL, "Online Entertainment"));
        msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail, false));
        msg.setSubject(subject);
        msg.setContent(body, "text/html; charset=UTF-8");

        Transport.send(msg);
    }
}