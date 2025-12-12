package org.example.springteamproject.dao;

import org.example.springteamproject.vo.CharacterVO;
import java.util.List;

public interface ShopDAO {
    // 상점 캐릭터 목록 조회
    List<CharacterVO> getShopList();
    // 캐릭터 재고 감소 (동시성 제어 핵심!)
    int decreaseStock(int charId);
    // 특정 캐릭터 정보 가져오기
    CharacterVO getCharacter(int charId);
}