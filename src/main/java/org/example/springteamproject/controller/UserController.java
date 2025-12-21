package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.example.springteamproject.service.UserServiceImpl;
import org.example.springteamproject.vo.UserVO;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserServiceImpl userService;

    // 로그인 페이지 이동
    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public String loginPage() {
        return "login"; // /WEB-INF/views/login.jsp 로 이동
    }

    // 로그인 처리
    @RequestMapping(value = "/loginProcess", method = RequestMethod.POST)
    public String loginProcess(UserVO vo, HttpSession session) {
        UserVO loginUser = userService.login(vo);
        if (loginUser != null) {
            session.setAttribute("login", loginUser); // 세션에 유저 정보 저장
            return "redirect:/todo/list"; // 로그인 성공 시 투두 리스트로 이동
        } else {
            return "redirect:/user/login?error=true"; // 실패 시 다시 로그인창
        }
    }

    // 로그아웃
    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String logout(HttpSession session) {
        session.invalidate(); // 세션 삭제
        return "redirect:/user/login";
    }

    // 회원가입 페이지 이동
    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public String signupPage() {
        return "register";
    }

    // 회원가입 처리
    @RequestMapping(value = "/signupProcess", method = RequestMethod.POST)
    public String signupProcess(UserVO vo) {

        // 1. 이메일 중복 검사
        int count = userService.checkEmail(vo.getEmail());
        if (count > 0) {
            // 중복이라면? -> 가입 페이지로 돌려보내면서 에러 신호(error=duplicate)를 줌
            return "redirect:/user/register?error=duplicate";
        }

        // 2. 문제 없으면 가입 진행
        userService.register(vo);
        return "redirect:/user/login";
    }
}