package com.hadoopweb.controller.p2;

import com.hadoopweb.pojo.entity.P2Scatter;
import com.hadoopweb.service.impl.P2ScatterServiceImpl;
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
@RequestMapping("/p2_scatter")
public class P2ScatterController {
    @Autowired
    private P2ScatterServiceImpl p2ScatterServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Scatter> find() throws NotFoundException {
        DataVo<P2Scatter> result = new DataVo<P2Scatter>();
        List<P2Scatter> p2Scatters = p2ScatterServiceImpl.find();
        if (p2Scatters.size()>0) {
            result.success(p2Scatters);
        }else{
            result.fail(p2Scatters);
        }
        return result;
    }
}
