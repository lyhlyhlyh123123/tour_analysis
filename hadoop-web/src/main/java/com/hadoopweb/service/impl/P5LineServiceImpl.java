package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5LineMapper;
import com.hadoopweb.pojo.entity.P5Line;
import com.hadoopweb.service.P5LineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5LineServiceImpl implements P5LineService {

    @Autowired
    private P5LineMapper p5LineMapper;

    @Override
    public List<P5Line> find() {
        return p5LineMapper.find();
    }

}
