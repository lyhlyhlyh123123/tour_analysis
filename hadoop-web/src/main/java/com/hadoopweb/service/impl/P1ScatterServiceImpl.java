package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1ScatterMapper;
import com.hadoopweb.pojo.entity.P1Scatter;
import com.hadoopweb.service.P1ScatterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1ScatterServiceImpl implements P1ScatterService {

    @Autowired
    private P1ScatterMapper p1ScatterMapper;

    @Override
    public List<P1Scatter> find() {
        return p1ScatterMapper.find();
    }

}
