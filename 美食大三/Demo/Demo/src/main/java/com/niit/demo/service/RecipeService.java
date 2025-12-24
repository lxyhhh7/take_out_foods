package com.niit.demo.service;

import com.niit.demo.pojo.Recipe;
import java.util.List;

public interface RecipeService {
    List<Recipe> getAllRecipes();
    Recipe getRecipeById(Integer id);
    List<Recipe> searchRecipes(String keyword);
    List<Recipe> getPopularRecipes(int limit);
    void increaseViewCount(Integer id);
}