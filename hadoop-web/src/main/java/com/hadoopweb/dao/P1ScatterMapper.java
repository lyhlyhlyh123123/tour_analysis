package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Scatter;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;


@Mapper
public interface P1ScatterMapper {
    List<P1Scatter> find();
}
