package com.qf.qd.service;

import com.qf.qd.dao.RoomDao;
import com.qf.qd.pojo.Room;
import com.qf.qd.pojo.Type;

import java.sql.SQLException;
import java.util.List;

public class RoomService {
    RoomDao roomDao = new RoomDao();
    public List<Room> selectAllType(String currentPageStr,String pageSizeStr) throws SQLException {
        int currentPage = Integer.parseInt(currentPageStr);//当前的页码数
        int pageSize= Integer.parseInt(pageSizeStr);//一页显示多少条
        currentPage = (currentPage -1)*pageSize;
        /*

        前端：currentPage 1  2  3
              pageSize：5  5  5
           利用公式：
           currentPage = （currentPage -1）*pageSize
        *limit 起始下标，查询的条数
        * limit 0,5 1-5条
        * limit 5,5 6-10条
        *
        * */


        return roomDao.selectAllRoom(currentPage,pageSize);
    }

    public long selectCountRoom() throws SQLException {
        return roomDao.selectCountRoom();
    }

    public void addRoom(String roomJson, String image) {
        
    }
}
