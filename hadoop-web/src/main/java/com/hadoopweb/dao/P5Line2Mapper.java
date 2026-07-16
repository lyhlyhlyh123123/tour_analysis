package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Line2;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5Line2Mapper {
    List<P5Line2> find();
}
