package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Line2;
import com.hadoopweb.service.impl.P5Line2ServiceImpl;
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
@RequestMapping("/p5_line2")
public class P5Line2Controller {
    @Autowired
    private P5Line2ServiceImpl p5Line2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Line2> find() throws NotFoundException {
        DataVo<P5Line2> result = new DataVo<P5Line2>();
        List<P5Line2> p5Line2s = p5Line2ServiceImpl.find();
        if (p5Line2s.size()>0) {
            result.success(p5Line2s);
        }else{
            result.fail(p5Line2s);
        }
        return result;
    }
}
