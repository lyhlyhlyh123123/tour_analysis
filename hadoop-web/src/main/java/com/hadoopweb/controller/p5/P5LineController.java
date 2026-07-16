package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Line;
import com.hadoopweb.service.impl.P5LineServiceImpl;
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
@RequestMapping("/p5_line")
public class P5LineController {
    @Autowired
    private P5LineServiceImpl p5LineServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Line> find() throws NotFoundException {
        DataVo<P5Line> result = new DataVo<P5Line>();
        List<P5Line> p5Lines = p5LineServiceImpl.find();
        if (p5Lines.size()>0) {
            result.success(p5Lines);
        }else{
            result.fail(p5Lines);
        }
        return result;
    }
}
