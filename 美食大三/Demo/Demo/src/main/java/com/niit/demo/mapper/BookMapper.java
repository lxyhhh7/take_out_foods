package com.niit.demo.mapper;

import com.niit.demo.pojo.Book;
import java.util.List;

/**
 * 图书Mapper接口
 */
public interface BookMapper {
    /**
     * 查询所有图书
     * @return 图书列表
     */
    List<Book> findAll();

    /**
     * 根据ID查询图书
     * @param id 图书ID
     * @return 图书对象
     */
    Book findById(Integer id);
}

