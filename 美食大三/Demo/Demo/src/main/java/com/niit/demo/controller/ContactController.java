package com.niit.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import javax.servlet.http.HttpSession;

@Controller
public class ContactController {

    /**
     * 关于我们页面
     */
    @RequestMapping(value = "/contact", method = RequestMethod.GET)
    public String contactPage(HttpSession session) {
        // 检查登录状态
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        return "contact";
    }

    /**
     * 处理联系我们表单提交
     */
    @RequestMapping(value = "/contact/submit", method = RequestMethod.POST)
    public String submitContactForm(HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        // 这里可以添加邮件发送或数据库存储逻辑
        // 暂时重定向回关于我们页面并显示成功消息
        return "redirect:/contact?success=true";
    }
}