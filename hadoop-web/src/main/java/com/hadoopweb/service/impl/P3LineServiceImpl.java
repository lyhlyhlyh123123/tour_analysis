package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3LineMapper;
import com.hadoopweb.pojo.entity.P3Line;
import com.hadoopweb.service.P3LineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3LineServiceImpl implements P3LineService {

    @Autowired
    private P3LineMapper p3LineMapper;

    @Override
    public List<P3Line> find() {
        return p3LineMapper.find();
    }

}
