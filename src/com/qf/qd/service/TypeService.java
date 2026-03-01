package com.qf.qd.service;

import com.qf.qd.dao.TypeDao;
import com.qf.qd.pojo.Type;

import java.sql.Date;
import java.sql.SQLException;
import java.util.List;
import java.util.UUID;

public class TypeService {
    TypeDao typeDao = new TypeDao();

    public List<Type> selectAllType() throws SQLException {
        return typeDao.selectAllType();
    }

    public int delType(String tid) {
        int num = typeDao.delType(tid);
        if (num == 0) {
            throw new RuntimeException("类别删除失败，请联系管理员！");
        }
        return num;
    }

    public int addType(String tname) {
        //生成随机字符串，不重复的
        String tid = UUID.randomUUID().toString();
        //日期
        //yyyy-MM-dd  ---- java.sql.Date
        //yyyy-MM-dd HH-mm-ss  --- java.util.Date
//        new Date(long类型的时间差)
//        .getTime()返回一个毫秒数  今天-1970-1-1的毫秒数
        Date date = new Date(new java.util.Date().getTime());
        int num = typeDao.addType(tid, tname, date);

        if (num == 0) {
            throw new RuntimeException("类别添加失败，请联系管理员！");
        }
        return num;
    }

    public int editType(String tid,String tname){
        Date date = new Date(new java.util.Date().getTime());
        int num = typeDao.editType(tid, tname, date);
        if (num == 0) {
            throw new RuntimeException("类别编辑失败，请联系管理员！");
        }
        return num;
    }
}
