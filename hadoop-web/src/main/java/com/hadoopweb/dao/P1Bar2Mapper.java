package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P1Bar2;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P1Bar2Mapper {
    List<P1Bar2> find();
}
