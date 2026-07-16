package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Bar2;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5Bar2Mapper {
    List<P5Bar2> find();
}
