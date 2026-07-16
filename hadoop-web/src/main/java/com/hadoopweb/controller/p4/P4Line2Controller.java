package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Line2;
import com.hadoopweb.service.impl.P4Line2ServiceImpl;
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
@RequestMapping("/p4_line2")
public class P4Line2Controller {
    @Autowired
    private P4Line2ServiceImpl p4Line2ServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Line2> find() throws NotFoundException {
        DataVo<P4Line2> result = new DataVo<P4Line2>();
        List<P4Line2> p4Line2s = p4Line2ServiceImpl.find();
        if (p4Line2s.size()>0) {
            result.success(p4Line2s);
        }else{
            result.fail(p4Line2s);
        }
        return result;
    }
}
