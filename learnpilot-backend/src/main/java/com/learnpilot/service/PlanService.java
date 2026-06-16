package com.learnpilot.service;

import com.learnpilot.dto.PlanDTO;
import com.learnpilot.vo.PlanVO;

import java.util.List;
import java.util.Map;

public interface PlanService {
    void createPlan(PlanDTO planDTO);
    void updatePlan(Long id,PlanDTO planDTO);

    PlanVO getPlanById(Long id);
    void deletePlan(Long id);

    Map<String, Object> list(Integer page, Integer pageSize);
}
