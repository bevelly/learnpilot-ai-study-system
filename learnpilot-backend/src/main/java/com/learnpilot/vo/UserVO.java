package com.learnpilot.vo;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class UserVO {
    private Long id;
    private String username;
    private String email;
    private String avatar;
    private Integer status;
    private Integer vipStatus;
    private LocalDateTime vipExpireTime;
    private Boolean isVip;
}
