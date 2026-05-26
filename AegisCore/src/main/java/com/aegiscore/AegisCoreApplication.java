package com.aegiscore;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * AegisCore - Enterprise Employee Management System
 * Main application entry point.
 */
@SpringBootApplication
public class AegisCoreApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(AegisCoreApplication.class, args);
    }

    @org.springframework.context.event.EventListener({org.springframework.boot.context.event.ApplicationReadyEvent.class})
    public void applicationReadyEvent() {
        System.out.println("=================================================");
        System.out.println("  Application Started! Launching browser now...");
        System.out.println("=================================================");
        launchBrowser("http://localhost:9090");
    }

    public static void launchBrowser(String url) {
        try {
            String os = System.getProperty("os.name").toLowerCase();
            if (os.contains("win")) {
                Runtime.getRuntime().exec(new String[]{"rundll32", "url.dll,FileProtocolHandler", url});
            } else if (os.contains("mac")) {
                Runtime.getRuntime().exec(new String[]{"open", url});
            } else if (os.contains("nix") || os.contains("nux")) {
                Runtime.getRuntime().exec(new String[]{"xdg-open", url});
            }
        } catch (Exception e) {
            System.err.println("Could not open browser automatically: " + e.getMessage());
        }
    }
}
