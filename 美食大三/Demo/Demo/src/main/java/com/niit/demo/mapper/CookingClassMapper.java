package com.niit.demo.mapper;

import com.niit.demo.pojo.CookingClass;
import java.util.List;

public interface CookingClassMapper {
    List<CookingClass> findAll();
    CookingClass findById(Integer id);
    List<CookingClass> findByLevel(String level);
    List<CookingClass> searchByKeyword(String keyword);
}