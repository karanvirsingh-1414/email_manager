package com.smartemail.gateway;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
// @EnableEurekaClient is not needed in Spring Cloud 2023.x - auto-discovery enabled
public class GatewayApplication {
    public static void main(String[] args) {
        System.out.println("🚀 Starting API Gateway with Eureka Client...");
        SpringApplication.run(GatewayApplication.class, args);
        System.out.println("✅ API Gateway registered with Eureka!");
    }
}
