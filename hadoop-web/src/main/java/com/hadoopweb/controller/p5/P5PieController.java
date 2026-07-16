package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Pie;
import com.hadoopweb.service.impl.P5PieServiceImpl;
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
@RequestMapping("/p5_pie")
public class P5PieController {
    @Autowired
    private P5PieServiceImpl p5PieServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Pie> find() throws NotFoundException {
        DataVo<P5Pie> result = new DataVo<P5Pie>();
        List<P5Pie> p5Pies = p5PieServiceImpl.find();
        if (p5Pies.size()>0) {
            result.success(p5Pies);
        }else{
            result.fail(p5Pies);
        }
        return result;
    }
}
