package com.learnpilot.entity;

import lombok.Data;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
public class Task {
    private Long id;
    private Long userId;
    private Long planId;
    private String title;
    private String description;
    private String taskType;
    private LocalDate taskDate;
    private LocalDateTime deadline;
    private Integer status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
