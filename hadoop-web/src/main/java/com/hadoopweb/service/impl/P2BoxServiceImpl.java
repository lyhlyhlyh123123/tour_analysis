package com.hadoopweb.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hadoopweb.dao.P2BoxMapper;
import com.hadoopweb.pojo.entity.P2Box;
import com.hadoopweb.service.P2BoxService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class P2BoxServiceImpl extends ServiceImpl<P2BoxMapper,P2Box> implements P2BoxService {

    @Autowired
    private P2BoxMapper p2BoxMapper;

    @Override
    public List<P2Box> find() {
        LambdaQueryWrapper<P2Box> lqw = new LambdaQueryWrapper<>();
        return p2BoxMapper.selectList(lqw);
    }

}
