package com.hadoopweb.dao;

import com.hadoopweb.pojo.entity.P4Wordcloud;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface P4WordcloudMapper {
    List<P4Wordcloud> find();
}
