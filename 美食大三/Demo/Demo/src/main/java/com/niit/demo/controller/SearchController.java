package com.niit.demo.controller;

import com.niit.demo.pojo.CookingClass;
import com.niit.demo.pojo.Product;
import com.niit.demo.service.CookingClassService;
import com.niit.demo.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class SearchController {
    @Autowired
    private CookingClassService cookingClassService;
    @Autowired
    private ProductService productService; // 复用你现有 ProductMapper 的 searchByKeyword

    /**
     * 兼容原有同步提交 + 支持 Ajax 异步请求
     * @param keyword 搜索关键词
     * @param isAjax 是否为 Ajax 请求（前端传参）
     * @return 同步返回页面 / 异步返回 JSON
     */
    @GetMapping("/search")
    public Object search(
            @RequestParam("keyword") String keyword,
            @RequestParam(value = "isAjax", defaultValue = "false") boolean isAjax) {
        // 1. 调用你现有后端的搜索方法
        List<CookingClass> classList = cookingClassService.searchClasses(keyword);
        List<Product> productList = productService.searchProducts(keyword); // 复用 ProductMapper 的 searchByKeyword

        // 2. 如果是 Ajax 请求，返回 JSON 数据
        if (isAjax) {
            Map<String, Object> result = new HashMap<>();
            result.put("classes", classList);
            result.put("products", productList);
            result.put("keyword", keyword);
            return result; // Spring 会自动转为 JSON
        }

        // 3. 保留原有同步提交逻辑（兼容旧逻辑）
        // 这里是你原有同步提交的代码（比如跳转到搜索结果页）
        // 示例：
        // model.addAttribute("classes", classList);
        // model.addAttribute("products", productList);
        // return "searchResult"; // 你的原有搜索结果页面
        return "index"; // 临时占位，替换为你的实际页面
    }
}
