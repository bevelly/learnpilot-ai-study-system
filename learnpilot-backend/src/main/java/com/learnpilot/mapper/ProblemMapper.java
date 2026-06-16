package com.learnpilot.mapper;

import com.learnpilot.entity.ProblemRecord;
import com.learnpilot.vo.DifficultyStatVO;
import com.learnpilot.vo.ProblemVO;
import com.learnpilot.vo.StatusStatVO;
import com.learnpilot.vo.TagStatVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface ProblemMapper {

    // ========== 新增 ==========
    int insert(ProblemRecord problemRecord);

    // ========== 列表查询 ==========
    List<ProblemRecord> selectList(
            @Param("userId") Long userId,
            @Param("difficulty") String difficulty,
            @Param("algorithmTag") String algorithmTag,
            @Param("status") Integer status,
            @Param("keyword") String keyword
    );

    // ========== 根据ID查询 ==========
    ProblemRecord selectById(
            @Param("id") Long id,
            @Param("userId") Long userId
    );

    // ========== 更新 ==========
    int updateById(ProblemRecord problemRecord);

    // ========== 更新收藏 ==========
    int updateFavorite(
            @Param("id") Long id,
            @Param("userId") Long userId,
            @Param("isFavorite") Integer isFavorite
    );

    // ========== 删除 ==========
    int deleteById(
            @Param("id") Long id,
            @Param("userId") Long userId
    );

    // ========== 统计：时间段内刷题数 ==========
    int countByCreatedTimeRange(
            @Param("userId") Long userId,
            @Param("startTime") java.time.LocalDateTime startTime,
            @Param("endTime") java.time.LocalDateTime endTime
    );

    // ========== 统计：收藏数 ==========
    int countFavorite(@Param("userId") Long userId);

    // ========== 统计：需要复盘数 ==========
    int countNeedReview(@Param("userId") Long userId);

    // ========== 统计：标签分布 ==========
    List<TagStatVO> countByAlgorithmTag(@Param("userId") Long userId);

    // ========== 更新题目状态 ==========
    Integer updateStatusByIdAndUserId(
            @Param("id") Long id,
            @Param("userId") Long userId,
            @Param("status") Integer status
    );

    // ========== 统计：状态分布 ==========
    List<StatusStatVO> countByStatus(@Param("userId") Long userId);

    // ========== 统计：难度分布 ==========
    List<DifficultyStatVO> countByDifficulty(@Param("userId") Long userId);

    // ========== 分页查询 ==========
    List<ProblemVO> selectPage(
            @Param("userId") Long userId,
            @Param("difficulty") String difficulty,
            @Param("algorithmTag") String algorithmTag,
            @Param("status") Integer status,
            @Param("keyword") String keyword,
            @Param("offset") int offset,
            @Param("pageSize") int pageSize
    );

    // ========== 总数 ==========
    Long count(
            @Param("userId") Long userId,
            @Param("difficulty") String difficulty,
            @Param("algorithmTag") String algorithmTag,
            @Param("status") Integer status,
            @Param("keyword") String keyword
    );
}