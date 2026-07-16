package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5BarMapper;
import com.hadoopweb.pojo.entity.P5Bar;
import com.hadoopweb.service.P5BarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5BarServiceImpl implements P5BarService {

    @Autowired
    private P5BarMapper p5BarMapper;

    @Override
    public List<P5Bar> find() {
        return p5BarMapper.find();
    }

}
