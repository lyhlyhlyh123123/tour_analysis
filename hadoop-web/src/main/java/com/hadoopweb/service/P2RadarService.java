package com.hadoopweb.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.hadoopweb.pojo.entity.P2Radar;

import java.util.List;

public interface P2RadarService extends IService<P2Radar> {


    List<P2Radar> find();

}
