package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P3Bar2;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P3Bar2Mapper {
    List<P3Bar2> find();
}
