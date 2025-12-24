package com.niit.demo.controller;

import com.niit.demo.pojo.User;
import com.niit.demo.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

/**
 * 登录控制器
 */
@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    /**
     * 跳转到登录页面
     */
    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public String loginPage() {
        return "login";
    }

    /**
     * 处理登录请求
     * todo 控制层用于接受参数，并且调用service层逻辑处理方法，然后返回数据
     */
    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String login(@RequestParam("username") String username,
                       @RequestParam("password") String password,
                       HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            // 登录成功，将用户信息存入session
            session.setAttribute("user", user);
            //todo 重定向到index请求，并不是直接跳转到index.jsp界面啊！
            return "redirect:/index";
        } else {
            // 登录失败，返回登录页面并显示错误信息
            session.setAttribute("errorMsg", "用户名或密码错误！");
            return "redirect:/login";
        }
    }

    /**
     * 退出登录
     */
    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}

