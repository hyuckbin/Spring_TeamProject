package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.example.springteamproject.service.UserServiceImpl;
import org.example.springteamproject.vo.UserVO;
import org.springframework.web.bind.annotation.ResponseBody;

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
            return "redirect:/home"; // 로그인 성공 시 투두 리스트로 이동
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

    @GetMapping("/user/api/point")
    @ResponseBody
    public String getUserPoint(HttpSession session) {
        // 세션에서 유저 정보 가져오기 (프로젝트 구조에 맞게 수정 필요)
        UserVO user = (UserVO) session.getAttribute("loginUser");

        // DB에서 최신 포인트를 다시 조회하는 로직이 필요함 (Service 호출)
        // 예: int currentPoint = userService.getPoint(user.getId());
        // 여기서는 간단히 설명하기 위해 세션 예시를 들었지만,
        // 실제로는 반드시 "DB를 다녀와서" 최신 값을 리턴해야 합니다.

        int currentPoint = userService.getPoint(user.getUserId()); // 예시 코드
        return String.valueOf(currentPoint);
    }
}