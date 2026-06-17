package com.learnpilot.service.impl;
import com.learnpilot.common.UserContext;
import com.learnpilot.dto.UserAiConfigDTO;
import com.learnpilot.entity.UserAiConfig;
import com.learnpilot.mapper.UserAiConfigMapper;
import com.learnpilot.service.UserAiConfigService;
import com.learnpilot.vo.UserAiConfigVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
@Service
@RequiredArgsConstructor
public class UserAiConfigServiceImpl implements UserAiConfigService {
    private final UserAiConfigMapper userAiConfigMapper;
    @Override
    public List<UserAiConfigVO> listConfigs() {
        Long userId = UserContext.getUserId();
        return userAiConfigMapper.selectListByUserId(userId)
                .stream().map(this::toVO).toList();
    }
    @Override
    @Transactional
    public void saveConfig(UserAiConfigDTO dto) {
        Long userId = UserContext.getUserId();
        validateProvider(dto.getProvider());
        UserAiConfig config = new UserAiConfig();
        config.setUserId(userId);
        config.setProvider(dto.getProvider());
        config.setBaseUrl(dto.getBaseUrl());
        config.setModel(dto.getModel());
        config.setApiKey(dto.getApiKey());
        config.setEnabled(dto.getEnabled() == null ? 1 : dto.getEnabled());
        config.setIsDefault(dto.getIsDefault() == null ? 0 : dto.getIsDefault());
        if (config.getIsDefault() == 1) {
            userAiConfigMapper.clearDefault(userId);
        }
        UserAiConfig old = userAiConfigMapper.selectByUserIdAndProvider(userId, dto.getProvider());
        if (old == null) {
            userAiConfigMapper.insert(config);
        } else {
            userAiConfigMapper.updateByUserIdAndProvider(config);
        }
    }
    @Override
    public void deleteConfig(String provider) {
        Long userId = UserContext.getUserId();
        userAiConfigMapper.deleteByUserIdAndProvider(userId, provider);
    }
    @Override
    @Transactional
    public void setDefault(String provider) {
        Long userId = UserContext.getUserId();
        UserAiConfig config = userAiConfigMapper.selectByUserIdAndProvider(userId, provider);
        if (config == null) throw new RuntimeException("AI 配置不存在");
        userAiConfigMapper.clearDefault(userId);
        userAiConfigMapper.setDefault(userId, provider);
    }
    private UserAiConfigVO toVO(UserAiConfig config) {
        UserAiConfigVO vo = new UserAiConfigVO();
        vo.setProvider(config.getProvider());
        vo.setProviderName(getProviderName(config.getProvider()));
        vo.setBaseUrl(config.getBaseUrl());
        vo.setModel(config.getModel());
        vo.setEnabled(config.getEnabled());
        vo.setIsDefault(config.getIsDefault());
        vo.setApiKeyMask(maskKey(config.getApiKey()));
        return vo;
    }
    private String maskKey(String key) {
        if (key == null || key.length() < 8) return "****";
        return key.substring(0, 3) + "****" + key.substring(key.length() - 4);
    }
    private String getProviderName(String provider) {
        return switch (provider) {
            case "deepseek" -> "DeepSeek";
            case "openai" -> "OpenAI";
            case "kimi" -> "Kimi / Moonshot";
            case "qwen" -> "通义千问";
            case "custom" -> "自定义";
            default -> provider;
        };
    }
    private void validateProvider(String provider) {
        if (!List.of("deepseek", "openai", "kimi", "qwen", "custom").contains(provider)) {
            throw new RuntimeException("不支持的 AI Provider");
        }
    }
}