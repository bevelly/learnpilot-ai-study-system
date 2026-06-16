package com.learnpilot.entity;

import lombok.Data;

import java.time.LocalDateTime;
@Data
public class User {
    private Long id;
    private String username;
    private String password;
    private String email;
    private String avatar;
    private Integer status;
    private Integer vipStatus;
    private LocalDateTime vipExpireTime;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
