package com.niit.demo.controller;

import com.niit.demo.pojo.Product;
import com.niit.demo.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class ShoppingController {

    @Autowired
    private ProductService productService;

    @GetMapping("/shopping")
    public String shoppingPage(Model model, HttpSession session,
                               @RequestParam(required = false) String category,
                               @RequestParam(required = false) String keyword) {

        // 调试信息
        System.out.println("=== ShoppingController.shoppingPage() 被调用 ===");
        System.out.println("category参数: " + category);
        System.out.println("keyword参数: " + keyword);

        // 检查用户是否登录（根据您的需求调整）
        Object user = session.getAttribute("user");
        System.out.println("session中的user: " + user);

        if (user == null) {
            // 如果不需要登录验证，可以注释掉这行
            // return "redirect:/login";
        }

        // 根据参数获取商品列表
        List<Product> products;
        if (keyword != null && !keyword.trim().isEmpty()) {
            System.out.println("执行搜索，关键字: " + keyword);
            products = productService.searchProducts(keyword);
        } else if (category != null && !category.trim().isEmpty()) {
            System.out.println("按分类查询: " + category);
            products = productService.getProductsByCategory(category);
        } else {
            System.out.println("获取所有商品");
            products = productService.getAllProducts();
        }

        // 调试：打印商品信息
        if (products != null) {
            System.out.println("查询到的商品数量: " + products.size());
            for (Product p : products) {
                System.out.println("商品: ID=" + p.getId() +
                        ", Name=" + p.getName() +
                        ", Price=" + p.getPrice() +
                        ", Category=" + p.getCategory());
            }
        } else {
            System.out.println("products列表为null!");
        }

        // 将数据传递给视图
        model.addAttribute("productList", products);

        // 传递搜索参数，用于页面回显
        if (keyword != null) {
            model.addAttribute("searchKeyword", keyword);
        }
        if (category != null) {
            model.addAttribute("currentCategory", category);
        }

        return "shopping";
    }

    @GetMapping("/product/detail")
    public String productDetail(@RequestParam Integer id, Model model) {
        Product product = productService.getProductById(id);
        if (product == null) {
            return "redirect:/shopping";
        }
        model.addAttribute("product", product);
        return "product-detail";
    }
}