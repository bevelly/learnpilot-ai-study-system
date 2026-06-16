package com.learnpilot.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ProblemRecord {

    private Long id;

    private Long userId;

    private String title;

    private String platform;

    private String problemUrl;

    private String difficulty;

    private String algorithmTag;

    /**
     * 0：未通过
     * 1：已通过
     * 2：需要复盘
     */
    private Integer status;

    private String errorReason;

    private String errorType;

    private String solutionNote;

    /**
     * 0：未收藏
     * 1：已收藏
     */
    private Integer isFavorite;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}