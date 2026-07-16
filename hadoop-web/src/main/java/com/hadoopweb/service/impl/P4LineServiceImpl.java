package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4LineMapper;
import com.hadoopweb.pojo.entity.P4Line;
import com.hadoopweb.service.P4LineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4LineServiceImpl implements P4LineService {

    @Autowired
    private P4LineMapper p4LineMapper;

    @Override
    public List<P4Line> find() {
        return p4LineMapper.find();
    }

}
