package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1MapMapper;
import com.hadoopweb.pojo.entity.P1Map;
import com.hadoopweb.service.P1MapService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1MapServiceImpl implements P1MapService {

    @Autowired
    private P1MapMapper p1MapMapper;

    @Override
    public List<P1Map> find() {
        return p1MapMapper.find();
    }

}
