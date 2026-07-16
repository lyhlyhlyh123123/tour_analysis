package com.hadoopweb.utils;

import java.util.List;


public class DataVo<T> {
    private Integer code;
    private String msg;
    private Integer count;
    private List<T> data;

    public Integer getCode() {
        return code;
    }

    public void setCode(Integer code) {
        this.code = code;
    }

    public String getMsg() {
        return msg;
    }

    public void setMsg(String msg) {
        this.msg = msg;
    }

    public Integer getCount() {
        return count;
    }

    public void setCount(Integer count) {
        this.count = count;
    }

    public List<T> getData() {
        return data;
    }

    public void setData(List<T> data) {
        this.data = data;
    }

    public void success(List<T> data) {
        this.code = 0;
        this.msg = "success";
        this.count = data.size();
        this.data = data;
    }
    public void fail(List<T> data) {
        this.code = 1;
        this.msg = "fail";
        this.count = data.size();
        this.data = data;
    }
}