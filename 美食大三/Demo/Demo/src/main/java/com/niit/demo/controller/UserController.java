package com.niit.demo.controller;

import com.niit.demo.pojo.User;
import com.niit.demo.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

/**
 * 用户控制器
 */
@Controller
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 个人详情页面
     */
    @RequestMapping(value = "/user/detail", method = RequestMethod.GET)
    public String userDetail(@RequestParam(value = "id", required = false) Integer id,
                            Model model,
                            HttpSession session) {
        // 检查是否已登录
        User sessionUser = (User) session.getAttribute("user");
        if (sessionUser == null) {
            return "redirect:/login";
        }

        // 如果传入了id，查询指定用户；否则显示当前登录用户
        Integer userId = (id != null) ? id : sessionUser.getId();
        User user = userService.getUserById(userId);
        
        if (user == null) {
            model.addAttribute("errorMsg", "用户不存在！");
            return "redirect:/index";
        }

        model.addAttribute("user", user);
        return "userDetail";
    }
}

