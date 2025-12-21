package org.example.springteamproject.dao;

import org.example.springteamproject.vo.UserVO;

public interface UserDAO {
    // 회원가입
    int insertUser(UserVO vo);
    // 로그인 (이메일/비번으로 조회)
    int updateUserPoint(UserVO vo); // 포인트 변경 (증가/감소)
    UserVO login(UserVO vo);

    public int checkEmail(String email);

    int getPoint(long userId);

}