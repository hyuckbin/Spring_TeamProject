package org.example.springteamproject.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.example.springteamproject.service.ShopServiceImpl;
import org.example.springteamproject.vo.CharacterVO;
import org.example.springteamproject.vo.UserVO;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/shop")
public class ShopController {

    @Autowired
    private ShopServiceImpl shopService;

    // 상점 페이지 (재고 목록 보여주기)
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String shopList(Model model) {
        List<CharacterVO> list = shopService.getShopList();
        model.addAttribute("shopList", list);
        return "shop"; // shop.jsp
    }

    // ★ 구매 요청 (핵심!) ★
    @RequestMapping(value = "/buy", method = RequestMethod.POST)
    public String buyItem(int charId, HttpSession session, RedirectAttributes rttr) {
        UserVO user = (UserVO) session.getAttribute("login");
        if (user == null) return "redirect:/user/login";

        try {
            // 서비스의 트랜잭션 메소드 호출
            shopService.purchaseItem(charId, user);

            // 성공 시 메시지
            rttr.addFlashAttribute("msg", "구매 성공! 도감을 확인하세요.");
            session.setAttribute("login", user); // 갱신된 포인트 반영

        } catch (Exception e) {
            // 실패 시 (돈 부족 or 재고 없음) 메시지
            rttr.addFlashAttribute("msg", "구매 실패: " + e.getMessage());
        }

        return "redirect:/shop/list";
    }
}