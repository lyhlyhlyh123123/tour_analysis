package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2Bar2Mapper;
import com.hadoopweb.pojo.entity.P2Bar2;
import com.hadoopweb.service.P2Bar2Service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class P2Bar2ServiceImpl extends ServiceImpl<P2Bar2Mapper,P2Bar2> implements P2Bar2Service {

    @Autowired
    private P2Bar2Mapper p2Bar2Mapper;

    @Override
    public List<P2Bar2> find() {
        LambdaQueryWrapper<P2Bar2> lqw = new LambdaQueryWrapper<>();
        return p2Bar2Mapper.selectList(lqw);
    }

}
