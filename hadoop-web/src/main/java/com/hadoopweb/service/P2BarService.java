package com.hadoopweb.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.hadoopweb.pojo.entity.P2Bar;

import java.util.List;

/**
 * @author:宋抗非
 * @version:1.0
 **/
public interface P2BarService extends IService<P2Bar> {
    List<P2Bar> find();
}
