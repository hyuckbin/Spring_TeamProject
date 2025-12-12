package org.example.springteamproject.vo;

import lombok.Data;
import java.util.Date;

@Data
public class CollectionVO {
    private Long collectionId; // collection_id
    private Long userId;
    private Integer charId;
    private Date acquiredAt;
}