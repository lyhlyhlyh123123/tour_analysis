package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Scatter;
import com.hadoopweb.service.impl.P1ScatterServiceImpl;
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
@RequestMapping("/p1_scatter")
public class P1ScatterController {
    @Autowired
    private P1ScatterServiceImpl p1ScatterServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Scatter> find() throws NotFoundException {
        DataVo<P1Scatter> result = new DataVo<P1Scatter>();
        List<P1Scatter> p1Scatters = p1ScatterServiceImpl.find();
        if (p1Scatters.size()>0) {
            result.success(p1Scatters);
        }else{
            result.fail(p1Scatters);
        }
        return result;
    }
}
