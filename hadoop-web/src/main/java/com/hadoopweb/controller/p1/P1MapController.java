package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Map;
import com.hadoopweb.service.impl.P1MapServiceImpl;
import com.hadoopweb.utils.DataVo;
import org.apache.ibatis.javassist.NotFoundException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/p1_map")
public class P1MapController {
    @Autowired
    private P1MapServiceImpl p1MapServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Map> find() throws NotFoundException {
        DataVo<P1Map> result = new DataVo<P1Map>();
        List<P1Map> p1Maps = p1MapServiceImpl.find();
        if (p1Maps.size()>0) {
            result.success(p1Maps);
        }else{
            result.fail(p1Maps);
        }
        return result;
    }
}
