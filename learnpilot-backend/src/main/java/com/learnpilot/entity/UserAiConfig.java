package com.learnpilot.entity;
import lombok.Data;
import java.time.LocalDateTime;
@Data
public class UserAiConfig {
    private Long id;
    private Long userId;
    private String provider;
    private String baseUrl;
    private String model;
    private String apiKey;
    private Integer enabled;
    private Integer isDefault;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}