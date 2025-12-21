package org.example.springteamproject.dao;

import org.apache.ibatis.annotations.Param;
import org.example.springteamproject.vo.TodoVO;
import java.util.List;

public interface TodoDAO {
    int insertTodo(TodoVO vo);
    List<TodoVO> getTodoList(Long userId);

    // 추가된 기능
    TodoVO getTodo(Long todoId);            // 상세 조회
    int updateTodoContent(TodoVO vo);       // 내용 수정
    int updateTodoStatus(TodoVO vo);        // 완료 상태 변경

    int deleteTodo(Long todoId);
    List<TodoVO> selectListByDate(@Param("userId") Long userId, @Param("date") String date);

}