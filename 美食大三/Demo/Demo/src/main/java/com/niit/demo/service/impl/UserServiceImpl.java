package com.niit.demo.service.impl;

import com.niit.demo.mapper.UserMapper;
import com.niit.demo.pojo.User;
import com.niit.demo.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * 用户服务实现类
 */
@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    /**
     * todo service层用于数据处理，以及调用dao层进行数据库的操作
     * @param username 用户名
     * @param password 密码
     * @return
     */
    @Override
    public User login(String username, String password) {
        //trim()是用于去除字符串两端的空格 ，比如"  hello  "-》"hello"
        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            return null;
        }
        return userMapper.findByUsernameAndPassword(username, password);
    }

    @Override
    public User getUserById(Integer id) {
        if (id == null) {
            return null;
        }
        return userMapper.findById(id);
    }
}

