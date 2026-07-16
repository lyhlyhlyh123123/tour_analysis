package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Pie2;
import com.hadoopweb.service.impl.P5Pie2ServiceImpl;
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
@RequestMapping("/p5_pie2")
public class P5Pie2Controller {
    @Autowired
    private P5Pie2ServiceImpl p5Pie2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Pie2> find() throws NotFoundException {
        DataVo<P5Pie2> result = new DataVo<P5Pie2>();
        List<P5Pie2> p5Pie2s = p5Pie2ServiceImpl.find();
        if (p5Pie2s.size()>0) {
            result.success(p5Pie2s);
        }else{
            result.fail(p5Pie2s);
        }
        return result;
    }
}
