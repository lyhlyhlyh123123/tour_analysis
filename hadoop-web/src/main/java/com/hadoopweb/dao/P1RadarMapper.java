package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Radar;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;


@Mapper
public interface P1RadarMapper {
    List<P1Radar> find();
}
