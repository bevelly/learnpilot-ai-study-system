package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.service.ReportService;
import com.learnpilot.vo.WeeklyReportVO;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("api/report")
@RequiredArgsConstructor
public class ReportController {
    private final ReportService reportService;
    @GetMapping("/weekly")
    public Result<WeeklyReportVO> weeklyReport(){
        return Result.success(reportService.weeklyReport());
    }
}
