package com.hadoopweb.controller.p2;

import com.hadoopweb.pojo.entity.P2Box;
import com.hadoopweb.service.impl.P2BoxServiceImpl;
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
@RequestMapping("/p2_box")
public class P2BoxController {
    @Autowired
    private P2BoxServiceImpl p2BoxServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Box> find() throws NotFoundException {
        DataVo<P2Box> result = new DataVo<P2Box>();
        List<P2Box> p2Boxes = p2BoxServiceImpl.find();
        if (p2Boxes.size()>0) {
            result.success(p2Boxes);
        }else{
            result.fail(p2Boxes);
        }
        return result;
    }

}
