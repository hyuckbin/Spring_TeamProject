package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.example.springteamproject.service.CollectionServiceImpl;
import org.example.springteamproject.vo.CollectionVO;
import org.example.springteamproject.vo.UserVO;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/collection")
public class CollectionController {

    @Autowired
    private CollectionServiceImpl collectionService;

    @RequestMapping(value = "/my", method = RequestMethod.GET)
    public String myCollection(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        if (user == null) return "redirect:/user/login";

        List<CollectionVO> list = collectionService.getMyCollection(user.getUserId());
        model.addAttribute("collectionList", list);

        return "collection"; // collection.jsp
    }
}