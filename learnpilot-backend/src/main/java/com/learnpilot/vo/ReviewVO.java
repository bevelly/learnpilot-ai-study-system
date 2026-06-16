package com.learnpilot.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ReviewVO {

    private Long id;

    private Long problemId;

    private String problemTitle;

    private String reviewContent;

    private Integer masteryLevel;

    private LocalDateTime nextReviewTime;

    private Integer reviewCount;

    private Integer status;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}
