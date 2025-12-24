package com.niit.demo.service.impl;

import com.niit.demo.mapper.RecipeMapper;
import com.niit.demo.pojo.Recipe;
import com.niit.demo.service.RecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class RecipeServiceImpl implements RecipeService {

    @Autowired
    private RecipeMapper recipeMapper;

    @Override
    public List<Recipe> getAllRecipes() {
        return recipeMapper.findAll();
    }

    @Override
    public Recipe getRecipeById(Integer id) {
        return recipeMapper.findById(id);
    }

    @Override
    public List<Recipe> searchRecipes(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllRecipes();
        }
        return recipeMapper.searchByKeyword("%" + keyword + "%");
    }

    @Override
    public List<Recipe> getPopularRecipes(int limit) {
        return recipeMapper.findPopular(limit);
    }

    @Override
    public void increaseViewCount(Integer id) {
        recipeMapper.updateViewCount(id);
    }
}