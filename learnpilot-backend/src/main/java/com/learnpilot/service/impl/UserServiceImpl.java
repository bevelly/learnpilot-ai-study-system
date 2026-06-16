package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.dto.LoginDTO;
import com.learnpilot.dto.RegisterDTO;
import com.learnpilot.entity.User;
import com.learnpilot.mapper.UserMapper;
import com.learnpilot.service.UserService;
import com.learnpilot.util.JwtUtil;
import com.learnpilot.util.RedisUtil;
import com.learnpilot.vo.LoginVO;
import com.learnpilot.vo.UserVO;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;
import java.util.Date;
import java.nio.charset.StandardCharsets;


@Service
public class UserServiceImpl implements UserService {

    private final RedisUtil redisUtil;

    private final UserMapper userMapper;

    public UserServiceImpl(RedisUtil redisUtil, UserMapper userMapper) {
        this.redisUtil = redisUtil;
        this.userMapper = userMapper;
    }


    @Override
    public void register(RegisterDTO registerDTO) {
        User existUser = userMapper.selectByUsername(registerDTO.getUsername());

        if (existUser != null) {
            throw new RuntimeException("用户名已存在");
        }

        User user = new User();
        user.setUsername(registerDTO.getUsername());

        String encryptedPassword = encryptPassword(registerDTO.getPassword());

        user.setPassword(encryptedPassword);
        user.setEmail(registerDTO.getEmail());
        user.setStatus(1);

        userMapper.insert(user);
    }

    @Override
    public LoginVO login(LoginDTO loginDTO) {
        User user=userMapper.selectByUsername(loginDTO.getUsername());
        if(user==null){
            throw new RuntimeException("用户不存在");
        }
        if(user.getStatus()!=1){
            throw new RuntimeException("用户已被禁用");
        }
        String encryptedPassword=encryptPassword(loginDTO.getPassword());
        if(!encryptedPassword.equals(user.getPassword())){
            throw new RuntimeException("密码错误");
        }
        String token = JwtUtil.generateToken(user.getId(),user.getUsername());
        return new LoginVO(user.getId(),user.getUsername(),token);

    }

    @Override
    public UserVO getCurrentUser() {
        Long userId= UserContext.getUserId();
        if(userId==null){
            throw new RuntimeException("当前用户未登录");
        }
        User user=userMapper.selectById(userId);
        if(user==null){
            throw new RuntimeException("用户不存在");
        }
        UserVO userVO=new UserVO();
        userVO.setId(user.getId());
        userVO.setUsername(user.getUsername());
        userVO.setEmail(user.getEmail());
        userVO.setStatus(user.getStatus());
        userVO.setAvatar(user.getAvatar());
        return userVO;
    }

    @Override
    public void logout(String token) {
        Date expiration=JwtUtil.getExpiration(token);
        long seconds=(expiration.getTime()-System.currentTimeMillis())/1000;
        if(seconds>0){
            String key="blacklist:token:"+token;
            redisUtil.set(key,"1",seconds);
        }

    }

    private String encryptPassword(String password){
        return DigestUtils.md5DigestAsHex(password.getBytes(StandardCharsets.UTF_8));
    }
}