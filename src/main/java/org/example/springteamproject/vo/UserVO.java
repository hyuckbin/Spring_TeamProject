package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class UserVO {
    private Long userId;       // user_id
    private String email;
    private String password;
    private String nickname;
    private Integer point;
    private Integer dailyPoint;
    private Date createdAt;
}