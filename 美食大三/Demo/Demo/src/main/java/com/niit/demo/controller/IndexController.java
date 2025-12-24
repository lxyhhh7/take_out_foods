package com.niit.demo.controller;

import com.niit.demo.pojo.Food;
import com.niit.demo.service.FoodService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 首页控制器
 */
@Controller
public class IndexController {

    @Autowired
    private FoodService foodService;

    /**
     * 首页，展示美食列表
     */
    @RequestMapping(value = "/index", method = RequestMethod.GET)
    public String index(Model model, HttpSession session) {
        // 检查是否已登录
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        // 查询所有美食
        List<Food> foods = foodService.getAllFoods();
        // 将美食列表添加到模型中，这个模型中的内容可以直接在对应jsp界面中直接获取
        model.addAttribute("foods", foods);
        //todo 跳转到index.jsp界面
        return "index";
    }


}
