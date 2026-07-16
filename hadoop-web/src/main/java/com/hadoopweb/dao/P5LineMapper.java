package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Line;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5LineMapper {
    List<P5Line> find();
}
