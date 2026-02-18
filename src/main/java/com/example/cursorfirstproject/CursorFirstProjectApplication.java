package com.example.cursorfirstproject;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
public class CursorFirstProjectApplication {

    public static void main(String[] args) {
        SpringApplication.run(CursorFirstProjectApplication.class, args);
    }

    @RestController
    static class HelloController {

        @GetMapping("/")
        public String hello() {
            return "Hello from Cursor Spring Boot app!";
        }
    }
}

