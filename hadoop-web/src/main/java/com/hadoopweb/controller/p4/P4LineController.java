package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Line;
import com.hadoopweb.service.impl.P4LineServiceImpl;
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
@RequestMapping("/p4_line")
public class P4LineController {
    @Autowired
    private P4LineServiceImpl p4LineServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Line> find() throws NotFoundException {
        DataVo<P4Line> result = new DataVo<P4Line>();
        List<P4Line> p4Lines = p4LineServiceImpl.find();
        if (p4Lines.size()>0) {
            result.success(p4Lines);
        }else{
            result.fail(p4Lines);
        }
        return result;
    }
}
