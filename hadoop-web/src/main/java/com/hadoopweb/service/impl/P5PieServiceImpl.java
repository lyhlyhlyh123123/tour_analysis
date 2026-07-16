package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5PieMapper;
import com.hadoopweb.pojo.entity.P5Pie;
import com.hadoopweb.service.P5PieService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5PieServiceImpl implements P5PieService {

    @Autowired
    private P5PieMapper p5PieMapper;

    @Override
    public List<P5Pie> find() {
        return p5PieMapper.find();
    }

}
