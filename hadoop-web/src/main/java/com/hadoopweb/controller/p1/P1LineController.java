package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Line;
import com.hadoopweb.service.impl.P1LineServiceImpl;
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
@RequestMapping("/p1_line")
public class P1LineController {
    @Autowired
    private P1LineServiceImpl p1LineServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Line> find() throws NotFoundException {
        DataVo<P1Line> result = new DataVo<P1Line>();
        List<P1Line> p1Lines = p1LineServiceImpl.find();
        if (p1Lines.size()>0) {
            result.success(p1Lines);
        }else{
            result.fail(p1Lines);
        }
        return result;
    }
}
