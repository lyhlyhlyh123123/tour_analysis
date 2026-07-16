package com.hadoopweb.controller.p4;

import com.hadoopweb.pojo.entity.P4Wordcloud;
import com.hadoopweb.service.impl.P4WordcloudServiceImpl;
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
@RequestMapping("/p4_wordcloud")
public class P4WordcloudController {
    @Autowired
    private P4WordcloudServiceImpl p4WordcloudServiceImpl;
    @RequestMapping (value="/find",method = {RequestMethod.POST,RequestMethod.GET})
    public DataVo<P4Wordcloud> find() throws NotFoundException {
        DataVo<P4Wordcloud> result = new DataVo<P4Wordcloud>();
        List<P4Wordcloud> p4Wordclouds = p4WordcloudServiceImpl.find();
        if (p4Wordclouds.size()>0) {
            result.success(p4Wordclouds);
        }else{
            result.fail(p4Wordclouds);
        }
        return result;
    }
}
