package com.hadoopweb.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.hadoopweb.pojo.entity.P2Bar2;

import java.util.List;

public interface P2Bar2Service extends IService<P2Bar2> {

    List<P2Bar2> find();

}
