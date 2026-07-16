package com.hadoopweb.service.impl;

import com.hadoopweb.dao.P4WordcloudMapper;
import com.hadoopweb.pojo.entity.P4Wordcloud;
import com.hadoopweb.service.P4WordcloudService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
/**
    @author:宋抗非
    @version:1.0
**/
@Service
public class P4WordcloudServiceImpl implements P4WordcloudService {

    @Autowired
    private P4WordcloudMapper p4WordcloudMapper;

    @Override
    public List<P4Wordcloud> find() {
        return p4WordcloudMapper.find();
    }

}
