package com.smartemail.emailservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/templates")
public class TemplateController {

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> getUserTemplates(@PathVariable int userId) {
        // Sample template data for testing
        return List.of(
            Map.of("id", 1, "name", "Meeting Request", "subject", "Meeting Request", "content", "Hi, I would like to schedule a meeting...", "userId", userId),
            Map.of("id", 2, "name", "Follow Up", "subject", "Following up", "content", "Just following up on our previous conversation...", "userId", userId)
        );
    }
}