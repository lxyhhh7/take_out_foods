package com.niit.demo.service.impl;

import com.niit.demo.mapper.BookMapper;
import com.niit.demo.pojo.Book;
import com.niit.demo.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 图书服务实现类
 */
@Service
public class BookServiceImpl implements BookService {

    @Autowired
    private BookMapper bookMapper;

    @Override
    public List<Book> getAllBooks() {
        return bookMapper.findAll();
    }

    @Override
    public Book getBookById(Integer id) {
        if (id == null) {
            return null;
        }
        return bookMapper.findById(id);
    }
}

