package com.qf.qd.pojo;

import com.alibaba.fastjson.annotation.JSONField;

import java.sql.Date;

public class Type {
    private String tid;
    @JSONField(format = "yyyy-MM-dd")
    private Date createdate;
    private String tname;

    public String getTid() {
        return tid;
    }

    public void setTid(String tid) {
        this.tid = tid;
    }

    public Date getCreatedate() {
        return createdate;
    }

    public void setCreatedate(Date createdate) {
        this.createdate = createdate;
    }

    public String getTname() {
        return tname;
    }

    public void setTname(String tname) {
        this.tname = tname;
    }

    public Type(String tid, Date createdate, String tname) {
        this.tid = tid;
        this.createdate = createdate;
        this.tname = tname;
    }

    public Type() {

    }
}
