package com.niit.demo.controller;

import com.niit.demo.pojo.CookingClass;
import com.niit.demo.pojo.User;
import com.niit.demo.service.CookingClassService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class CookingController {

    @Autowired
    private CookingClassService cookingClassService;

    /**
     * 美食教学页面
     */
    @RequestMapping(value = "/make", method = RequestMethod.GET)
    public String makePage(@RequestParam(value = "keyword", required = false) String keyword,
                           @RequestParam(value = "level", required = false) String level,
                           Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        List<CookingClass> classes;
        if (keyword != null && !keyword.trim().isEmpty()) {
            classes = cookingClassService.searchClasses(keyword);
            model.addAttribute("keyword", keyword);
        } else if (level != null && !level.trim().isEmpty()) {
            classes = cookingClassService.getClassesByLevel(level);
            model.addAttribute("currentLevel", level);
        } else {
            classes = cookingClassService.getAllClasses();
        }

        model.addAttribute("classes", classes);
        return "make";
    }

    /**
     * 教学详情页面
     */
    @RequestMapping(value = "/make/detail", method = RequestMethod.GET)
    public String makeDetail(@RequestParam("id") Integer id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        CookingClass cookingClass = cookingClassService.getClassById(id);
        if (cookingClass == null) {
            model.addAttribute("errorMsg", "教学课程不存在！");
            return "redirect:/make";
        }

        model.addAttribute("cookingClass", cookingClass);
        return "makeDetail";
    }
}