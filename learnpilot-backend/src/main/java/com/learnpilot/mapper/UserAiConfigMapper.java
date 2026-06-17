package com.learnpilot.mapper;
import com.learnpilot.entity.UserAiConfig;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;
@Mapper
public interface UserAiConfigMapper {
    List<UserAiConfig> selectListByUserId(@Param("userId") Long userId);
    UserAiConfig selectByUserIdAndProvider(@Param("userId") Long userId, @Param("provider") String provider);
    UserAiConfig selectDefaultByUserId(@Param("userId") Long userId);
    int insert(UserAiConfig config);
    int updateByUserIdAndProvider(UserAiConfig config);
    int deleteByUserIdAndProvider(@Param("userId") Long userId, @Param("provider") String provider);
    int clearDefault(@Param("userId") Long userId);
    int setDefault(@Param("userId") Long userId, @Param("provider") String provider);
}