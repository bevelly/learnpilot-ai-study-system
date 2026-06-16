package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.dto.ReviewDTO;
import com.learnpilot.service.ReviewService;
import com.learnpilot.vo.ReviewVO;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/reviews")
@RequiredArgsConstructor
public class ReviewController {

    private final ReviewService reviewService;

    @PostMapping
    public Result<ReviewVO> create(@RequestBody @Valid ReviewDTO reviewDTO) {
        return Result.success(reviewService.create(reviewDTO));
    }

    @GetMapping
    public Result<Map<String,Object>> list(@RequestParam(defaultValue = "1")Integer page,
                                           @RequestParam(defaultValue = "10") Integer pageSize) {
        return Result.success((Map<String, Object>) reviewService.list(page,pageSize));
    }

    @GetMapping("/today")
    public Result<List<ReviewVO>> today() {
        return Result.success(reviewService.today());
    }

    @GetMapping("/{id}")
    public Result<ReviewVO> getById(@PathVariable Long id) {
        return Result.success(reviewService.getById(id));
    }

    @PutMapping("/{id}")
    public Result<ReviewVO> update(
            @PathVariable Long id,
            @RequestBody @Valid ReviewDTO reviewDTO
    ) {
        return Result.success(reviewService.update(id, reviewDTO));
    }

    @PatchMapping("/{id}/finish")
    public Result<ReviewVO> finish(
            @PathVariable Long id,
            @RequestBody ReviewDTO reviewDTO
    ) {
        return Result.success(reviewService.finish(id, reviewDTO));
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        reviewService.delete(id);
        return Result.success();
    }
}