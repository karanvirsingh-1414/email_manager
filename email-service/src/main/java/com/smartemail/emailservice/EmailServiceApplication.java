package com.smartemail.emailservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.openfeign.EnableFeignClients;

@SpringBootApplication
@EnableFeignClients
// @EnableEurekaClient is not needed in Spring Cloud 2023.x - auto-discovery enabled
public class EmailServiceApplication {
    public static void main(String[] args) {
        System.out.println("🚀 Starting Email Service with Eureka Client...");
        SpringApplication.run(EmailServiceApplication.class, args);
        System.out.println("✅ Email Service registered with Eureka!");
    }
}
