package com.learnpilot.mapper;

import com.learnpilot.entity.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Update;


@Mapper
public interface UserMapper {

    @Select("SELECT id, username, password, email, avatar, status, " +
            "vip_status AS vipStatus, vip_expire_time AS vipExpireTime, " +
            "created_at AS createdAt, updated_at AS updatedAt " +
            "FROM sys_user WHERE username = #{username}")
    User selectByUsername(String username);

    @Select("SELECT id, username, password, email, avatar, status, " +
            "vip_status AS vipStatus, vip_expire_time AS vipExpireTime, " +
            "created_at AS createdAt, updated_at AS updatedAt " +
            "FROM sys_user WHERE id = #{id}")
    User selectById(Long id);

    @Insert("INSERT INTO sys_user(username, password, email, status) " +
            "VALUES(#{username}, #{password}, #{email}, #{status})")
    int insert(User user);

    @Update("UPDATE sys_user SET password = #{password}, updated_at = NOW() WHERE id = #{userId}")
    int updatePassword(@Param("userId") Long userId, @Param("password") String password);

    @Select("SELECT COUNT(*) FROM sys_user WHERE id = #{userId} AND vip_status = 1 AND (vip_expire_time IS NULL OR vip_expire_time > NOW())")
    Integer countValidVipUser(@Param("userId") Long userId);

    @Update("UPDATE sys_user SET vip_status = 1, vip_expire_time = DATE_ADD(NOW(), INTERVAL #{days} DAY), updated_at = NOW() WHERE id = #{userId}")
    int activateVip(@Param("userId") Long userId, @Param("days") int days);
}
