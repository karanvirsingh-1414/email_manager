package com.smartemail.configserver;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.config.server.EnableConfigServer;

@SpringBootApplication
@EnableConfigServer
// @EnableEurekaClient is not needed in Spring Cloud 2023.x - auto-discovery enabled
public class ConfigServerApplication {
    public static void main(String[] args) {
        System.out.println("🚀 Starting Config Server with Eureka Client...");
        SpringApplication.run(ConfigServerApplication.class, args);
        System.out.println("✅ Config Server registered with Eureka!");
    }
}
