package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Pie;
import com.hadoopweb.service.impl.P3PieServiceImpl;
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
@RequestMapping("/p3_pie")
public class P3PieController {
    @Autowired
    private P3PieServiceImpl p3PieServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Pie> find() throws NotFoundException {
        DataVo<P3Pie> result = new DataVo<P3Pie>();
        List<P3Pie> p3PieList = p3PieServiceImpl.find();
        if (p3PieList.size()>0) {
            result.success(p3PieList);
        }else{
            result.fail(p3PieList);
        }
        return result;
    }
}
