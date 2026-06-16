package com.learnpilot.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ReviewDTO {

    @NotNull(message = "题目ID不能为空")
    private Long problemId;

    private String reviewContent;

    /**
     * 1：完全不会
     * 2：看懂但不会写
     * 3：能复现
     * 4：能独立写
     * 5：能举一反三
     */
    private Integer masteryLevel;

    private LocalDateTime nextReviewTime;

    /**
     * 0：待复盘
     * 1：已完成
     */
    private Integer status;
}