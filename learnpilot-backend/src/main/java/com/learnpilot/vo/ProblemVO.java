package com.learnpilot.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ProblemVO {

    private Long id;

    private String title;

    private String platform;

    private String problemUrl;

    private String difficulty;

    private String algorithmTag;

    private Integer status;

    private String errorReason;

    private String errorType;

    private String solutionNote;

    private Integer isFavorite;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}