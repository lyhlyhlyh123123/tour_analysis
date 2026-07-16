package com.hadoopweb.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.hadoopweb.pojo.entity.P2Scatter;

import java.util.List;

public interface P2ScatterService extends IService<P2Scatter> {
    List<P2Scatter> find();
}
