package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3BarMapper;
import com.hadoopweb.pojo.entity.P3Bar;
import com.hadoopweb.service.P3BarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3BarServiceImpl implements P3BarService {

    @Autowired
    private P3BarMapper p3BarMapper;

    @Override
    public List<P3Bar> find() {
        return p3BarMapper.find();
    }

}
