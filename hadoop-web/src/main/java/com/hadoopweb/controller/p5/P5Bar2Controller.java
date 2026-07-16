package com.hadoopweb.controller.p5;

import com.hadoopweb.pojo.entity.P5Bar2;
import com.hadoopweb.service.impl.P5Bar2ServiceImpl;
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
@RequestMapping("/p5_bar2")
public class P5Bar2Controller {
    @Autowired
    private P5Bar2ServiceImpl p5Bar2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P5Bar2> find() throws NotFoundException {
        DataVo<P5Bar2> result = new DataVo<P5Bar2>();
        List<P5Bar2> p5Bar2s = p5Bar2ServiceImpl.find();
        if (p5Bar2s.size()>0) {
            result.success(p5Bar2s);
        }else{
            result.fail(p5Bar2s);
        }
        return result;
    }
}
