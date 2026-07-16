package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Bar;
import com.hadoopweb.service.impl.P1BarServiceImpl;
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
@RequestMapping("/p1_bar")
public class P1BarController {
    @Autowired
    private P1BarServiceImpl p1BarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Bar> find() throws NotFoundException {
        DataVo<P1Bar> result = new DataVo<P1Bar>();
        List<P1Bar> p1Bars = p1BarServiceImpl.find();
        if (p1Bars.size()>0) {
            result.success(p1Bars);
        }else{
            result.fail(p1Bars);
        }
        return result;
    }
}
