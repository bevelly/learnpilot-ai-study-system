package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.dto.PlanDTO;
import com.learnpilot.entity.StudyPlan;
import com.learnpilot.mapper.PlanMapper;
import com.learnpilot.service.PlanService;
import com.learnpilot.vo.PlanVO;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class PlanServiceImpl implements PlanService {

    private final PlanMapper planMapper;

    public PlanServiceImpl(PlanMapper planMapper) {
        this.planMapper = planMapper;
    }

    @Override
    public void createPlan(PlanDTO planDTO) {
        Long userId = getCurrentUserId();

        validateDate(planDTO);

        StudyPlan studyPlan = new StudyPlan();
        studyPlan.setUserId(userId);
        studyPlan.setTitle(planDTO.getTitle());
        studyPlan.setDescription(planDTO.getDescription());
        studyPlan.setStartDate(planDTO.getStartDate());
        studyPlan.setEndDate(planDTO.getEndDate());
        studyPlan.setPriority(defaultPriority(planDTO.getPriority()));
        studyPlan.setStatus(planDTO.getStatus());

        planMapper.insert(studyPlan);
    }



    @Override
    public PlanVO getPlanById(Long id) {
        Long userId = getCurrentUserId();

        StudyPlan studyPlan = planMapper.selectByIdAndUserId(id, userId);

        if (studyPlan == null) {
            throw new RuntimeException("学习计划不存在");
        }

        return toVO(studyPlan);
    }

    @Override
    public void updatePlan(Long id, PlanDTO planDTO) {
        Long userId = getCurrentUserId();

        validateDate(planDTO);

        StudyPlan oldPlan = planMapper.selectByIdAndUserId(id, userId);

        if (oldPlan == null) {
            throw new RuntimeException("学习计划不存在");
        }

        StudyPlan studyPlan = new StudyPlan();
        studyPlan.setId(id);
        studyPlan.setUserId(userId);
        studyPlan.setTitle(planDTO.getTitle());
        studyPlan.setDescription(planDTO.getDescription());
        studyPlan.setStartDate(planDTO.getStartDate());
        studyPlan.setEndDate(planDTO.getEndDate());
        studyPlan.setPriority(defaultPriority(planDTO.getPriority()));
        studyPlan.setStatus(planDTO.getStatus());

        planMapper.update(studyPlan);
    }

    @Override
    public void deletePlan(Long id) {
        Long userId = getCurrentUserId();

        StudyPlan oldPlan = planMapper.selectByIdAndUserId(id, userId);

        if (oldPlan == null) {
            throw new RuntimeException("学习计划不存在");
        }

        planMapper.deleteByIdAndUserId(id, userId);
    }

    @Override
    public Map<String, Object> list(Integer page, Integer pageSize) {
        Long userId = getCurrentUserId();
        Integer offset = (page - 1) * pageSize;
        List<PlanVO> records=planMapper.selectPage(userId,offset,pageSize);
        Long total=planMapper.count(userId);
        Map<String, Object> map = new HashMap<>();
        map.put("records",records);
        map.put("total",total);


        return map;
    }

    private Long getCurrentUserId() {
        Long userId = UserContext.getUserId();

        if (userId == null) {
            throw new RuntimeException("当前用户未登录");
        }

        return userId;
    }

    private void validateDate(PlanDTO planDTO) {
        if (planDTO.getStartDate() != null
                && planDTO.getEndDate() != null
                && planDTO.getEndDate().isBefore(planDTO.getStartDate())) {
            throw new RuntimeException("结束日期不能早于开始日期");
        }
    }

    private Integer defaultPriority(Integer priority) {
        return priority == null ? 1 : priority;
    }

    private PlanVO toVO(StudyPlan studyPlan) {
        PlanVO planVO = new PlanVO();
        planVO.setId(studyPlan.getId());
        planVO.setTitle(studyPlan.getTitle());
        planVO.setDescription(studyPlan.getDescription());
        planVO.setStartDate(studyPlan.getStartDate());
        planVO.setEndDate(studyPlan.getEndDate());
        planVO.setPriority(studyPlan.getPriority());
        planVO.setStatus(studyPlan.getStatus());
        planVO.setCreatedAt(studyPlan.getCreatedAt());
        planVO.setUpdatedAt(studyPlan.getUpdatedAt());

        return planVO;
    }
}
