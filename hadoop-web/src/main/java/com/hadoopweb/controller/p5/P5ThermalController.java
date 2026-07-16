package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Thermal;
import com.hadoopweb.service.impl.P5ThermalServiceImpl;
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
@RequestMapping("/p5_thermal")
public class P5ThermalController {
    @Autowired
    private P5ThermalServiceImpl p5ThermalServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Thermal> find() throws NotFoundException {
        DataVo<P5Thermal> result = new DataVo<P5Thermal>();
        List<P5Thermal> p5Thermals = p5ThermalServiceImpl.find();
        if (p5Thermals.size()>0) {
            result.success(p5Thermals);
        }else{
            result.fail(p5Thermals);
        }
        return result;
    }
}
