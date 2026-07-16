package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P3Line;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P3LineMapper {
    List<P3Line> find();
}
