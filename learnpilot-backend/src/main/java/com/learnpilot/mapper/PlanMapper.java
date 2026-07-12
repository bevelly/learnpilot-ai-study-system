package com.learnpilot.mapper;

import com.learnpilot.entity.StudyPlan;
import com.learnpilot.vo.PlanVO;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface PlanMapper {

    List<PlanVO> selectPage(
            @Param("userId") Long userId,
            @Param("offset") Integer offset,
            @Param("pageSize") Integer pageSize
    );
    Long count(@Param("userId") Long userId);

    @Insert("""
            INSERT INTO study_plan(user_id, title, description, start_date, end_date, priority, status)
            VALUES(#{userId}, #{title}, #{description}, #{startDate}, #{endDate}, #{priority}, #{status})
            """)
    int insert(StudyPlan studyPlan);

  

    @Select("""
            SELECT
                id,
                user_id AS userId,
                title,
                description,
                start_date AS startDate,
                end_date AS endDate,
                priority,
                status,
                created_at AS createdAt,
                updated_at AS updatedAt
            FROM study_plan
            WHERE id = #{id} AND user_id = #{userId}
            """)
    StudyPlan selectByIdAndUserId(@Param("id") Long id, @Param("userId") Long userId);

    @Update("""
            UPDATE study_plan
            SET title = #{title},
                description = #{description},
                start_date = #{startDate},
                end_date = #{endDate},
                priority = #{priority},
                status = #{status}
            WHERE id = #{id} AND user_id = #{userId}
            """)
    int update(StudyPlan studyPlan);

    @Delete("""
            DELETE FROM study_plan
            WHERE id = #{id} AND user_id = #{userId}
            """)
    int deleteByIdAndUserId(@Param("id") Long id, @Param("userId") Long userId);
}
