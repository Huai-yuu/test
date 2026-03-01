package com.qf.qd.common;

import com.qf.qd.pojo.Type;

import java.util.ArrayList;
import java.util.List;

//返回结果类
public class ResultMap<T> {
    private boolean status;//标志 true成功，false失败
    private String message;//失败的原因
    private List<T> list = new ArrayList<>();
    private  long total;

    public List<T> getList() {
        return list;
    }

    public void setList(List<T> list) {
        this.list = list;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public void setTotal(long total) {
        this.total = total;
    }

    public long getTotal() {
        return total;
    }
}
