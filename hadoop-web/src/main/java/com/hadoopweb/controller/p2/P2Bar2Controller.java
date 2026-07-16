package com.hadoopweb.controller.p2;

import com.hadoopweb.pojo.entity.P2Bar2;
import com.hadoopweb.service.impl.P2Bar2ServiceImpl;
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
@RequestMapping("/p2_bar2")
public class P2Bar2Controller {

    @Autowired
    private P2Bar2ServiceImpl p2Bar2ServiceImpl;

    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Bar2> find() throws NotFoundException {
        DataVo<P2Bar2> result = new DataVo<P2Bar2>();
        List<P2Bar2> p2Bar2s = p2Bar2ServiceImpl.find();
        if (p2Bar2s.size()>0) {
            result.success(p2Bar2s);
        }else{
            result.fail(p2Bar2s);
        }
        return result;
    }
}

