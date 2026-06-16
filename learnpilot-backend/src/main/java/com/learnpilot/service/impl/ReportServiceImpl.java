package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.mapper.ReportMapper;
import com.learnpilot.service.ReportService;
import com.learnpilot.vo.ErrorTypeStatVO;
import com.learnpilot.vo.TagStatVO;
import com.learnpilot.vo.WeakProblemVO;
import com.learnpilot.vo.WeeklyReportVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ReportServiceImpl implements ReportService {

    private final ReportMapper reportMapper;

    @Override
    public WeeklyReportVO weeklyReport() {
        Long userId = UserContext.getUserId();

        LocalDate today = LocalDate.now();

        LocalDate monday = today.with(DayOfWeek.MONDAY);
        LocalDate sunday = today.with(DayOfWeek.SUNDAY);

        LocalDateTime startTime = monday.atStartOfDay();
        LocalDateTime endTime = sunday.atTime(23, 59, 59);

        Integer taskCompletedCount = reportMapper.countCompletedTasks(userId, startTime, endTime);
        Integer problemCount = reportMapper.countProblems(userId, startTime, endTime);
        Integer reviewCount = reportMapper.countReviews(userId, startTime, endTime);

        List<TagStatVO> topTags = reportMapper.selectTopTags(userId, startTime, endTime);
        List<WeakProblemVO> weakProblems = reportMapper.selectWeakProblems(userId, startTime, endTime);

        List<ErrorTypeStatVO> topErrorTypes = reportMapper.selectTopErrorTypes(userId, startTime, endTime);

        WeeklyReportVO report = new WeeklyReportVO();
        report.setTopErrorTypes(topErrorTypes);
        report.setTaskCompletedCount(taskCompletedCount);
        report.setProblemCount(problemCount);
        report.setReviewCount(reviewCount);
        report.setTopTags(topTags);
        report.setWeakProblems(weakProblems);
        report.setSuggestion(buildSuggestion(topTags,topErrorTypes, weakProblems, taskCompletedCount, problemCount, reviewCount));

        return report;
    }

    private String buildSuggestion(
            List<TagStatVO> topTags,
            List<ErrorTypeStatVO> topErrorTypes,
            List<WeakProblemVO> weakProblems,
            Integer taskCompletedCount,
            Integer problemCount,
            Integer reviewCount
    ) {
        if (problemCount == null || problemCount == 0) {
            return "本周刷题数据较少，建议下周先保证稳定输入，每天至少记录 1 道题。";
        }
        if (topErrorTypes != null && !topErrorTypes.isEmpty()) {
            String errorType = topErrorTypes.get(0).getErrorType();
            if ("状态定义错误".equals(errorType)) {
                return "本周主要错因集中在「状态定义错误」。下周建议做题前先写清楚 dp 数组含义、状态来源和转移方向，再开始写代码。";
            }
            if ("边界条件错误".equals(errorType)) {
                return "本周主要错因集中在「边界条件错误」。下周建议每道题单独检查初始化、数组越界、空输入和极端样例。";
            }
            if ("代码实现错误".equals(errorType)) {
                return "本周主要错因集中在「代码实现错误」。下周建议减少盲写，先写伪代码，再逐步翻译成 Java 实现。";
            }
            if ("审题错误".equals(errorType)) {
                return "本周主要错因集中在「审题错误」。下周建议先标出输入范围、输出要求和隐藏条件，再决定算法。";
            }
            if ("时间复杂度错误".equals(errorType)) {
                return "本周主要错因集中在「时间复杂度错误」。下周建议在写代码前先估算复杂度，避免写出过不了数据范围的解法。";
            }
            return "本周主要错因集中在「" + errorType + "」。下周建议围绕这个错因做专项复盘，而不是继续分散刷题。";
        }
        if (weakProblems != null && !weakProblems.isEmpty()) {
            WeakProblemVO first = weakProblems.get(0);
            if (first.getAlgorithmTag() != null && !first.getAlgorithmTag().isBlank()) {
                return "本周在「" + first.getAlgorithmTag()  + "」相关题目上仍有薄弱点，下周建议优先复盘这些题目。";
            }
            return "本周仍有需要复盘的题目，下周建议优先处理未掌握题目，而不是继续盲目刷新题。";
        }
        if (reviewCount == null || reviewCount == 0) {
            return "本周有刷题记录，但复盘次数较少。下周建议固定安排复盘时间，避免只刷不沉淀。";
        }
        if (topTags != null && !topTags.isEmpty()) {
            return "本周主要练习方向是「" + topTags.get(0).getAlgorithmTag() + "」，下周可以继续围绕该标签做专项巩固。";
        }
        return "本周学习节奏较稳定，下周建议继续保持任务执行，并增加错题复盘质量。";
    }
}