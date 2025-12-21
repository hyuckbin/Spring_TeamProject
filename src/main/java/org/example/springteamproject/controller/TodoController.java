package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.example.springteamproject.service.TodoServiceImpl;
import org.example.springteamproject.vo.TodoVO;
import org.example.springteamproject.vo.UserVO;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/todo")
public class TodoController {

    @Autowired
    private TodoServiceImpl todoService;

    // 1. 목록 보기
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String todoList(Model model, HttpSession session,
                           @RequestParam(value = "date", required = false) String date) {
        // 로그인 체크 (없으면 로그인 창으로)
        UserVO user = (UserVO) session.getAttribute("login");
//        if (user == null) return "redirect:/user/login";

        // 날짜가 없으면 오늘 날짜로 설정
        if (date == null || date.isEmpty()) {
            date = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        }

        List<TodoVO> todoList = todoService.getTodoListByDate(user.getUserId(), date);

        model.addAttribute("list", todoList);
        model.addAttribute("currentDate", date);
        return "todolist";
    }

    // 2. 할 일 추가
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String addTodo(TodoVO vo, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        vo.setUserId(user.getUserId());

        todoService.addTodo(vo);

        // [수정] 추가한 날짜(dueDate) 페이지로 리다이렉트 유지
        // vo.getDueDate()가 Date 타입이면 문자열 변환 필요
        String redirectDate = new SimpleDateFormat("yyyy-MM-dd").format(vo.getDueDate());
        return "redirect:/todo/list?date=" + redirectDate;
    }

    // 3. 수정 처리
    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String updateTodo(TodoVO vo) {
        todoService.updateTodo(vo);

        // [수정] 상세 페이지(detail)가 아니라 목록(list)으로 복귀해야 함
        // 수정된 날짜 페이지로 이동
        String redirectDate = new SimpleDateFormat("yyyy-MM-dd").format(vo.getDueDate());
        return "redirect:/todo/list?date=" + redirectDate;
    }

    // 4. 완료 처리
    @RequestMapping(value = "/complete", method = RequestMethod.GET)
    public String completeTodo(Long todoId, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");

        // 완료 처리 후 업데이트된 유저 정보를 반환받거나 다시 조회해야 세션 갱신 가능
        todoService.completeTodo(todoId, user);

        // (참고) completeTodo 내부 로직에 따라 user 포인트가 객체에 반영되었다고 가정
        session.setAttribute("login", user);

        // 완료 처리는 보통 그 날짜에 머무르는 게 좋지만,
        // GET 요청 파라미터로 날짜를 안 받았다면 일단 오늘로 가거나, Referer를 쓸 수도 있음.
        // 여기선 기본 list로 이동
        return "redirect:/todo/list";
    }

    // 5. 삭제
    // [수정] 파라미터 이름을 'id' -> 'todoId'로 변경 (JSP와 일치)
    @RequestMapping(value = "/delete", method = RequestMethod.GET)
    public String deleteTodo(@RequestParam("todoId") Long todoId) {
        todoService.removeTodo(todoId);
        return "redirect:/todo/list";
    }
}