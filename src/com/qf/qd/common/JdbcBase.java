package com.qf.qd.common;

import java.sql.*;

public class JdbcBase {
    static Connection conn = null;//连接对象
    static ResultSet rs = null;//返回结果集对象

    //1，加载驱动
    static {
        //jar包
        //5.* com.mysql.jdbc.Driver
        //8.* com.mysql.cj.jdbc.Driver
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    //2.建立连接
    public static  Connection getConn(){
        //getConnection(路径，账号，密码)
        try {
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel?serverTimezone=UTC","root","123456");
            System.out.println("success");
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        }
        return  conn;
    }

    public static void main(String[] args){
        getConn();
    }

    //3.封装增删改sql语句
    public static int updateSql(String sql,Object[] obj){
        int num=0;
        try {
        //获取连接对象
        conn = getConn();
        //利用连接对象创建，执行sql窗口
            PreparedStatement pstm = conn.prepareStatement(sql);
        //判断sql语句是否需要参数，进需要判断obj数组即可
            if(obj!=null){
                for (int i =0;i<obj.length;i++){
                    pstm.setObject(i+1,obj[i]);
                }
            }
            //执行sql语句
            //返回受影响的行数
            num = pstm.executeUpdate();//executeUpdate()做增删改的方法，查询：executeQuery()
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        }
        return num ;
    }

    public static  ResultSet querySql(String sql,Object[] obj){

        try {
        conn = getConn();
        PreparedStatement pstm = conn.prepareStatement(sql);
        if(obj!=null){
            for (int i =0;i<obj.length;i++){
                pstm.setObject(i+1,obj[i]);
            }
        }
        //执行sql语句
            rs = pstm.executeQuery();
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        }
        //返回受影响的行数
        return rs;

    }

    //关闭流
    public static void close(){
        //先打开的后关闭
        try {
            rs.close();
            conn.close();
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        }


    }


}

