package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Bar;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;


@Mapper
public interface P1BarMapper {
    List<P1Bar> find();
}
