package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4ScatterMapper;
import com.hadoopweb.pojo.entity.P4Scatter;
import com.hadoopweb.service.P4ScatterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4ScatterServiceImpl implements P4ScatterService {

    @Autowired
    private P4ScatterMapper p4ScatterMapper;

    @Override
    public List<P4Scatter> find() {
        return p4ScatterMapper.find();
    }

}
