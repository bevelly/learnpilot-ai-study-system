package com.learnpilot.entity;

import lombok.Data;

import java.time.LocalDateTime;
@Data
public class ReviewRecord {
    private Long id;
    private Long userId;
    private Long problemId;
    private String reviewContent;
    private Integer masteryLevel;
    private LocalDateTime nextReviewTime;
    private Integer reviewCount;
    private Integer status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
