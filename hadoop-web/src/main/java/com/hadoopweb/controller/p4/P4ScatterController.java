package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Scatter;
import com.hadoopweb.service.impl.P4ScatterServiceImpl;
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
@RequestMapping("/p4_scatter")
public class P4ScatterController {
    @Autowired
    private P4ScatterServiceImpl p4ScatterServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Scatter> find() throws NotFoundException {
        DataVo<P4Scatter> result = new DataVo<P4Scatter>();
        List<P4Scatter> p4Scatters = p4ScatterServiceImpl.find();
        if (p4Scatters.size()>0) {
            result.success(p4Scatters);
        }else{
            result.fail(p4Scatters);
        }
        return result;
    }
}
