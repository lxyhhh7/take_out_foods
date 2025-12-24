package com.niit.demo.service;

import com.niit.demo.pojo.CookingClass;
import java.util.List;

public interface CookingClassService {
    List<CookingClass> getAllClasses();
    CookingClass getClassById(Integer id);
    List<CookingClass> searchClasses(String keyword);
    List<CookingClass> getClassesByLevel(String level);
}