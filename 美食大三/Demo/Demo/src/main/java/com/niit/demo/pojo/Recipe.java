package com.niit.demo.pojo;

import java.util.Date;

public class Recipe {
    private Integer id;
    private String title;
    private String description;
    private String ingredients;  // 从数据库截图看到有这个字段
    private String steps;
    private Integer cookingTime;  // 对应数据库的cooking_time
    private String category;     // 分类
    private String difficulty;   // 难度
    private Integer prepTime;    // 准备时间
    private Integer servings;    // 份量
    private String imageUrl;     // 图片URL
    private Date createTime;     // 创建时间

    // 无参构造
    public Recipe() {}

    // 有参构造
    public Recipe(Integer id, String title, String description, String ingredients,
                  String steps, Integer cookingTime, String category, String difficulty,
                  Integer prepTime, Integer servings, String imageUrl, Date createTime) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.ingredients = ingredients;
        this.steps = steps;
        this.cookingTime = cookingTime;
        this.category = category;
        this.difficulty = difficulty;
        this.prepTime = prepTime;
        this.servings = servings;
        this.imageUrl = imageUrl;
        this.createTime = createTime;
    }

    // Getter和Setter方法
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    // 关键修复：添加ingredients的getter和setter
    public String getIngredients() { return ingredients; }
    public void setIngredients(String ingredients) { this.ingredients = ingredients; }

    public String getSteps() { return steps; }
    public void setSteps(String steps) { this.steps = steps; }

    public Integer getCookingTime() { return cookingTime; }
    public void setCookingTime(Integer cookingTime) { this.cookingTime = cookingTime; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDifficulty() { return difficulty; }
    public void setDifficulty(String difficulty) { this.difficulty = difficulty; }

    public Integer getPrepTime() { return prepTime; }
    public void setPrepTime(Integer prepTime) { this.prepTime = prepTime; }

    public Integer getServings() { return servings; }
    public void setServings(Integer servings) { this.servings = servings; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    @Override
    public String toString() {
        return "Recipe{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", description='" + description + '\'' +
                ", ingredients='" + ingredients + '\'' +
                ", steps='" + steps + '\'' +
                ", cookingTime=" + cookingTime +
                ", category='" + category + '\'' +
                ", difficulty='" + difficulty + '\'' +
                ", prepTime=" + prepTime +
                ", servings=" + servings +
                ", imageUrl='" + imageUrl + '\'' +
                ", createTime=" + createTime +
                '}';
    }
}