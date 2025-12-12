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

    // ★ 할 일 완료 시 포인트 지급 로직 ★
    @Transactional // 두 개의 DB 작업(투두업데이트, 포인트지급)을 하나로 묶음
    public void completeTodo(TodoVO todoVO, UserVO userVO) {
        // 1. 투두 상태 변경 (완료 처리)
        todoVO.setIsDone(true);
        todoDAO.updateTodo(todoVO);

        // 2. 포인트 지급 (난이도에 따라 다르게 줄 수도 있음. 여기선 고정 100점)
        int reward = 100;
        userVO.setPoint(userVO.getPoint() + reward);
        userDAO.updateUserPoint(userVO);
    }

    // 할 일 취소 (완료 해제)
    public void uncheckTodo(TodoVO vo) {
        vo.setIsDone(false);
        todoDAO.updateTodo(vo);
        // 취소 시 포인트 회수 로직은 선택 사항 (여기선 생략)
    }

    public int removeTodo(Long todoId) {
        return todoDAO.deleteTodo(todoId);
    }
}