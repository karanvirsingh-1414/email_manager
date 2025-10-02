package com.smartemail.emailservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/emails")
public class EmailController {

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> getUserEmails(@PathVariable int userId) {
        // Sample email data for testing
        return List.of(
            Map.of("id", 1, "subject", "Test Email 1", "sender", "test@example.com", "received", "2025-10-01", "userId", userId),
            Map.of("id", 2, "subject", "Test Email 2", "sender", "demo@example.com", "received", "2025-10-02", "userId", userId)
        );
    }
}