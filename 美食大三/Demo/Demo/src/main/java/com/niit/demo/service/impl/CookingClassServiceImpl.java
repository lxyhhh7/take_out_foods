package com.niit.demo.service.impl;

import com.niit.demo.mapper.CookingClassMapper;
import com.niit.demo.pojo.CookingClass;
import com.niit.demo.service.CookingClassService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class CookingClassServiceImpl implements CookingClassService {

    @Autowired
    private CookingClassMapper cookingClassMapper;

    @Override
    public List<CookingClass> getAllClasses() {
        return cookingClassMapper.findAll();
    }

    @Override
    public CookingClass getClassById(Integer id) {
        if (id == null) return null;
        return cookingClassMapper.findById(id);
    }

    @Override
    public List<CookingClass> searchClasses(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllClasses();
        }
        return cookingClassMapper.searchByKeyword("%" + keyword + "%");
    }

    @Override
    public List<CookingClass> getClassesByLevel(String level) {
        if (level == null || level.trim().isEmpty()) {
            return getAllClasses();
        }
        return cookingClassMapper.findByLevel(level);
    }
}