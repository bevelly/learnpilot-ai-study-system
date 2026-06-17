package com.learnpilot.service;

import com.learnpilot.dto.LoginDTO;
import com.learnpilot.dto.RegisterDTO;
import com.learnpilot.vo.LoginVO;
import com.learnpilot.vo.UserVO;

public interface UserService {
    void register(RegisterDTO registerDTO);
    LoginVO login(LoginDTO loginDTO);
    UserVO getCurrentUser();
    UserVO activateVip();
    void logout(String token);
}
