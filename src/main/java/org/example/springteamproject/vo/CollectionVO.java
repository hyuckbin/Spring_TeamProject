package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class CollectionVO {
    private long collectionId; // DB: collection_id (PK)
    private long userId;       // DB: user_id (누가)
    private int charId;        // DB: char_id (어떤 캐릭터를)
    private Date acquiredAt;// DB: acquired_at (언제 획득했는지)

    // 2. Shop(Character) 테이블에서 가져올 정보 (추가 필수!)
    private String name;     // 몬스터 이름
    private String imageUrl; // 이미지 파일명
    private String grade;    // 등급
    private String description;

    public long getCollectionId() {
        return collectionId;
    }

    public void setCollectionId(long collectionId) {
        this.collectionId = collectionId;
    }

    public long getUserId() {
        return userId;
    }

    public void setUserId(long userId) {
        this.userId = userId;
    }

    public int getCharId() {
        return charId;
    }

    public void setCharId(int charId) {
        this.charId = charId;
    }

    public Date getAcquiredAt() {
        return acquiredAt;
    }

    public void setAcquiredAt(Date acquiredAt) {
        this.acquiredAt = acquiredAt;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }
}