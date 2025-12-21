package org.example.springteamproject.dao;

import org.example.springteamproject.vo.CollectionVO;
import java.util.List;

public interface CollectionDAO {
    // 도감 추가 (구매 성공 시)
    int insertCollection(CollectionVO vo);
    // 내 도감 목록 조회
    List<CollectionVO> selectMyCollection(Long userId);
    int deleteCollection(int collectionId);
}