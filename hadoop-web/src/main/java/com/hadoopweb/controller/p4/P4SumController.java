package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Sum;
import com.hadoopweb.service.impl.P4SumServiceImpl;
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
@RequestMapping("/p4_sum")
public class P4SumController {
    @Autowired
    private P4SumServiceImpl p4SumServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Sum> find() throws NotFoundException {
        DataVo<P4Sum> result = new DataVo<P4Sum>();
        List<P4Sum> p4Sums= p4SumServiceImpl.find();
        if (p4Sums.size()>0) {
            result.success(p4Sums);
        }else{
            result.fail(p4Sums);
        }
        return result;
    }
}
