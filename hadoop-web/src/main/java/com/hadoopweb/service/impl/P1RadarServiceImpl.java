package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1RadarMapper;
import com.hadoopweb.pojo.entity.P1Radar;
import com.hadoopweb.service.P1RadarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1RadarServiceImpl implements P1RadarService {

    @Autowired
    private P1RadarMapper p1RadarMapper;

    @Override
    public List<P1Radar> find() {
        return p1RadarMapper.find();
    }

}
