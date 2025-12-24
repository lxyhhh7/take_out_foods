package com.niit.demo.service.impl;

import com.niit.demo.mapper.ProductMapper;
import com.niit.demo.pojo.Product;
import com.niit.demo.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductMapper productMapper;

    @Override
    public List<Product> getAllProducts() {
        List<Product> products = productMapper.findAll();
        System.out.println("ProductService: 查询到 " + (products != null ? products.size() : 0) + " 个商品");
        return products;
    }

    @Override
    public List<Product> getProductsByCategory(String category) {
        if (category == null || category.trim().isEmpty()) {
            return getAllProducts();
        }
        return productMapper.findByCategory(category);
    }

    @Override
    public List<Product> searchProducts(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllProducts();
        }
        return productMapper.searchByKeyword(keyword.trim());
    }

    @Override
    public Product getProductById(Integer id) {
        // 这里需要添加根据ID查询的方法
        List<Product> allProducts = getAllProducts();
        for (Product product : allProducts) {
            if (product.getId().equals(id)) {
                return product;
            }
        }
        return null;
    }

    @Override
    @Transactional
    public void addProduct(Product product) {
        // 实现添加逻辑
    }

    @Override
    @Transactional
    public void updateProduct(Product product) {
        // 实现更新逻辑
    }

    @Override
    @Transactional
    public void deleteProduct(Integer id) {
        // 实现删除逻辑
    }
}