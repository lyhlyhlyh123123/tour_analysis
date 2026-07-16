package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Bar2;
import com.hadoopweb.service.impl.P1Bar2ServiceImpl;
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
@RequestMapping("/p1_bar2")
public class P1Bar2Controller {
    @Autowired
    private P1Bar2ServiceImpl p1Bar2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Bar2> find() throws NotFoundException {
        DataVo<P1Bar2> result = new DataVo<P1Bar2>();
        List<P1Bar2> p1Bar2s = p1Bar2ServiceImpl.find();
        if (p1Bar2s.size()>0) {
            result.success(p1Bar2s);
        }else{
            result.fail(p1Bar2s);
        }
        return result;
    }
}
