package com.qf.qd.service;

import com.qf.qd.dao.UserDao;
import com.qf.qd.pojo.User;

import java.sql.SQLException;

//业务逻辑层
public class UserService {
    UserDao userDao = new UserDao();


    public User login(String username,String password) throws SQLException {
        User user = userDao.login(username,password);
        if (user==null){
            throw new RuntimeException("账号或者密码输入有误");

        }
        return user;

    }


}
