package com.learnpilot.controller;


import com.learnpilot.common.Result;
import com.learnpilot.dto.PlanDTO;
import com.learnpilot.service.PlanService;
import com.learnpilot.vo.PlanVO;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/plans")
public class PlanController {

    private final PlanService planService;
    public PlanController(PlanService planService) {
        this.planService = planService;
    }
    @PostMapping
    public Result<Void> createPlan(@Valid @RequestBody PlanDTO planDTO) {
        planService.createPlan(planDTO);
        return Result.success();
    }
    @GetMapping
    public Result<Map<String, Object>> list(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize
    ) {
        return Result.success(planService.list(page, pageSize));
    }
    @GetMapping("/{id}")
    public Result<PlanVO> getPlanById(@PathVariable Long id) {
        return Result.success(planService.getPlanById(id));
    }
    @PutMapping("/{id}")
    public Result<Void> updatePlan(@PathVariable Long id,@Valid @RequestBody PlanDTO planDTO){

        planService.updatePlan(id,planDTO);
        return Result.success();
    }
    @DeleteMapping("/{id}")
    public Result<Void> deletePlan(@PathVariable Long id) {
        planService.deletePlan(id);
        return Result.success();
    }

}
