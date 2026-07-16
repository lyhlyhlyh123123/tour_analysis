package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Bar;
import com.hadoopweb.service.impl.P4BarServiceImpl;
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
@RequestMapping("/p4_bar")
public class P4BarController {

    @Autowired
    private P4BarServiceImpl p4BarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Bar> find() throws NotFoundException {
        DataVo<P4Bar> result = new DataVo<P4Bar>();
        List<P4Bar> p4Bars = p4BarServiceImpl.find();
        if (p4Bars.size()>0) {
            result.success(p4Bars);
        }else{
            result.fail(p4Bars);
        }
        return result;
    }
}
