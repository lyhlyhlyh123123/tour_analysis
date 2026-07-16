package com.hadoopweb.controller.p2;

import com.hadoopweb.pojo.entity.P2Line;
import com.hadoopweb.utils.DataVo;
import com.hadoopweb.service.impl.P2LineServiceImpl;
import org.apache.ibatis.javassist.NotFoundException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/p2_line")
public class P2LineController {
    @Autowired
    private P2LineServiceImpl p2LineServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Line> find() throws NotFoundException {
        DataVo<P2Line> result = new DataVo<P2Line>();
        List<P2Line> p2Lines = p2LineServiceImpl.find();
        if (p2Lines.size()>0) {
            result.success(p2Lines);
        }else{
            result.fail(p2Lines);
        }
        return result;
    }
}
