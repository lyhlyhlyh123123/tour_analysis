package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Bar;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5BarMapper {
    List<P5Bar> find();
}
