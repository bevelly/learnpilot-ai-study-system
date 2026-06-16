package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.dto.TaskDTO;
import com.learnpilot.service.TaskService;
import com.learnpilot.vo.TaskVO;
import jakarta.validation.Valid;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/tasks")
public class TaskController {

    private final TaskService taskService;

    public TaskController(TaskService taskService) {
        this.taskService = taskService;
    }

    @PostMapping
    public Result<Void> createTask(@Valid @RequestBody TaskDTO taskDTO) {
        taskService.createTask(taskDTO);
        return Result.success();
    }

    @GetMapping
    public Result<Map<String, Object>> list(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize
    ) {
        return Result.success(taskService.list(page, pageSize));
    }
    @GetMapping("/today")
    public Result<List<TaskVO>> listTodayTasks() {
        return Result.success(taskService.listTodayTasks());
    }

    @GetMapping("/date")
    public Result<List<TaskVO>> listTasksByDate(
            @RequestParam("date")
            @DateTimeFormat(pattern = "yyyy-MM-dd")
            LocalDate date
    ) {
        return Result.success(taskService.listTasksByDate(date));
    }

    @GetMapping("/{id}")
    public Result<TaskVO> getTaskById(@PathVariable Long id) {
        return Result.success(taskService.getTaskById(id));
    }

    @PutMapping("/{id}")
    public Result<Void> updateTask(
            @PathVariable Long id,
            @Valid @RequestBody TaskDTO taskDTO
    ) {
        taskService.updateTask(id, taskDTO);
        return Result.success();
    }

    @PatchMapping("/{id}/complete")
    public Result<Void> completeTask(@PathVariable Long id) {
        taskService.completeTask(id);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> deleteTask(@PathVariable Long id) {
        taskService.deleteTask(id);
        return Result.success();
    }
}