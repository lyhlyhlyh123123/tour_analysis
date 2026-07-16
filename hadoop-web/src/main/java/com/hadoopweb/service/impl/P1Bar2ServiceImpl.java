package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P1Bar2Mapper;
import com.hadoopweb.pojo.entity.P1Bar2;
import com.hadoopweb.service.P1Bar2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P1Bar2ServiceImpl implements P1Bar2Service {

    @Autowired
    private P1Bar2Mapper p1Bar2Mapper;

    @Override
    public List<P1Bar2> find() {
        return p1Bar2Mapper.find();
    }

}
