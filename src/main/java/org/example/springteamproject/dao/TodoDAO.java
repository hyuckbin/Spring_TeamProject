package org.example.springteamproject.dao;

import org.example.springteamproject.vo.TodoVO;
import java.util.List;

public interface TodoDAO {
    // 할 일 등록
    int insertTodo(TodoVO vo);
    // 내 할 일 목록 조회
    List<TodoVO> getTodoList(Long userId);
    // 할 일 완료 상태 변경
    int updateTodo(TodoVO vo);
    // 할 일 삭제
    int deleteTodo(Long todoId);
}