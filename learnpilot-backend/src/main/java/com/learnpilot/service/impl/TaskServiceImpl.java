package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.dto.TaskDTO;
import com.learnpilot.entity.Task;
import com.learnpilot.mapper.TaskMapper;
import com.learnpilot.service.TaskService;
import com.learnpilot.vo.TaskVO;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class TaskServiceImpl implements TaskService {

    private final TaskMapper taskMapper;

    public TaskServiceImpl(TaskMapper taskMapper) {
        this.taskMapper = taskMapper;
    }

    @Override
    public void createTask(TaskDTO taskDTO) {
        Long userId = getCurrentUserId();
        Task task = new Task();
        task.setUserId(userId);
        task.setPlanId(taskDTO.getPlanId());
        task.setTitle(taskDTO.getTitle());
        task.setDescription(taskDTO.getDescription());
        task.setTaskType(taskDTO.getTaskType());
        task.setTaskDate(taskDTO.getTaskDate());
        task.setDeadline(taskDTO.getDeadline());
        task.setStatus(taskDTO.getStatus());

        taskMapper.insert(task);
    }




    @Override
    public List<TaskVO> listTodayTasks() {
        Long userId = getCurrentUserId();
        LocalDate today = LocalDate.now();

        return taskMapper.selectByUserIdAndDate(userId, today)
                .stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    @Override
    public List<TaskVO> listTasksByDate(LocalDate date) {
        Long userId = getCurrentUserId();

        return taskMapper.selectByUserIdAndDate(userId, date)
                .stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    @Override
    public TaskVO getTaskById(Long id) {
        Long userId = getCurrentUserId();

        Task task = taskMapper.selectByIdAndUserId(id, userId);

        if (task == null) {
            throw new RuntimeException("任务不存在");
        }

        return toVO(task);
    }

    @Override
    public void updateTask(Long id, TaskDTO taskDTO) {
        Long userId = getCurrentUserId();

        Task oldTask = taskMapper.selectByIdAndUserId(id, userId);

        if (oldTask == null) {
            throw new RuntimeException("任务不存在");
        }

        Task task = new Task();
        task.setId(id);
        task.setUserId(userId);
        task.setPlanId(taskDTO.getPlanId());
        task.setTitle(taskDTO.getTitle());
        task.setDescription(taskDTO.getDescription());
        task.setTaskType(taskDTO.getTaskType());
        task.setTaskDate(taskDTO.getTaskDate());
        task.setDeadline(taskDTO.getDeadline());
        task.setStatus(taskDTO.getStatus());

        taskMapper.update(task);
    }

    @Override
    public void completeTask(Long id) {
        Long userId = getCurrentUserId();

        Task oldTask = taskMapper.selectByIdAndUserId(id, userId);

        if (oldTask == null) {
            throw new RuntimeException("任务不存在");
        }

        if (oldTask.getStatus() != null && oldTask.getStatus() == 1) {
            throw new RuntimeException("任务已经完成");
        }

        taskMapper.complete(id, userId);
    }

    @Override
    public void deleteTask(Long id) {
        Long userId = getCurrentUserId();

        Task oldTask = taskMapper.selectByIdAndUserId(id, userId);

        if (oldTask == null) {
            throw new RuntimeException("任务不存在");
        }

        taskMapper.deleteByIdAndUserId(id, userId);
    }

    @Override
    public Map<String, Object> list(Integer page, Integer pageSize) {
        Long userId=UserContext.getUserId();
        Integer offset=(page-1)*pageSize;
        List<TaskVO> records=taskMapper.selectPage(userId,offset,pageSize);
        Long total=taskMapper.count(userId);
        Map<String, Object> result=new HashMap<>();
        result.put("records",records);
        result.put("total",total);
        return result;
    }

    private Long getCurrentUserId() {
        Long userId = UserContext.getUserId();

        if (userId == null) {
            throw new RuntimeException("当前用户未登录");
        }

        return userId;
    }

    private TaskVO toVO(Task task) {
        TaskVO taskVO = new TaskVO();
        taskVO.setId(task.getId());
        taskVO.setPlanId(task.getPlanId());
        taskVO.setTitle(task.getTitle());
        taskVO.setDescription(task.getDescription());
        taskVO.setTaskType(task.getTaskType());
        taskVO.setTaskDate(task.getTaskDate());
        taskVO.setDeadline(task.getDeadline());
        taskVO.setStatus(task.getStatus());
        taskVO.setCreatedAt(task.getCreatedAt());
        taskVO.setUpdatedAt(task.getUpdatedAt());

        return taskVO;
    }
}