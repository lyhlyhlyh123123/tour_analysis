package com.hadoopweb.controller.p1;

import com.hadoopweb.pojo.entity.P1Radar;
import com.hadoopweb.service.impl.P1RadarServiceImpl;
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
@RequestMapping("/p1_radar")
public class P1RadarController {
    @Autowired
    private P1RadarServiceImpl p1RadarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P1Radar> find() throws NotFoundException {
        DataVo<P1Radar> result = new DataVo<P1Radar>();
        List<P1Radar> p1Radars = p1RadarServiceImpl.find();
        if (p1Radars.size()>0) {
            result.success(p1Radars);
        }else{
            result.fail(p1Radars);
        }
        return result;
    }
}
