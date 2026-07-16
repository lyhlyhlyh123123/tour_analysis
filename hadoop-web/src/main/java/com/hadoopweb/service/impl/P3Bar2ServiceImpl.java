package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P3Bar2Mapper;
import com.hadoopweb.pojo.entity.P3Bar2;
import com.hadoopweb.service.P3Bar2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P3Bar2ServiceImpl implements P3Bar2Service {

    @Autowired
    private P3Bar2Mapper p3Bar2Mapper;

    @Override
    public List<P3Bar2> find() {
        return p3Bar2Mapper.find();
    }

}
