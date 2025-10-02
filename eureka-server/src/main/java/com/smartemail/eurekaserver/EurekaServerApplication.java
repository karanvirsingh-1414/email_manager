package com.smartemail.eurekaserver;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.netflix.eureka.server.EnableEurekaServer;

/**
 * Eureka Service Discovery Server
 * This server helps other microservices to discover and communicate with each other
 */
@SpringBootApplication
@EnableEurekaServer  // This annotation makes this application a Eureka Server
public class EurekaServerApplication {

    public static void main(String[] args) {
        System.out.println("🚀 Starting Eureka Service Discovery Server...");
        SpringApplication.run(EurekaServerApplication.class, args);
        System.out.println("✅ Eureka Server is running!");
        System.out.println("🌐 Access Eureka Dashboard at: http://localhost:8761");
    }
}