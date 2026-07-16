package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Line2;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P4Line2Mapper {
    List<P4Line2> find();
}
