package com.learnpilot.vo;

import lombok.Data;

@Data
public class WeakProblemVO {
    private Long id;
    private  String title;
    private String difficulty;
    private String algorithmTag;
    private String errorReason;
}
