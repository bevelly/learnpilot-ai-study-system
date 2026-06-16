package com.learnpilot.vo;

import lombok.Data;

@Data
public class StatOverviewVO {
    private  Integer todayTaskTotal;
    private Integer todayTaskDone;
    private Double todayTaskDoneRate;
    private Integer weekProblemCount;
    private Integer pendingReviewCount;
    private Integer favoriteProblemCount;
    private Integer needReviewProblemCount;
}
