package com.learnpilot.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class AiSummaryVO {
    private String summary;
    private String mode;
}