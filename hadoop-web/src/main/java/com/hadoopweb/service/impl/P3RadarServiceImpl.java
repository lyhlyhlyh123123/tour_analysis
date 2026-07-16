package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3RadarMapper;
import com.hadoopweb.pojo.entity.P3Radar;
import com.hadoopweb.service.P3RadarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3RadarServiceImpl implements P3RadarService {

    @Autowired
    private P3RadarMapper p3RadarMapper;

    @Override
    public List<P3Radar> find() {
        return p3RadarMapper.find();
    }

}
