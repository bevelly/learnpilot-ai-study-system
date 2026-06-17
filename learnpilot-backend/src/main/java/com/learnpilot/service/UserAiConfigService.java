package com.learnpilot.service;
import com.learnpilot.dto.UserAiConfigDTO;
import com.learnpilot.vo.UserAiConfigVO;
import java.util.List;
public interface UserAiConfigService {
    List<UserAiConfigVO> listConfigs();
    void saveConfig(UserAiConfigDTO dto);
    void deleteConfig(String provider);
    void setDefault(String provider);
}