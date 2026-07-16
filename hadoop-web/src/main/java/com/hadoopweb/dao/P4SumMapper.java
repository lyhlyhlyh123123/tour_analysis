package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Sum;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P4SumMapper {
    List<P4Sum> find();
}
