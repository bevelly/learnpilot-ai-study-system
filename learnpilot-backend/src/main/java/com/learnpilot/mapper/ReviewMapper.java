package com.learnpilot.mapper;

import com.learnpilot.entity.ReviewRecord;
import com.learnpilot.vo.ReviewVO;
import org.apache.ibatis.annotations.*;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Mapper
public interface ReviewMapper {

    @Insert("""
            INSERT INTO review_record
            (
                user_id,
                problem_id,
                review_content,
                mastery_level,
                next_review_time,
                review_count,
                status
            )
            VALUES
            (
                #{userId},
                #{problemId},
                #{reviewContent},
                #{masteryLevel},
                #{nextReviewTime},
                #{reviewCount},
                #{status}
            )
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(ReviewRecord reviewRecord);

    @Select("""
            SELECT *
            FROM review_record
            WHERE user_id = #{userId}
            ORDER BY next_review_time ASC, created_at DESC
            """)
    List<ReviewRecord> selectList(@Param("userId") Long userId);

    @Select("""
            SELECT
                r.id,
                r.problem_id AS problemId,
                p.title AS problemTitle,
                r.review_content AS reviewContent,
                r.mastery_level AS masteryLevel,
                r.next_review_time AS nextReviewTime,
                r.review_count AS reviewCount,
                r.status,
                r.created_at AS createdAt,
                r.updated_at AS updatedAt
            FROM review_record r
            LEFT JOIN problem_record p ON r.problem_id = p.id
            WHERE r.user_id = #{userId}
              AND r.next_review_time <= #{now}
              AND r.status = 0
            ORDER BY r.next_review_time ASC
            """)
    List<ReviewVO> selectTodayReviews(
            @Param("userId") Long userId,
            @Param("now") LocalDateTime now
    );



    @Select("""
            SELECT *
            FROM review_record
            WHERE id = #{id}
              AND user_id = #{userId}
            """)
    ReviewRecord selectById(@Param("id") Long id, @Param("userId") Long userId);

    @Update("""
            UPDATE review_record
            SET
                problem_id = #{problemId},
                review_content = #{reviewContent},
                mastery_level = #{masteryLevel},
                next_review_time = #{nextReviewTime},
                status = #{status}
            WHERE id = #{id}
              AND user_id = #{userId}
            """)
    int updateById(ReviewRecord reviewRecord);

    @Update("""
            UPDATE review_record
            SET
                review_content = #{reviewContent},
                mastery_level = #{masteryLevel},
                next_review_time = #{nextReviewTime},
                review_count = review_count + 1,
                status = #{status}
            WHERE id = #{id}
              AND user_id = #{userId}
            """)
    int finishReview(ReviewRecord reviewRecord);

    @Delete("""
            DELETE FROM review_record
            WHERE id = #{id}
              AND user_id = #{userId}
            """)
    int deleteById(@Param("id") Long id, @Param("userId") Long userId);

    @Select("""
        SELECT COUNT(*)
        FROM review_record
        WHERE user_id = #{userId}
          AND status = 0
          AND next_review_time <= #{now}
        """)
    int countPendingReviews(
            @Param("userId") Long userId,
            @Param("now") LocalDate now
    );

    // 检查同一题目是否有未完成的复盘
    @Select("""
        SELECT COUNT(*)
        FROM review_record
        WHERE user_id = #{userId}
          AND problem_id = #{problemId}
          AND status = 0
        """)
    Integer countUnfinishedByProblemId(
            @Param("userId") Long userId,
            @Param("problemId") Long problemId
    );


    List<ReviewVO> selectDueReviews(
            @Param("userId") Long userId,
            @Param("today") LocalDate today
    );

    List<ReviewVO> selectPage(
            @Param("userId") Long userId,
            @Param("offset") Integer offset,
            @Param("pageSize") Integer pageSize
    );

    Long count(@Param("userId") Long userId);
}
