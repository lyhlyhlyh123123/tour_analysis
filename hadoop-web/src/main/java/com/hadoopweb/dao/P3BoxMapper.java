package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P3Box;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;


@Mapper
public interface P3BoxMapper {
    List<P3Box> find();
}
