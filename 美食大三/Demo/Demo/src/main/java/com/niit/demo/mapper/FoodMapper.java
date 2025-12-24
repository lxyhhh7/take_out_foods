package com.niit.demo.mapper;

import com.niit.demo.pojo.Food;
import java.util.List;

public interface FoodMapper {
    /**
     * 查询所有食物
     * @return 食物列表
     */
    List<Food> findAll();

    /**
     * 根据ID查询食物
     * @param id 食物ID
     * @return 食物对象
     */
    Food findById(Integer id);

    /**
     * 根据关键词搜索食物（新增）
     * @param keyword 关键词
     * @return 食物列表
     */
    List<Food> searchByKeyword(String keyword);

    /**
     * 获取热门食物（新增）
     * @param limit 数量限制
     * @return 食物列表
     */
    List<Food> findPopular(int limit);
}