package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5Line2Mapper;
import com.hadoopweb.pojo.entity.P5Line2;
import com.hadoopweb.service.P5Line2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5Line2ServiceImpl implements P5Line2Service {

    @Autowired
    private P5Line2Mapper p5Line2Mapper;

    @Override
    public List<P5Line2> find() {
        return p5Line2Mapper.find();
    }

}
