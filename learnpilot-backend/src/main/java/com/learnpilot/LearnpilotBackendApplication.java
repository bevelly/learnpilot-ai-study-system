package com.learnpilot;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication(scanBasePackages = "com.learnpilot")
public class LearnpilotBackendApplication {
	public static void main(String[] args) {
		SpringApplication.run(LearnpilotBackendApplication.class, args);
	}
}