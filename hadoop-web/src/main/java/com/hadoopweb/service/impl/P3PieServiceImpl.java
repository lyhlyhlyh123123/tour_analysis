package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3PieMapper;
import com.hadoopweb.pojo.entity.P3Pie;
import com.hadoopweb.service.P3PieService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3PieServiceImpl implements P3PieService {

    @Autowired
    private P3PieMapper p3PieMapper;

    @Override
    public List<P3Pie> find() {
        return p3PieMapper.find();
    }

}
