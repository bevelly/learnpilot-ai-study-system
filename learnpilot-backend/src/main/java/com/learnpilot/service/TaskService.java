package com.learnpilot.service;

import com.learnpilot.dto.TaskDTO;
import com.learnpilot.vo.TaskVO;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

public interface TaskService {
    void createTask(TaskDTO taskDTO);

    List<TaskVO> listTodayTasks();
    List<TaskVO> listTasksByDate(LocalDate date);
    TaskVO getTaskById(Long id);
    void updateTask(Long id, TaskDTO taskDTO);
    void completeTask(Long id);
    void deleteTask(Long id);

    Map<String, Object> list(Integer page, Integer pageSize);
}
