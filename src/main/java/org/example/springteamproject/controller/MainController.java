package org.example.springteamproject.controller;

import org.example.springteamproject.service.CollectionServiceImpl;
import org.example.springteamproject.vo.CollectionVO;
import org.example.springteamproject.vo.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/")
public class MainController {
    @Autowired
    private CollectionServiceImpl collectionService;

    @RequestMapping(value = "/home", method = RequestMethod.GET)
    public String home() {
        return "main"; // collection.jsp
    }
}
