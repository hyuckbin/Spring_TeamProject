package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.example.springteamproject.service.TodoServiceImpl;
import org.example.springteamproject.vo.TodoVO;
import org.example.springteamproject.vo.UserVO;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/todo")
public class TodoController {

    @Autowired
    private TodoServiceImpl todoService;

    // 내 할 일 목록 보기
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String todoList(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
//        if (user == null) return "redirect:/user/login"; // 로그인 안 했으면 튕겨내기

        List<TodoVO> list = todoService.getTodoList(user.getUserId());
        model.addAttribute("list", list); // 화면(JSP)으로 리스트 전달
        return "todolist"; // todolist.jsp
    }

    // 할 일 추가
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String addTodo(TodoVO vo, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        vo.setUserId(user.getUserId());
        todoService.addTodo(vo);
        return "redirect:/todo/list";
    }

    // 할 일 삭제
    @RequestMapping(value = "/delete", method = RequestMethod.GET)
    public String deleteTodo(Long id) {
        todoService.removeTodo(id);
        return "redirect:/todo/list";
    }

    // ★ 할 일 완료 (포인트 지급) ★
    @RequestMapping(value = "/complete", method = RequestMethod.GET)
    public String completeTodo(TodoVO vo, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        // 서비스에서 트랜잭션으로 묶인 "상태변경 + 포인트지급" 실행
        todoService.completeTodo(vo, user);

        // 세션에 있는 유저 정보(포인트)도 업데이트 해줘야 화면에 바로 반영됨
        session.setAttribute("login", user);

        return "redirect:/todo/list";
    }
}