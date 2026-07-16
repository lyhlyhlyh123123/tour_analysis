package com.hadoopweb.controller.p3;

import com.hadoopweb.pojo.entity.P3Radar;
import com.hadoopweb.service.impl.P3RadarServiceImpl;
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
@RequestMapping("/p3_radar")
public class P3RadarController {
    @Autowired
    private P3RadarServiceImpl p3RadarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P3Radar> find() throws NotFoundException {
        DataVo<P3Radar> result = new DataVo<P3Radar>();
        List<P3Radar> p3Radars = p3RadarServiceImpl.find();
        if (p3Radars.size()>0) {
            result.success(p3Radars);
        }else{
            result.fail(p3Radars);
        }
        return result;
    }
}
