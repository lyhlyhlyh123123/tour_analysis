package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5Bar2Mapper;
import com.hadoopweb.pojo.entity.P5Bar2;
import com.hadoopweb.service.P5Bar2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5Bar2ServiceImpl implements P5Bar2Service {

    @Autowired
    private P5Bar2Mapper p5Bar2Mapper;

    @Override
    public List<P5Bar2> find() {
        return p5Bar2Mapper.find();
    }

}
