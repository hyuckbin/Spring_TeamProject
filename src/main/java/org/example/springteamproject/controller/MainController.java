package org.example.springteamproject.controller;

import org.example.springteamproject.service.CollectionServiceImpl;
import org.example.springteamproject.vo.CollectionVO;
import org.example.springteamproject.vo.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/")
public class MainController {
    @Autowired
    private CollectionServiceImpl collectionService;

    @RequestMapping(value = "/home", method = RequestMethod.GET)
    public String home(HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("login");
        if (user == null) return "redirect:/user/login";
        return "main"; // collection.jsp
    }

    @RequestMapping(value = "/", method = RequestMethod.GET)
    public String index() {
        return "index"; // collection.jsp
    }


}
