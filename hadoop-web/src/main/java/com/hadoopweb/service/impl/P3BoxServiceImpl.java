package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3BoxMapper;
import com.hadoopweb.pojo.entity.P3Box;
import com.hadoopweb.service.P3BoxService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3BoxServiceImpl implements P3BoxService {

    @Autowired
    private P3BoxMapper p3BoxMapper;

    @Override
    public List<P3Box> find() {
        return p3BoxMapper.find();
    }

}
