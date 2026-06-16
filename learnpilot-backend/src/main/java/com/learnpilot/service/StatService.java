package com.learnpilot.service;

import com.learnpilot.vo.DifficultyStatVO;
import com.learnpilot.vo.StatOverviewVO;
import com.learnpilot.vo.StatusStatVO;
import com.learnpilot.vo.TagStatVO;

import java.util.List;

public interface StatService {
    StatOverviewVO overview();
    List<TagStatVO> tagStats();
    List<StatusStatVO> taskStatusStats();
    List<StatusStatVO> problemStatusStats();
    List<DifficultyStatVO> problemDifficultyStats();
}
