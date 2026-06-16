package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.service.StatService;
import com.learnpilot.vo.DifficultyStatVO;
import com.learnpilot.vo.StatOverviewVO;
import com.learnpilot.vo.StatusStatVO;
import com.learnpilot.vo.TagStatVO;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/stat")
@RequiredArgsConstructor
public class StatController {

    private final StatService statService;

    @GetMapping("/overview")
    public Result<StatOverviewVO> overview() {
        return Result.success(statService.overview());
    }

    @GetMapping("/tags")
    public Result<List<TagStatVO>> tagStats() {
        return Result.success(statService.tagStats());
    }

    @GetMapping("/tasks/status")
    public Result<List<StatusStatVO>> taskStatusStats() {
        return Result.success(statService.taskStatusStats());
    }

    @GetMapping("/problems/status")
    public Result<List<StatusStatVO>> problemStatusStats() {
        return Result.success(statService.problemStatusStats());
    }

    @GetMapping("/problems/difficulty")
    public Result<List<DifficultyStatVO>> problemDifficultyStats() {
        return Result.success(statService.problemDifficultyStats());
    }
}