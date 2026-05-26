package com.aegiscore.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    private final JavaMailSender emailSender;
    private static final Logger logger = LoggerFactory.getLogger(EmailService.class);

    public EmailService(JavaMailSender emailSender) {
        this.emailSender = emailSender;
    }

    public void sendWelcomeEmail(String to, String name, String password) {
        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom("noreply@aegiscore.com");
            message.setTo(to);
            message.setSubject("Welcome to AegisCore - Your Account Details");
            message.setText("Hello " + name + ",\n\n" +
                    "Welcome to AegisCore HR & Operations Management System.\n" +
                    "Your account has been created successfully.\n\n" +
                    "Login Credentials:\n" +
                    "Email: " + to + "\n" +
                    "Temporary Password: " + password + "\n\n" +
                    "Please login and change your password.\n\n" +
                    "Best Regards,\nAegisCore Admin");
            
            emailSender.send(message);
            logger.info("Welcome email sent to {}", to);
        } catch (Exception e) {
            logger.error("Failed to send welcome email to {}: {}", to, e.getMessage());
        }
    }
}
