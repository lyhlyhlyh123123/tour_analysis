package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Bar2;
import com.hadoopweb.service.impl.P3Bar2ServiceImpl;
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
@RequestMapping("/p3_bar2")
public class P3Bar2Controller {
    @Autowired
    private P3Bar2ServiceImpl p3Bar2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Bar2> find() throws NotFoundException {
        DataVo<P3Bar2> result = new DataVo<P3Bar2>();
        List<P3Bar2> p3Bar2s = p3Bar2ServiceImpl.find();
        if (p3Bar2s.size()>0) {
            result.success(p3Bar2s);
        }else{
            result.fail(p3Bar2s);
        }
        return result;
    }
}
