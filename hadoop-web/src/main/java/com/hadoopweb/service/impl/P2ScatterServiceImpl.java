package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2ScatterMapper;
import com.hadoopweb.pojo.entity.P2Scatter;
import com.hadoopweb.service.P2ScatterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.DecimalFormat;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class P2ScatterServiceImpl extends ServiceImpl<P2ScatterMapper,P2Scatter> implements P2ScatterService {

    @Autowired
    private P2ScatterMapper p2ScatterMapper;

    @Override
    public List<P2Scatter> find() {
        LambdaQueryWrapper<P2Scatter> lqw = new LambdaQueryWrapper<>();
        List<P2Scatter> p2Scatters = p2ScatterMapper.selectList(lqw);
        return p2Scatters;
    }

}
