package com.hadoopweb.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.hadoopweb.pojo.entity.P2Line;

import java.util.List;
    /**
    @author:宋抗非
    @version:1.0
**/
public interface P2LineService extends IService<P2Line> {
    List<P2Line> find();
}
