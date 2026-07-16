package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Box;
import com.hadoopweb.service.impl.P3BoxServiceImpl;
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
@RequestMapping("/p3_box")
public class P3BoxController {
    @Autowired
    private P3BoxServiceImpl p3BoxServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Box> find() throws NotFoundException {
        DataVo<P3Box> result = new DataVo<P3Box>();
        List<P3Box> p3Boxes = p3BoxServiceImpl.find();
        if (p3Boxes.size()>0) {
            result.success(p3Boxes);
        }else{
            result.fail(p3Boxes);
        }
        return result;
    }
}
