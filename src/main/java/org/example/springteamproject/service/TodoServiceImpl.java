package org.example.springteamproject.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.example.springteamproject.dao.TodoDAO;
import org.example.springteamproject.dao.UserDAO;
import org.example.springteamproject.vo.TodoVO;
import org.example.springteamproject.vo.UserVO;
import java.util.List;

@Service
public class TodoServiceImpl {

    @Autowired
    private TodoDAO todoDAO;
    @Autowired
    private UserDAO userDAO;

    public int addTodo(TodoVO vo) {
        return todoDAO.insertTodo(vo);
    }

    public List<TodoVO> getTodoList(Long userId) {
        return todoDAO.getTodoList(userId);
    }

    public List<TodoVO> getTodoListByDate(Long userId, String date) {
        return todoDAO.selectListByDate(userId, date);
    }

    public TodoVO getTodo(Long todoId) {
        return todoDAO.getTodo(todoId);
    }

    // ★ 내용 수정 추가
    public int updateTodo(TodoVO vo) {
        return todoDAO.updateTodoContent(vo);
    }

    // 완료 처리 (로직 변경: boolean -> String "Y")
    @Transactional
    public void completeTodo(Long todoId, UserVO user) {
        // 1. 기존 정보 가져오기
        TodoVO vo = todoDAO.getTodo(todoId);
        if(vo == null) return;

        // 2. 상태 변경 (N -> Y)
        vo.setIsDone("Y");
        todoDAO.updateTodoStatus(vo);

        // 3. 포인트 지급 (+100)
        user.setPoint(user.getPoint() + 100);
        userDAO.updateUserPoint(user);
    }

    // 삭제
    public int removeTodo(Long todoId) {
        return todoDAO.deleteTodo(todoId);
    }
}