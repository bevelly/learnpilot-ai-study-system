package com.learnpilot.vo;

import lombok.Data;

@Data
public class UserVO {
    private Long id;
    private String username;
    private String email;
    private String avatar;
    private Integer status;

}
