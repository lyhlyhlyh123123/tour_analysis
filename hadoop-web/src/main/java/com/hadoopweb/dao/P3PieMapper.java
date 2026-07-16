package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P3Pie;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P3PieMapper {
    List<P3Pie> find();
}
