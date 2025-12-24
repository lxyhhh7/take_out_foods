package com.niit.demo.mapper;

import com.niit.demo.pojo.Product;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ProductMapper {

    // 查询所有商品
    List<Product> findAll();

    // 根据ID查询商品
    Product findById(@Param("id") int id);

    // 根据关键词搜索商品
    List<Product> searchByKeyword(@Param("keyword") String keyword);

    // 查询热销商品
    List<Product> findHotProducts(@Param("limit") int limit);

    // 根据分类查询商品
    List<Product> findByCategory(@Param("category") String category);

    // 分页查询
    List<Product> findByPage(@Param("offset") int offset, @Param("pageSize") int pageSize);

    // 统计总数
    int countAll();

    // 插入商品
    int insert(Product product);

    // 更新商品
    int update(Product product);

    // 删除商品
    int deleteById(@Param("id") int id);

    // 更新库存
    int updateStock(@Param("id") int id, @Param("quantity") int quantity);

    // 更新销量
    int updateSalesCount(@Param("id") int id, @Param("quantity") int quantity);
}