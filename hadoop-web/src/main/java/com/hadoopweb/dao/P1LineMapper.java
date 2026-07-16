package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Line;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P1LineMapper {
    List<P1Line> find();
}
