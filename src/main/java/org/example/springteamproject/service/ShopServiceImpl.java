package org.example.springteamproject.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.example.springteamproject.dao.CollectionDAO;
import org.example.springteamproject.dao.ShopDAO;
import org.example.springteamproject.dao.UserDAO;
import org.example.springteamproject.vo.CharacterVO;
import org.example.springteamproject.vo.CollectionVO;
import org.example.springteamproject.vo.UserVO;
import java.util.List;

@Service
public class ShopServiceImpl {

    @Autowired
    private ShopDAO shopDAO;
    @Autowired
    private UserDAO userDAO;
    @Autowired
    private CollectionDAO collectionDAO;

    // 상점 목록 조회
    public List<CharacterVO> getShopList() {
        return shopDAO.getShopList();
    }

    // 캐릭터 상세 조회
    public CharacterVO getCharacter(int charId) {
        return shopDAO.getCharacter(charId);
    }

    // ★ 구매 로직 (Transaction + Concurrency Control) ★
    @Transactional(rollbackFor = Exception.class) // 에러 터지면 자동 롤백
    public void purchaseItem(int charId, UserVO user) throws Exception {

        // 1. 상품 정보 가져오기 (가격 확인용)
        CharacterVO item = shopDAO.getCharacter(charId);

        // 2. 유저 포인트 확인 (돈 없으면 컷)
        if (user.getPoint() < 1000) { // 예시: 가격이 1000원이라고 가정
            throw new RuntimeException("포인트가 부족합니다!");
        }

        // 3. 재고 감소 (동시성 제어 핵심!)
        // DB에서 stock > 0 일 때만 update하고, 성공하면 1을 리턴함.
        int result = shopDAO.decreaseStock(charId);

        if (result == 0) {
            throw new RuntimeException("재고가 소진되었습니다! (Sold Out)");
        }

        // 4. 포인트 차감
        user.setPoint(user.getPoint() - 1000); // 1000원 차감
        userDAO.updateUserPoint(user);

        // 5. 도감(인벤토리)에 추가
        CollectionVO collection = new CollectionVO();
        collection.setUserId(user.getUserId());
        collection.setCharId(charId);
        collectionDAO.insertCollection(collection);

        // 여기까지 에러 없이 오면 커밋(Commit), 중간에 에러나면 모두 취소(Rollback)
    }
}