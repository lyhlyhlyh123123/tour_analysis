package com.hadoopweb.controller.p2;

import com.hadoopweb.utils.DataVo;
import com.hadoopweb.pojo.entity.P2Bar;
import com.hadoopweb.service.impl.P2BarServiceImpl;
import org.apache.ibatis.javassist.NotFoundException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/p2_bar")
public class P2BarController {
    @Autowired
    private P2BarServiceImpl p2BarService;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Bar> find() throws NotFoundException {
        DataVo<P2Bar> result = new DataVo<P2Bar>();
        List<P2Bar> p2Bars = p2BarService.find();
        if (p2Bars.size()>0) {
            result.success(p2Bars);
        }else{
            result.fail(p2Bars);
        }
        return result;
    }
}
