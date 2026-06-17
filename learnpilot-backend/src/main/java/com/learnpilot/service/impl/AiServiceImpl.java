package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.config.AiProperties;
import com.learnpilot.entity.ProblemRecord;
import com.learnpilot.entity.UserAiConfig;
import com.learnpilot.mapper.ProblemMapper;
import com.learnpilot.mapper.UserAiConfigMapper;
import com.learnpilot.mapper.UserMapper;
import com.learnpilot.service.AiService;
import com.learnpilot.vo.AiSummaryVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

import java.time.Duration;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class AiServiceImpl implements AiService {

    private final ProblemMapper problemMapper;
    private final UserMapper userMapper;
    private final UserAiConfigMapper userAiConfigMapper;
    private final AiProperties aiProperties;

    @Override
    public AiSummaryVO summarizeProblem(Long problemId) {
        return summarizeProblem(problemId, false);
    }

    @Override
    public AiSummaryVO summarizeProblem(Long problemId, boolean basicOnly) {
        Long userId = UserContext.getUserId();
        ProblemRecord problem = problemMapper.selectById(problemId, userId);
        if (problem == null) {
            throw new RuntimeException("题目不存在");
        }

        if (basicOnly) {
            return new AiSummaryVO(buildMockSummary(problem), "mock");
        }

        // 1. 优先用户自己的默认模型
        UserAiConfig userConfig = userAiConfigMapper.selectDefaultByUserId(userId);
        if (isUsableConfig(userConfig)) {
            try {
                String summary = callChatCompletion(
                        problem,
                        userConfig.getBaseUrl(),
                        userConfig.getModel(),
                        userConfig.getApiKey()
                );
                return new AiSummaryVO(summary, "user_" + userConfig.getProvider());
            } catch (Exception e) {
                String summary = buildMockSummary(problem);
                return new AiSummaryVO(summary, "fallback");
            }
        }

        // 2. 会员用平台 Key
        boolean vip = isVip(userId);
        if (vip && isPlatformAiReady()) {
            try {
                String summary = callChatCompletion(
                        problem,
                        aiProperties.getBaseUrl(),
                        aiProperties.getModel(),
                        aiProperties.getApiKey()
                );
                return new AiSummaryVO(summary, "platform_deepseek");
            } catch (Exception e) {
                String summary = buildMockSummary(problem);
                return new AiSummaryVO(summary, "fallback");
            }
        }

        // 3. 降级规则版
        String summary = buildMockSummary(problem);
        return new AiSummaryVO(summary, "mock");
    }

    private boolean isVip(Long userId) {
        Integer count = userMapper.countValidVipUser(userId);
        return count != null && count > 0;
    }

    private boolean isUsableConfig(UserAiConfig config) {
        return config != null
                && config.getEnabled() != null
                && config.getEnabled() == 1
                && hasText(config.getBaseUrl())
                && hasText(config.getModel())
                && hasText(config.getApiKey());
    }

    private boolean isPlatformAiReady() {
        return hasText(aiProperties.getBaseUrl())
                && hasText(aiProperties.getModel())
                && hasText(aiProperties.getApiKey());
    }

    private boolean hasText(String value) {
        return value != null && !value.isBlank();
    }

    private String callChatCompletion(ProblemRecord problem, String baseUrl, String model, String apiKey) {
        String prompt = buildPrompt(problem);

        Map<String, Object> requestBody = Map.of(
                "model", model,
                "messages", List.of(
                        Map.of("role", "system", "content", "你是一个算法学习教练，擅长帮助学生分析刷题错因。请用中文输出，结构清晰，直接指出问题，不要说空话。"),
                        Map.of("role", "user", "content", prompt)
                ),
                "temperature", 0.4
        );

        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(Duration.ofSeconds(6));
        requestFactory.setReadTimeout(Duration.ofSeconds(20));

        RestClient client = RestClient.builder()
                .baseUrl(baseUrl)
                .requestFactory(requestFactory)
                .build();

        Map response = client.post()
                .uri("/chat/completions")
                .header("Authorization", "Bearer " + apiKey)
                .header("Content-Type", "application/json")
                .body(requestBody)
                .retrieve()
                .body(Map.class);

        String content = parseContent(response);
        if (!hasText(content)) {
            throw new RuntimeException("AI 返回结果为空");
        }
        return content.trim();
    }

    private String buildPrompt(ProblemRecord problem) {
        return """
                请根据下面这条刷题记录，生成一份错因总结。
                输出格式：
                1. 核心错误
                2. 为什么会错
                3. 下次如何避免
                4. 建议复盘方向
                要求：
                - 不要泛泛而谈
                - 结合错因类型、错因描述和解题笔记
                - 适合软件工程学生理解
                - 字数控制在 300 字以内
                题目名称：%s
                平台：%s
                难度：%s
                标签：%s
                状态：%s
                错因类型：%s
                错因描述：%s
                解题笔记：%s
                """.formatted(
                nullToEmpty(problem.getTitle()),
                nullToEmpty(problem.getPlatform()),
                nullToEmpty(problem.getDifficulty()),
                nullToEmpty(problem.getAlgorithmTag()),
                problem.getStatus(),
                nullToEmpty(problem.getErrorType()),
                nullToEmpty(problem.getErrorReason()),
                nullToEmpty(problem.getSolutionNote())
        );
    }

    private String parseContent(Map response) {
        try {
            List choices = (List) response.get("choices");
            Map firstChoice = (Map) choices.get(0);
            Map message = (Map) firstChoice.get("message");
            return (String) message.get("content");
        } catch (Exception e) {
            throw new RuntimeException("AI 返回结果解析失败");
        }
    }

    private String nullToEmpty(String value) {
        return value == null ? "" : value;
    }

    private String buildMockSummary(ProblemRecord problem) {
        String title = problem.getTitle();
        String tag = problem.getAlgorithmTag();
        String errorType = problem.getErrorType();
        String errorReason = problem.getErrorReason();
        String solutionNote = problem.getSolutionNote();

        StringBuilder sb = new StringBuilder();
        sb.append("题目《").append(title).append("》的主要问题是：");
        if (errorType != null && !errorType.isBlank()) {
            sb.append("你的错因类型集中在「").append(errorType).append("」。");
        } else {
            sb.append("当前还没有明确归类错因类型。");
        }
        sb.append("\n\n");
        if (errorReason != null && !errorReason.isBlank()) {
            sb.append("你记录的错因是：").append(errorReason).append("\n\n");
        }
        if ("状态定义错误".equals(errorType)) {
            sb.append("建议下次遇到类似题目时，先写清楚：\n1. dp 数组的含义\n2. 状态转移\n3. 初始化条件\n");
        } else if ("边界条件错误".equals(errorType)) {
            sb.append("建议重点检查边界：下标、初始化、空输入、特殊样例。");
        } else if ("代码实现错误".equals(errorType)) {
            sb.append("建议先写伪代码再翻译成 Java。");
        } else if ("审题错误".equals(errorType)) {
            sb.append("建议先圈出输入范围、输出要求、隐藏条件。");
        } else if ("时间复杂度错误".equals(errorType)) {
            sb.append("建议写代码前先估算复杂度。");
        } else if ("记忆不熟".equals(errorType)) {
            sb.append("建议优先复盘模板和基础模型。");
        } else {
            sb.append("建议补充错因类型，明确错在哪里、为什么错、下次如何避免。");
        }
        if (tag != null && !tag.isBlank()) {
            sb.append("\n\n这道题的标签是「").append(tag).append("」，可以和同类题目一起做专项复盘。");
        }
        if (solutionNote != null && !solutionNote.isBlank()) {
            sb.append("\n\n你已有的解题笔记是：").append(solutionNote);
        }
        return sb.toString();
    }
}
