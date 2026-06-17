package com.learnpilot.controller;
import com.learnpilot.common.Result;
import com.learnpilot.dto.UserAiConfigDTO;
import com.learnpilot.service.UserAiConfigService;
import com.learnpilot.vo.UserAiConfigVO;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController
@RequestMapping("/api/ai/config")
@RequiredArgsConstructor
public class UserAiConfigController {
    private final UserAiConfigService userAiConfigService;
    @GetMapping
    public Result<List<UserAiConfigVO>> listConfigs() {
        return Result.success(userAiConfigService.listConfigs());
    }
    @PostMapping
    public Result<Void> saveConfig(@RequestBody @Valid UserAiConfigDTO dto) {
        userAiConfigService.saveConfig(dto);
        return Result.success();
    }
    @DeleteMapping("/{provider}")
    public Result<Void> deleteConfig(@PathVariable String provider) {
        userAiConfigService.deleteConfig(provider);
        return Result.success();
    }
    @PatchMapping("/{provider}/default")
    public Result<Void> setDefault(@PathVariable String provider) {
        userAiConfigService.setDefault(provider);
        return Result.success();
    }
}