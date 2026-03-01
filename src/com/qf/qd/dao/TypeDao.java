package com.qf.qd.dao;

import com.qf.qd.common.JdbcBase;
import com.qf.qd.pojo.Type;

import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TypeDao {
    //查询所有客房类型
    public List<Type> selectAllType() throws SQLException {
        String sql = "select * from type";
        Object[] obj = {};
        List<Type> list = new ArrayList<>();
        ResultSet rs = JdbcBase.querySql(sql, obj);
        while (rs.next()) {
            Type type = new Type(rs.getString(1), rs.getDate(2), rs.getString(3));
            list.add(type);
        }
        return list;
    }


    //删除客房类型
    public int delType(String tid) {
        String sql = "delete from type where tid = ?";
        Object[] obj = {tid};
        int num = JdbcBase.updateSql(sql, obj);
        JdbcBase.close();
        return num;
    }

    //新增客房类型
    public int addType(String tid, String tname, Date createdate) {
        String sql = "insert into type(tid,createdate,tname) values(?,?,?)";
        Object[] obj = {tid, createdate, tname};
        int num = JdbcBase.updateSql(sql, obj);
        JdbcBase.close();
        return num;
    }

    //修改客房类型
    public int editType(String tid, String tname, Date createdate) {
        String sql = "update type set createdate= ?,tname=? where tid =?";
        Object[] obj = {createdate, tname, tid};
        int num = JdbcBase.updateSql(sql, obj);
        return num;
    }
}
