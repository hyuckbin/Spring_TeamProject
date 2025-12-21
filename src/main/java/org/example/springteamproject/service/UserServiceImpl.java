package org.example.springteamproject.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.example.springteamproject.dao.UserDAO;
import org.example.springteamproject.vo.UserVO;

@Service // 스프링한테 "나 서비스야!" 라고 알려줌
public class UserServiceImpl {

    @Autowired
    private UserDAO userDAO;

    // 회원가입
    public int register(UserVO vo) {
        return userDAO.insertUser(vo);
    }

    // 로그인
    public UserVO login(UserVO vo) {
        return userDAO.login(vo);
    }

    public int checkEmail(String email) {
        return userDAO.checkEmail(email);
    }

    public int getPoint(long userId) {
        return userDAO.getPoint(userId);
    }
}