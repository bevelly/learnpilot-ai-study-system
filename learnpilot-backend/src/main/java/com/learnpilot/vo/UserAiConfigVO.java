package com.learnpilot.vo;
import lombok.Data;
@Data
public class UserAiConfigVO {
    private String provider;
    private String providerName;
    private String baseUrl;
    private String model;
    private String apiKeyMask;
    private Integer enabled;
    private Integer isDefault;
}