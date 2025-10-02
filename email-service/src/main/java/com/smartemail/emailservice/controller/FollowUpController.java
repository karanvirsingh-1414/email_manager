package com.smartemail.emailservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/followups")
public class FollowUpController {

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> getUserFollowUps(@PathVariable int userId) {
        // Sample follow-up data for testing
        return List.of(
            Map.of("id", 1, "emailId", 1, "dueDate", "2025-10-05", "note", "Follow up on project status", "userId", userId),
            Map.of("id", 2, "emailId", 2, "dueDate", "2025-10-07", "note", "Check client feedback", "userId", userId)
        );
    }
}