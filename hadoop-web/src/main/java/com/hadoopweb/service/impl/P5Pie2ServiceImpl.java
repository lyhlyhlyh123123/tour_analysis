package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5Pie2Mapper;
import com.hadoopweb.pojo.entity.P5Pie2;
import com.hadoopweb.service.P5Pie2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5Pie2ServiceImpl implements P5Pie2Service {

    @Autowired
    private P5Pie2Mapper p5Pie2Mapper;

    @Override
    public List<P5Pie2> find() {
        return p5Pie2Mapper.find();
    }

}
