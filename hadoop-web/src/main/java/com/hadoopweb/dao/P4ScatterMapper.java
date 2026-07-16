package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Scatter;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P4ScatterMapper {
    List<P4Scatter> find();
}
