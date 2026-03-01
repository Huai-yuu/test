package com.qf.qd.controller;

import com.alibaba.fastjson.JSON;
import com.qf.qd.common.ResultMap;
import com.qf.qd.pojo.Room;
import com.qf.qd.pojo.Type;
import com.qf.qd.service.RoomService;
import com.qf.qd.service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/selectAllRoom")
public class RoomSelController extends HttpServlet {
    RoomService roomService = new RoomService();
    ResultMap resultMap = new ResultMap();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String currentPage = request.getParameter("currentPage");
            String pageSize = request.getParameter("pageSize");
            List<Room> list = roomService.selectAllType(currentPage,pageSize);
            long total = roomService.selectCountRoom();
            resultMap.setTotal(total);
            resultMap.setList(list);
            resultMap.setStatus(true);
        } catch (Exception e) {
            resultMap.setStatus(false);
            resultMap.setMessage(e.getMessage());
        }
        String json = JSON.toJSONString(resultMap);
        response.setCharacterEncoding("utf-8");
        //通过response响应流将json数据发送给前端
        response.getWriter().print(json);
    }
}
