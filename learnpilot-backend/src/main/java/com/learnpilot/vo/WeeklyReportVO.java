package com.learnpilot.vo;

import lombok.Data;

import java.util.List;

@Data
public class WeeklyReportVO {
    private  Integer taskCompletedCount;
    private Integer problemCount;
    private Integer reviewCount;
    private List<TagStatVO> topTags;
    private List<WeakProblemVO> weakProblems;
    private String suggestion;
    private List<ErrorTypeStatVO> topErrorTypes;
}
