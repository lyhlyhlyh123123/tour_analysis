package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Line;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P4LineMapper {
    List<P4Line> find();
}
