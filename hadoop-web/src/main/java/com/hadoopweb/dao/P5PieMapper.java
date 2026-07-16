package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Pie;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5PieMapper {
    List<P5Pie> find();
}
