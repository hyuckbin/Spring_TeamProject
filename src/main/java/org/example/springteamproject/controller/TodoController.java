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
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Controller
@RequestMapping("/todo")
public class TodoController {

    @Autowired
    private TodoServiceImpl todoService;

    // 1. 목록 보기 (기존과 동일하지만 데이터가 더 많음)
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String todoList(Model model, HttpSession session,
                           @RequestParam(value = "date", required = false) String date) {
        UserVO user = (UserVO) session.getAttribute("login");

        if (date == null || date.isEmpty()) {
            date = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        }

        // 3. 서비스 호출 (유저ID와 날짜를 넘김)
        List<TodoVO> todoList = todoService.getTodoListByDate(user.getUserId(), date);

        // 4. 모델에 담아서 JSP로 전송
        model.addAttribute("list", todoList);
        model.addAttribute("currentDate", date);
        return "todolist"; // todolist.jsp
    }

    // 2. 할 일 추가 (항목이 늘어남)
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String addTodo(TodoVO vo, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        vo.setUserId(user.getUserId());
        todoService.addTodo(vo);
        return "redirect:/todo/list";
    }

    // 3. ★상세보기 페이지 이동 (New!)★
    @RequestMapping(value = "/detail", method = RequestMethod.GET)
    public String todoDetail(Long id, Model model) {
        TodoVO vo = todoService.getTodo(id);
        model.addAttribute("todo", vo);
        return "tododetail"; // tododetail.jsp (새로 만듦)
    }

    // 4. ★수정 폼으로 이동 (New!)★
    @RequestMapping(value = "/edit", method = RequestMethod.GET)
    public String editForm(Long id, Model model) {
        TodoVO vo = todoService.getTodo(id);
        model.addAttribute("todo", vo);
        return "todoedit"; // todoedit.jsp (새로 만듦)
    }

    // 5. ★수정 처리 (New!)★
    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String updateTodo(TodoVO vo) {
        todoService.updateTodo(vo);
        return "redirect:/todo/detail?id=" + vo.getTodoId(); // 수정 후 상세페이지로 복귀
    }

    // 6. 완료 처리 (포인트 지급)
    @RequestMapping(value = "/complete", method = RequestMethod.GET)
    public String completeTodo(Long todoId, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        todoService.completeTodo(todoId, user);
        session.setAttribute("login", user); // 세션 포인트 갱신
        return "redirect:/todo/list";
    }

    // 7. 삭제
    @RequestMapping(value = "/delete", method = RequestMethod.GET)
    public String deleteTodo(Long id) {
        todoService.removeTodo(id);
        return "redirect:/todo/list";
    }
}