package org.example.springteamproject.vo;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;
import java.util.Date;

@Data
public class TodoVO {
    private long todoId;
    private long userId;

    private String title;
    private String content;
    private int priority;
    private String category;
    // 화면에서 넘어오는 "2025-12-20" 문자열을 날짜로 자동 변환해줍니다.
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date dueDate;

    private String isDone;
    private Date createdDate;
    private Date updatedDate;
}