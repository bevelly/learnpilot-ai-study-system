package com.learnpilot.dto;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;
@Data
public class UserAiConfigDTO {
    @NotBlank(message = "Provider 不能为空")
    private String provider;
    @NotBlank(message = "Base URL 不能为空")
    private String baseUrl;
    @NotBlank(message = "模型不能为空")
    private String model;
    @NotBlank(message = "API Key 不能为空")
    private String apiKey;
    private Integer enabled;
    private Integer isDefault;
}