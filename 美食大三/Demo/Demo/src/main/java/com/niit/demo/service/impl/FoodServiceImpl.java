package com.niit.demo.service.impl;

import com.niit.demo.mapper.FoodMapper;
import com.niit.demo.pojo.Food;
import com.niit.demo.service.FoodService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 食物服务实现类
 */
@Service
public class FoodServiceImpl implements FoodService {

    @Autowired
    private FoodMapper foodMapper;

    @Override
    public List<Food> getAllFoods() {
        return foodMapper.findAll();
    }

    @Override
    public Food getFoodById(Integer id) {
        if (id == null) {
            return null;
        }
        return foodMapper.findById(id);
    }

    @Override
    public List<Food> searchFoods(String keyword) {
        // 参数验证
        if (keyword == null || keyword.trim().isEmpty()) {
            // 如果关键词为空，返回所有食物
            return getAllFoods();
        }

        // 调用Mapper进行搜索，添加通配符
        return foodMapper.searchByKeyword("%" + keyword.trim() + "%");
    }

    @Override
    public List<Food> getPopularFoods(int limit) {
        // 参数验证
        if (limit <= 0) {
            limit = 10; // 默认值
        }

        return foodMapper.findPopular(limit);
    }
}