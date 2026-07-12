package com.learnpilot.mapper;

import com.learnpilot.entity.Task;
import com.learnpilot.vo.StatusStatVO;
import com.learnpilot.vo.TaskVO;
import org.apache.ibatis.annotations.*;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDate;
import java.util.List;

@Mapper
public interface TaskMapper {

    @Insert("""
            INSERT INTO study_task(user_id, plan_id, title, description, task_type, task_date, deadline, status)
            VALUES(#{userId}, #{planId}, #{title}, #{description}, #{taskType}, #{taskDate}, #{deadline}, #{status})
            """)
    int insert(Task task);

    @Select("""
            SELECT id, user_id, plan_id, title, description, task_type, task_date, deadline, status, created_at, updated_at
            FROM study_task
            WHERE user_id = #{userId}
            ORDER BY task_date DESC, created_at DESC
            """)
    List<Task> selectByUserId(Long userId);

    @Select("""
            SELECT id, user_id, plan_id, title, description, task_type, task_date, deadline, status, created_at, updated_at
            FROM study_task
            WHERE user_id = #{userId} AND task_date = #{taskDate}
            ORDER BY created_at DESC
            """)
    List<Task> selectByUserIdAndDate(@Param("userId") Long userId, @Param("taskDate") LocalDate taskDate);

    @Select("""
            SELECT id, user_id, plan_id, title, description, task_type, task_date, deadline, status, created_at, updated_at
            FROM study_task
            WHERE id = #{id} AND user_id = #{userId}
            """)
    Task selectByIdAndUserId(@Param("id") Long id, @Param("userId") Long userId);

    @Update("""
            UPDATE study_task
            SET plan_id = #{planId},
                title = #{title},
                description = #{description},
                task_type = #{taskType},
                task_date = #{taskDate},
                deadline = #{deadline},
                status = #{status}
            WHERE id = #{id} AND user_id = #{userId}
            """)
    int update(Task task);

    @Update("""
            UPDATE study_task
            SET status = 1
            WHERE id = #{id} AND user_id = #{userId}
            """)
    int complete(@Param("id") Long id, @Param("userId") Long userId);

    @Delete("""
            DELETE FROM study_task
            WHERE id = #{id} AND user_id = #{userId}
            """)
    int deleteByIdAndUserId(@Param("id") Long id, @Param("userId") Long userId);

    @Select("""
        SELECT COUNT(*)
        FROM study_task
        WHERE user_id = #{userId}
          AND task_date = #{date}
        """)
    int countByDate(@Param("userId") Long userId, @Param("date") java.time.LocalDate date);


    @Select("""
        SELECT COUNT(*)
        FROM study_task
        WHERE user_id = #{userId}
          AND task_date = #{date}
          AND status = 1
        """)
    int countDoneByDate(@Param("userId") Long userId, @Param("date") java.time.LocalDate date);

    @Select("""
        SELECT status, COUNT(*) AS count
        FROM study_task
        WHERE user_id = #{userId}
        GROUP BY status
        ORDER BY status ASC
        """)
    List<StatusStatVO> countByStatus(@Param("userId") Long userId);

    List<TaskVO> selectPage(
            @Param("userId") Long userId,
            @Param("offset") Integer offset,
            @Param("pageSize") Integer pageSize
    );

    Long count(@Param("userId") Long userId);
}

