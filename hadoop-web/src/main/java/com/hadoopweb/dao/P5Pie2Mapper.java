package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Pie2;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5Pie2Mapper {
    List<P5Pie2> find();
}
