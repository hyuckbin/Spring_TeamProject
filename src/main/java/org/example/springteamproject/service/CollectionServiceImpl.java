package org.example.springteamproject.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.example.springteamproject.dao.CollectionDAO;
import org.example.springteamproject.vo.CollectionVO;
import java.util.List;

@Service
public class CollectionServiceImpl {

    @Autowired
    private CollectionDAO collectionDAO;

    public List<CollectionVO> getMyCollection(Long userId) {
        return collectionDAO.selectMyCollection(userId);
    }

    public int deleteCollection(int collectionId) {
        return collectionDAO.deleteCollection(collectionId);

    }
}