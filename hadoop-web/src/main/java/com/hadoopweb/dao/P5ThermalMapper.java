package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P5Thermal;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P5ThermalMapper {
    List<P5Thermal> find();
}
