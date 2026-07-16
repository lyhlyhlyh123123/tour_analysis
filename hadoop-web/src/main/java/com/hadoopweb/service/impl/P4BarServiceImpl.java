package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4BarMapper;
import com.hadoopweb.pojo.entity.P4Bar;
import com.hadoopweb.service.P4BarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4BarServiceImpl implements P4BarService {

    @Autowired
    private P4BarMapper p4BarMapper;

    @Override
    public List<P4Bar> find() {
        return p4BarMapper.find();
    }

}
