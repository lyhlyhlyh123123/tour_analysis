package com.hadoopweb.controller.p2;

import com.hadoopweb.pojo.entity.P2Radar;
import com.hadoopweb.service.impl.P2RadarServiceImpl;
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
@RequestMapping("/p2_radar")
public class P2RadarController {
    @Autowired
    private P2RadarServiceImpl p2RadarServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P2Radar> find() throws NotFoundException {
        DataVo<P2Radar> result = new DataVo<P2Radar>();
        List<P2Radar> p2Radars = p2RadarServiceImpl.find();
        if (p2Radars.size()>0) {
            result.success(p2Radars);
        }else{
            result.fail(p2Radars);
        }
        return result;
    }
}
