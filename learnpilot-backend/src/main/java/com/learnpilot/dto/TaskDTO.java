package com.learnpilot.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
public class TaskDTO {
    private Long planId;
    @NotBlank(message = "任务标题不能为空")
    private String title;

    private String description;

    private String taskType;

    @NotNull(message = "任务日期不能为空")
    private LocalDate taskDate;

    private LocalDateTime deadline;

    @NotNull(message = "任务状态不能为空")
    private Integer status;

}
