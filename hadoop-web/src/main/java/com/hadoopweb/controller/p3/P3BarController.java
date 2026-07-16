package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Bar;
import com.hadoopweb.service.impl.P3BarServiceImpl;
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
@RequestMapping("/p3_bar")
public class P3BarController {
    @Autowired
    private P3BarServiceImpl p3BarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Bar> find() throws NotFoundException {
        DataVo<P3Bar> result = new DataVo<P3Bar>();
        List<P3Bar> p3Bars = p3BarServiceImpl.find();
        if (p3Bars.size()>0) {
            result.success(p3Bars);
        }else{
            result.fail(p3Bars);
        }
        return result;
    }
}
