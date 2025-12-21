package org.example.springteamproject.vo;

import lombok.Data;

@Data
public class CharacterVO {
    private int charId;       // DB: char_id
    private String name;      // DB: name
    private String grade;     // DB: grade (Common, Rare)
    private String description; // DB: description
    private int amount;       // DB: amount (남은 수량)
    private String imageUrl;
    private int price;

}