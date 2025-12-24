package com.niit.demo.mapper;

import com.niit.demo.pojo.Recipe;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface RecipeMapper {

    // 查询所有菜谱
    List<Recipe> findAll();

    // 根据ID查询菜谱
    Recipe findById(@Param("id") int id);

    // 根据关键词搜索菜谱
    List<Recipe> searchByKeyword(@Param("keyword") String keyword);

    // 根据分类ID查询菜谱
    List<Recipe> findByCategory(@Param("categoryId") int categoryId);

    // 查询热门菜谱（新增）
    List<Recipe> findPopular(@Param("limit") int limit);

    // 更新浏览数（新增）
    int updateViewCount(@Param("id") int id);

    // 分页查询
    List<Recipe> findByPage(@Param("offset") int offset, @Param("pageSize") int pageSize);

    // 统计总数
    int countAll();

    // 插入菜谱
    int insert(Recipe recipe);

    // 更新菜谱
    int update(Recipe recipe);

    // 删除菜谱
    int deleteById(@Param("id") int id);

    // 增加浏览数
    int incrementViewCount(@Param("id") int id);

    // 根据难度级别查询
    List<Recipe> findByDifficulty(@Param("difficulty") String difficulty);

    // 根据烹饪时间范围查询
    List<Recipe> findByCookingTimeRange(@Param("minTime") int minTime, @Param("maxTime") int maxTime);
}