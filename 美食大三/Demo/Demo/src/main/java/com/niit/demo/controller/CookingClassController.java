package com.niit.demo.controller;

import com.niit.demo.pojo.CookingClass;
import com.niit.demo.service.CookingClassService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
public class CookingClassController {
    @Autowired
    private CookingClassService cookingClassService;

    /**
     * 烹饪课程搜索接口（支持 Ajax 调用）
     * @param keyword 搜索关键词
     * @return 课程列表（JSON 格式）
     */
    @GetMapping("/api/cookingClasses/search")
    public List<CookingClass> searchCookingClasses(
            @RequestParam(required = false) String keyword) {
        // 调用已实现的搜索方法
        return cookingClassService.searchClasses(keyword);
    }

    /**
     * 按难度筛选课程（扩展多条件搜索）
     */
    @GetMapping("/api/cookingClasses/level")
    public List<CookingClass> getClassesByLevel(
            @RequestParam(required = false) String level) {
        return cookingClassService.getClassesByLevel(level);
    }
}
