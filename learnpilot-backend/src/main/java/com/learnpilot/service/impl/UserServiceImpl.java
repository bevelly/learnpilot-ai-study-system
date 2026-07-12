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
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;
import java.util.Date;
import java.time.LocalDateTime;
import java.nio.charset.StandardCharsets;
import java.util.regex.Pattern;


@Service
public class UserServiceImpl implements UserService {

    private static final Pattern MD5_PATTERN = Pattern.compile("^[a-fA-F0-9]{32}$");

    private final RedisUtil redisUtil;

    private final UserMapper userMapper;

    private final JwtUtil jwtUtil;

    private final PasswordEncoder passwordEncoder;

    public UserServiceImpl(
            RedisUtil redisUtil,
            UserMapper userMapper,
            JwtUtil jwtUtil,
            PasswordEncoder passwordEncoder
    ) {
        this.redisUtil = redisUtil;
        this.userMapper = userMapper;
        this.jwtUtil = jwtUtil;
        this.passwordEncoder = passwordEncoder;
    }


    @Override
    public void register(RegisterDTO registerDTO) {
        User existUser = userMapper.selectByUsername(registerDTO.getUsername());

        if (existUser != null) {
            throw new RuntimeException("用户名已存在");
        }

        User user = new User();
        user.setUsername(registerDTO.getUsername());

        String encryptedPassword = passwordEncoder.encode(registerDTO.getPassword());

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
        if(!matchesPassword(loginDTO.getPassword(), user)){
            throw new RuntimeException("密码错误");
        }
        upgradeLegacyPasswordIfNeeded(loginDTO.getPassword(), user);
        String token = jwtUtil.generateToken(user.getId(),user.getUsername());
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
        return toUserVO(user);
    }

    @Override
    public UserVO activateVip() {
        Long userId = UserContext.getUserId();
        if (userId == null) {
            throw new RuntimeException("当前用户未登录");
        }

        int updated = userMapper.activateVip(userId, 30);
        if (updated <= 0) {
            throw new RuntimeException("会员开通失败");
        }

        User user = userMapper.selectById(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }
        return toUserVO(user);
    }

    @Override
    public void logout(String token) {
        Date expiration=jwtUtil.getExpiration(token);
        long seconds=(expiration.getTime()-System.currentTimeMillis())/1000;
        if(seconds>0){
            String key="blacklist:token:"+token;
            redisUtil.set(key,"1",seconds);
        }

    }

    private boolean matchesPassword(String rawPassword, User user) {
        String storedPassword = user.getPassword();
        if (storedPassword == null) {
            return false;
        }
        if (passwordEncoder.matches(rawPassword, storedPassword)) {
            return true;
        }
        if (isLegacyMd5Hash(storedPassword)) {
            return legacyMd5(rawPassword).equalsIgnoreCase(storedPassword);
        }
        return rawPassword.equals(storedPassword);
    }

    private void upgradeLegacyPasswordIfNeeded(String rawPassword, User user) {
        String storedPassword = user.getPassword();
        if (storedPassword == null || storedPassword.startsWith("$2")) {
            return;
        }
        userMapper.updatePassword(user.getId(), passwordEncoder.encode(rawPassword));
    }

    private boolean isLegacyMd5Hash(String password) {
        return MD5_PATTERN.matcher(password).matches();
    }

    private String legacyMd5(String password){
        return DigestUtils.md5DigestAsHex(password.getBytes(StandardCharsets.UTF_8));
    }

    private UserVO toUserVO(User user) {
        UserVO userVO = new UserVO();
        userVO.setId(user.getId());
        userVO.setUsername(user.getUsername());
        userVO.setEmail(user.getEmail());
        userVO.setStatus(user.getStatus());
        userVO.setAvatar(user.getAvatar());
        userVO.setVipStatus(user.getVipStatus());
        userVO.setVipExpireTime(user.getVipExpireTime());
        userVO.setIsVip(isValidVip(user));
        return userVO;
    }

    private boolean isValidVip(User user) {
        if (user.getVipStatus() == null || user.getVipStatus() != 1) {
            return false;
        }
        return user.getVipExpireTime() == null || user.getVipExpireTime().isAfter(LocalDateTime.now());
    }
}
