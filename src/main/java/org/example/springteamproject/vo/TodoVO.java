package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class TodoVO {
    private Long todoId;       // todo_id
    private Long userId;
    private String content;
    private Boolean isDone;
    private Date createdDate;
}