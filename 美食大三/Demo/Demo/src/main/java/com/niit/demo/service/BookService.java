package com.niit.demo.service;

import com.niit.demo.pojo.Book;
import java.util.List;

/**
 * 图书服务接口
 */
public interface BookService {
    /**
     * 查询所有图书
     * @return 图书列表
     */
    List<Book> getAllBooks();

    /**
     * 根据ID查询图书
     * @param id 图书ID
     * @return 图书对象
     */
    Book getBookById(Integer id);
}

