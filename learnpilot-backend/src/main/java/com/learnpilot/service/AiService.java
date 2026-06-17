package com.learnpilot.service;

import com.learnpilot.vo.AiSummaryVO;

public interface AiService {
    AiSummaryVO summarizeProblem(Long problemId);
    AiSummaryVO summarizeProblem(Long problemId, boolean basicOnly);
}
