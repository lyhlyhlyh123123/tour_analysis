package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2BarMapper;
import com.hadoopweb.pojo.entity.P2Bar;
import com.hadoopweb.service.P2BarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * @author:宋抗非
 * @version:1.0
 **/
@Service
public class P2BarServiceImpl extends ServiceImpl<P2BarMapper,P2Bar> implements P2BarService {
    @Autowired
    private P2BarMapper p2BarMapper;

    @Override
    public List<P2Bar> find() {
        LambdaQueryWrapper<P2Bar> lqw = new LambdaQueryWrapper<>();
        return p2BarMapper.selectList(lqw);
    }
}
