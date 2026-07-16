package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1BarMapper;
import com.hadoopweb.pojo.entity.P1Bar;
import com.hadoopweb.service.P1BarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1BarServiceImpl implements P1BarService {

    @Autowired
    private P1BarMapper p1BarMapper;

    @Override
    public List<P1Bar> find() {
        return p1BarMapper.find();
    }

}
