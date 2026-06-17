package com.learnpilot.controller;

import com.learnpilot.common.Result;
import com.learnpilot.service.UserService;
import com.learnpilot.vo.UserVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/user")
public class UserController {
    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }
    @GetMapping("/profile")
    public Result<UserVO> getProfile(){
        UserVO userVO=userService.getCurrentUser();
        return Result.success(userVO);

    }

    @PostMapping("/vip/activate")
    public Result<UserVO> activateVip() {
        return Result.success(userService.activateVip());
    }
}
