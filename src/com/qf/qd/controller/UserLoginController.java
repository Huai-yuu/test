package com.qf.qd.controller;

import com.alibaba.fastjson.JSON;
import com.qf.qd.common.ResultMap;
import com.qf.qd.pojo.User;
import com.qf.qd.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;

//注解配置路径
@WebServlet("/login")
public class UserLoginController extends HttpServlet {
    UserService userService = new UserService();
    ResultMap resultMap = new ResultMap();
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            User user = userService.login(username, password);
            //利用session缓存，记录user
            //获取session对象
            HttpSession session = request.getSession();
//            key-value
            session.setAttribute("user", user);
            session.setAttribute("name", user.getName());
            //响应给前端数据
            resultMap.setStatus(true);



        } catch (Exception e) {
            resultMap.setStatus(false);
            resultMap.setMessage("error");


        }
        //返回结果类发送给前端
        //通过response响应流发送给前端
        String json = JSON.toJSONString(resultMap);
        response.setCharacterEncoding("utf-8");//设置乱码，在获取响应流之前
        //将对象转换成json格式的字符串
        response.getWriter().print(json);
    }
}
