package com.smartemail.emailservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/categories")
public class CategoryController {

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> getUserCategories(@PathVariable int userId) {
        // Sample category data for testing
        return List.of(
            Map.of("id", 1, "name", "Work", "color", "#ff5722", "userId", userId),
            Map.of("id", 2, "name", "Personal", "color", "#2196f3", "userId", userId)
        );
    }
}