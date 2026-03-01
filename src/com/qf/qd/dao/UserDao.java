package com.qf.qd.dao;

import com.qf.qd.common.JdbcBase;
import com.qf.qd.pojo.User;

import java.sql.ResultSet;
import java.sql.SQLException;

//dao层:数据访问层
public class UserDao {
    public User login(String username,String password) throws SQLException {
        User user = null;
        String  sql = "select * from user where username=? and password=?";
        Object[] obj = {username,password};
        ResultSet rs = JdbcBase.querySql(sql,obj);
        //解析结果集
        if(rs.next()){
           user =new User(rs.getString(1),rs.getString(2),rs.getString(3),
                    rs.getString(4),rs.getString(5),rs.getInt(6));
        }
        return user;


    }

}
