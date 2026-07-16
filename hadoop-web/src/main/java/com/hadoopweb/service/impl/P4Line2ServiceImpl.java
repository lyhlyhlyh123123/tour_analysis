package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4Line2Mapper;
import com.hadoopweb.pojo.entity.P4Line2;
import com.hadoopweb.service.P4Line2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4Line2ServiceImpl implements P4Line2Service {

    @Autowired
    private P4Line2Mapper p4Line2Mapper;

    @Override
    public List<P4Line2> find() {
        return p4Line2Mapper.find();
    }

}
