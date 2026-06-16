package com.learnpilot.mapper;

import com.learnpilot.entity.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Param;


@Mapper
public interface UserMapper {

    @Select("SELECT id, username, password, email, avatar, status, created_at, updated_at " +
            "FROM sys_user WHERE username = #{username}")
    User selectByUsername(String username);

    @Select("SELECT id, username, password, email, avatar, status, created_at, updated_at \" +\n" +
            "            \"FROM sys_user WHERE id = #{id}")
    User selectById(Long id);

    @Insert("INSERT INTO sys_user(username, password, email, status) " +
            "VALUES(#{username}, #{password}, #{email}, #{status})")
    int insert(User user);

    @Select("SELECT COUNT(*) FROM sys_user WHERE id = #{userId} AND vip_status = 1 AND (vip_expire_time IS NULL OR vip_expire_time > NOW())")
    Integer countValidVipUser(@Param("userId") Long userId);
}