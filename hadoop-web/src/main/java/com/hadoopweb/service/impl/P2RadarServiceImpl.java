package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2RadarMapper;
import com.hadoopweb.pojo.entity.P2Radar;
import com.hadoopweb.service.P2RadarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class P2RadarServiceImpl extends ServiceImpl<P2RadarMapper,P2Radar> implements P2RadarService {

    @Autowired
    private P2RadarMapper p2RadarMapper;

    @Override
    public List<P2Radar> find() {
        LambdaQueryWrapper<P2Radar> lqw = new LambdaQueryWrapper<>();
        return p2RadarMapper.selectList(lqw);
    }

}
