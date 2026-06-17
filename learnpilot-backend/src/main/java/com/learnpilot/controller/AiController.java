package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.service.AiService;
import com.learnpilot.vo.AiSummaryVO;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/ai")
public class AiController {
    private  final AiService aiService;
    public  AiController(AiService aiService) {
        this.aiService = aiService;
    }
    @PostMapping("/problem-summary/{problemId}")
    public Result<AiSummaryVO> summarizeProblem(
            @PathVariable Long problemId,
            @RequestParam(defaultValue = "false") boolean basicOnly
    ) {
        return Result.success(aiService.summarizeProblem(problemId, basicOnly));
    }
}
