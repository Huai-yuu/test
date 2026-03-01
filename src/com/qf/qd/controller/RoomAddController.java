package com.qf.qd.controller;

import com.alibaba.fastjson.JSON;


import com.qf.qd.common.FileUploadUtil;
import com.qf.qd.common.ResultMap;
import com.qf.qd.service.RoomService;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/room")
public class RoomAddController extends HttpServlet {
    ResultMap resultMap = new ResultMap();
    RoomService roomService = new RoomService();
    FileUploadUtil fileUploadUtil = new FileUploadUtil();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            System.out.println("进来了");
            //获取文件的上传地址：idea与eclipse区别
            //idea:tomcat地址\out\image
            //eclipse：tomcat地址/webapps/out/image
            String uploadPath = getServletContext().getRealPath("/") + "image";
            //配置upload对象的上传参数
            ServletFileUpload upload = fileUploadUtil.uploadConfig(uploadPath);

            List<FileItem> fromItems = upload.parseRequest(req);
            Map<String,String> map = fileUploadUtil.formDetail(fromItems,uploadPath);

            String roomJson = map.get("roomJson");
            String image = map.get("simage");
            System.out.println("1"+image);
            roomService.addRoom(roomJson,image);
        } catch (Exception e) {
            resultMap.setStatus(false);
            resultMap.setMessage(e.getMessage());
        }
        //将对象转换为json字符串
        String json = JSON.toJSONString(resultMap);
        //设置编码格式
        resp.setCharacterEncoding("utf-8");
        resp.getWriter().print(json);
    }
}
