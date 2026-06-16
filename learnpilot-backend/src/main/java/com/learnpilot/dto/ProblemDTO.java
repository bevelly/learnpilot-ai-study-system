package com.learnpilot.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class ProblemDTO {

    @NotBlank(message = "题目名称不能为空")
    @Size(max = 150, message = "题目名称不能超过150个字符")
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
}