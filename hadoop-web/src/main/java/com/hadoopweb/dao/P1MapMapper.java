package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Map;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P1MapMapper {
    List<P1Map> find();
}
