package com.hadoopweb.pojo.entity;

import java.math.BigDecimal;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
    @author:宋抗非
    @version:1.0
**/
@Data
@TableName("p2_bar2")
@AllArgsConstructor
@NoArgsConstructor
public class P1Bar2 {
    @TableId(type = IdType.NONE)
    private String city;

    private BigDecimal num;
}
