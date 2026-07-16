package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4SumMapper;
import com.hadoopweb.pojo.entity.P4Sum;
import com.hadoopweb.service.P4SumService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4SumServiceImpl implements P4SumService {

    @Autowired
    private P4SumMapper p4SumMapper;

    @Override
    public List<P4Sum> find() {
        return p4SumMapper.find();
    }

}
