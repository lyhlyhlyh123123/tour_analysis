package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Bar;
import com.hadoopweb.service.impl.P5BarServiceImpl;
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
@RequestMapping("/p5_bar")
public class P5BarController {
    @Autowired
    private P5BarServiceImpl p5BarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Bar> find() throws NotFoundException {
        DataVo<P5Bar> result = new DataVo<P5Bar>();
        List<P5Bar> p5Bars = p5BarServiceImpl.find();
        if (p5Bars.size()>0) {
            result.success(p5Bars);
        }else{
            result.fail(p5Bars);
        }
        return result;
    }
}
