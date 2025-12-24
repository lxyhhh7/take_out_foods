package com.niit.demo.controller;

import com.niit.demo.pojo.Recipe;
import com.niit.demo.pojo.User;
import com.niit.demo.service.RecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class RecipesController {

    @Autowired
    private RecipeService recipeService;

    @RequestMapping(value = "/recipes", method = RequestMethod.GET)
    public String recipesPage(@RequestParam(value = "keyword", required = false) String keyword,
                              @RequestParam(value = "category", required = false) Integer category,
                              Model model, HttpSession session) {
        // 检查登录
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        List<Recipe> recipes;
        if (keyword != null && !keyword.trim().isEmpty()) {
            recipes = recipeService.searchRecipes(keyword);
            model.addAttribute("keyword", keyword);
        } else {
            recipes = recipeService.getAllRecipes();
        }

        model.addAttribute("recipes", recipes);
        return "recipes";
    }

    @RequestMapping(value = "/recipe/detail", method = RequestMethod.GET)
    public String recipeDetail(@RequestParam("id") Integer id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        Recipe recipe = recipeService.getRecipeById(id);
        if (recipe == null) {
            model.addAttribute("errorMsg", "菜谱不存在！");
            return "redirect:/recipes";
        }

        // 增加浏览数
        recipeService.increaseViewCount(id);
        model.addAttribute("recipe", recipe);
        return "recipeDetail";
    }
}