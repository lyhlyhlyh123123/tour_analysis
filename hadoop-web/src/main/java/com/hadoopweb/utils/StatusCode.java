package com.hadoopweb.utils;

import com.alibaba.fastjson.JSONObject;

public enum StatusCode {
    //枚举常量，多个枚举常量之间使用“,”进行连接
    SUCCESS(0,"success"),
    FAIL(1,"fail");

    //定义属性
    private int code;//状态码
    private String message;//描述信息

    //构造函数
    StatusCode() {
    }

    StatusCode(int code, String message) {
        this.code = code;
        this.message = message;
    }

    //Getter、Setter
    public int getCode() {
        return code;
    }

    public void setCode(int code) {
        this.code = code;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    //toString，把枚举类型转化为JSON格式对象
    @Override
    public String toString() {
        JSONObject object = new JSONObject();
        object.put("status",code);
        object.put("msg",message);
        return object.toString();
    }
}
