package com.qf.qd.dao;

import com.qf.qd.common.JdbcBase;
import com.qf.qd.pojo.Room;
import com.qf.qd.pojo.Type;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RoomDao {
    public List<Room> selectAllRoom(int currentPage, int pageSize) throws SQLException {
        String sql = "select r.*,t.tname from room r,type t where r.tid=t.tid limit ?,?";
        Object[] obj = {currentPage, pageSize};
        List<Room> list = new ArrayList<>();
        ResultSet rs = JdbcBase.querySql(sql, obj);
        while (rs.next()) {
            Room room = new Room(rs.getString(1), rs.getString(2),
                    rs.getString(3), rs.getDouble(4),
                    rs.getDate(5), rs.getString(6),
                    rs.getString(7)
            );
            list.add(room);
        }
        return list;
    }

    public long selectCountRoom() throws SQLException {
        String sql = "select count(*) from room r,type t where r.tid=t.tid";
        Object[] obj={};
        long total = 0;
        ResultSet rs = JdbcBase.querySql(sql,obj);
        if(rs.next()){
            total = rs.getInt(1);
        }
        return total;
    }
}
