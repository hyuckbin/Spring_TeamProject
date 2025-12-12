package org.example.springteamproject.dao;

import org.example.springteamproject.vo.UserVO;

public interface UserDAO {
    // 회원가입
    int insertUser(UserVO vo);
    // 로그인 (이메일/비번으로 조회)
    UserVO login(UserVO vo);
}