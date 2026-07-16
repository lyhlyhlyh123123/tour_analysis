package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2LineMapper;
import com.hadoopweb.pojo.entity.P2Line;
import com.hadoopweb.service.P2LineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class P2LineServiceImpl extends ServiceImpl<P2LineMapper,P2Line> implements P2LineService {

    @Autowired
    private P2LineMapper p2LineMapper;

    @Override
    public List<P2Line> find() {
        LambdaQueryWrapper<P2Line> lqw = new LambdaQueryWrapper<>();
        return p2LineMapper.selectList(lqw);
    }

}
