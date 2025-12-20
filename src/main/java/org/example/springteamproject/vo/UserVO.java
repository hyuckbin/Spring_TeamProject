package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class UserVO {
    private long userId;      // DB: user_id (BIGINT)
    private String email;     // DB: email
    private String password;  // DB: password
    private String nickname;  // DB: nickname
    private int point;        // DB: point
    private int dailyPoint;   // DB: daily_point

}