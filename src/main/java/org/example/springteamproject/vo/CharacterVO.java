package org.example.springteamproject.vo;

import lombok.Data;

@Data
public class CharacterVO {
    private Integer charId;    // char_id
    private String name;
    private String grade;
    private String description;
    private Integer amount;    // 재고
    private String imageUrl;
}