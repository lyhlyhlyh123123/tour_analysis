package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Line;
import com.hadoopweb.service.impl.P3LineServiceImpl;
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
@RequestMapping("/p3_line")
public class P3LineController {
    @Autowired
    private P3LineServiceImpl p3LineServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Line> find() throws NotFoundException {
        DataVo<P3Line> result = new DataVo<P3Line>();
        List<P3Line> p3Lines = p3LineServiceImpl.find();
        if (p3Lines.size()>0) {
            result.success(p3Lines);
        }else{
            result.fail(p3Lines);
        }
        return result;
    }
}
