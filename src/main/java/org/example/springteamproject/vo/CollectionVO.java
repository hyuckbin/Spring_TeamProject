package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class CollectionVO {
    private long collectionId; // DB: collection_id (PK)
    private long userId;       // DB: user_id (누가)
    private int charId;        // DB: char_id (어떤 캐릭터를)
    private Date acquiredAt;   // DB: acquired_at (언제 획득했는지)
}