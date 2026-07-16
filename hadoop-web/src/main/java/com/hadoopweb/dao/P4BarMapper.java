package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Bar;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;
@Mapper
public interface P4BarMapper {
    List<P4Bar> find();
}
