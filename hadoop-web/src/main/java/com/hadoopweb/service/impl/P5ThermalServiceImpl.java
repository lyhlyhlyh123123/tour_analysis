package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P5ThermalMapper;
import com.hadoopweb.pojo.entity.P5Thermal;
import com.hadoopweb.service.P5ThermalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P5ThermalServiceImpl implements P5ThermalService {

    @Autowired
    private P5ThermalMapper p5ThermalMapper;

    @Override
    public List<P5Thermal> find() {
        return p5ThermalMapper.find();
    }

}
