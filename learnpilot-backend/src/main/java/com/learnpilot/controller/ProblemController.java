package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.dto.ProblemDTO;
import com.learnpilot.service.ProblemService;
import com.learnpilot.vo.ProblemVO;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/problems")
@RequiredArgsConstructor
public class ProblemController {

    private final ProblemService problemService;

    @PostMapping
    public Result<ProblemVO> create(@RequestBody @Valid ProblemDTO problemDTO) {
        return Result.success(problemService.create(problemDTO));
    }

    @GetMapping
    public Result<Map<String,Object>> list(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String difficulty,
            @RequestParam(required = false) String algorithmTag,
            @RequestParam(required = false) Integer status,
            @RequestParam(required = false) String keyword
    ) {
        return Result.success(problemService.list(page,pageSize,difficulty, algorithmTag, status, keyword));
    }

    @GetMapping("/{id}")
    public Result<ProblemVO> getById(@PathVariable Long id) {
        return Result.success(problemService.getById(id));
    }

    @PutMapping("/{id}")
    public Result<ProblemVO> update(
            @PathVariable Long id,
            @RequestBody @Valid ProblemDTO problemDTO
    ) {
        return Result.success(problemService.update(id, problemDTO));
    }

    @PatchMapping("/{id}/favorite")
    public Result<ProblemVO> toggleFavorite(@PathVariable Long id) {
        return Result.success(problemService.toggleFavorite(id));
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        problemService.delete(id);
        return Result.success();
    }
}
