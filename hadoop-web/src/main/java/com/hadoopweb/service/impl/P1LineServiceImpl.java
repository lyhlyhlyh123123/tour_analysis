package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1LineMapper;
import com.hadoopweb.pojo.entity.P1Line;
import com.hadoopweb.service.P1LineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1LineServiceImpl implements P1LineService {

    @Autowired
    private P1LineMapper p1LineMapper;

    @Override
    public List<P1Line> find() {
        return p1LineMapper.find();
    }

}
