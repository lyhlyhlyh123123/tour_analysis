package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P3Radar;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P3RadarMapper {
    List<P3Radar> find();
}
