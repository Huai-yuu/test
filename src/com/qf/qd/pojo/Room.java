package com.qf.qd.pojo;

import com.alibaba.fastjson.annotation.JSONField;

import java.sql.Date;

public class Room {
    private String rid;
    @JSONField(format = "yyyy-MM-dd")
    private String rname;
    private String image;
    private Double price;
    private Date date;
    private String tid;
    private String tname;

    public String getRid() {
        return rid;
    }

    public void setRid(String rid) {
        this.rid = rid;
    }

    public String getRname() {
        return rname;
    }

    public void setRname(String rname) {
        this.rname = rname;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    public String getTid() {
        return tid;
    }

    public void setTid(String tid) {
        this.tid = tid;
    }

    public String getTname() {
        return tname;
    }

    public void setTname(String tname) {
        this.tname = tname;
    }

    public Room(String rid, String rname, String image, Double price, Date date, String tid, String tname) {
        this.rid = rid;
        this.rname = rname;
        this.image = image;
        this.price = price;
        this.date = date;
        this.tid = tid;
        this.tname = tname;
    }
}
