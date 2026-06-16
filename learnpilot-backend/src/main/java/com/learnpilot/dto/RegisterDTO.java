package com.learnpilot.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class RegisterDTO {
    @NotBlank(message = "用户名不能为空")
    @Size(min=3,max=20,message = "用户名长度必须在3到20之间")
    private String username;

    @NotBlank(message = "密码不能空")
    @Size(min=6,max=30,message = "密码长度必须在6到30之间")
    private String password;

    @Email(message = "邮箱格式不正确")
    private String email;

}
