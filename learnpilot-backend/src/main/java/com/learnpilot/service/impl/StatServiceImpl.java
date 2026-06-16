package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.mapper.ProblemMapper;
import com.learnpilot.mapper.ReviewMapper;
import com.learnpilot.mapper.TaskMapper;
import com.learnpilot.service.StatService;
import com.learnpilot.vo.DifficultyStatVO;
import com.learnpilot.vo.StatOverviewVO;
import com.learnpilot.vo.StatusStatVO;
import com.learnpilot.vo.TagStatVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class StatServiceImpl implements StatService {

    private final TaskMapper taskMapper;
    private final ProblemMapper problemMapper;
    private final ReviewMapper reviewMapper;

    @Override
    public StatOverviewVO overview() {
        Long userId= UserContext.getUserId();
        LocalDate today=LocalDate.now();
        Integer todayTaskTotal=taskMapper.countByDate(userId,today);
        Integer todayTaskDone=taskMapper.countDoneByDate(userId,today);
        Double todayTaskDoneRate=calculateRate(todayTaskDone,todayTaskTotal);
        LocalDate weekStartDate=today.with(DayOfWeek.MONDAY);
        LocalDate weekEndDate=today.with(DayOfWeek.SATURDAY);
        LocalDateTime weekStartTime=weekStartDate.atStartOfDay();
        LocalDateTime weekEndTime=weekEndDate.atStartOfDay();

        Integer weekProblemCount=problemMapper.countByCreatedTimeRange(userId,weekStartTime,weekEndTime);
        Integer pendingReviewCount=reviewMapper.countPendingReviews(userId,LocalDate.now());

        Integer needReviewProblemCount=problemMapper.countNeedReview(userId);

        StatOverviewVO vo=new StatOverviewVO();
        vo.setTodayTaskTotal(todayTaskTotal);
        vo.setTodayTaskDone(todayTaskDone);
        vo.setTodayTaskDoneRate(todayTaskDoneRate);
        vo.setWeekProblemCount(weekProblemCount);
        vo.setPendingReviewCount(pendingReviewCount);
        vo.setNeedReviewProblemCount(needReviewProblemCount);
        return vo;
    }

    @Override
    public List<TagStatVO> tagStats() {
        Long userId= UserContext.getUserId();
        return problemMapper.countByAlgorithmTag(userId);

    }

    @Override
    public List<StatusStatVO> taskStatusStats() {
        Long userId= UserContext.getUserId();
        return taskMapper.countByStatus(userId);
    }

    @Override
    public List<StatusStatVO> problemStatusStats() {
        Long userId= UserContext.getUserId();
        return problemMapper.countByStatus(userId);
    }

    @Override
    public List<DifficultyStatVO> problemDifficultyStats() {
        Long userId= UserContext.getUserId();
        return problemMapper.countByDifficulty(userId);
    }

    private Double calculateRate(Integer done, Integer total) {
        if(total==null||total==0){
            return 0.0;
        }
        return done / (double)total;
    }
}
