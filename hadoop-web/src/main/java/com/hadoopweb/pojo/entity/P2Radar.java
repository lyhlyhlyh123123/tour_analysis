package com.hadoopweb.pojo.entity;

import java.math.BigDecimal;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@TableName("p2_radar")
@AllArgsConstructor
@NoArgsConstructor
public class P2Radar {
    @TableId(type = IdType.NONE)
    private String region;

    private BigDecimal arrivals;

    private BigDecimal foreigner;

    private BigDecimal num;

    private BigDecimal abroad;

    private BigDecimal domestic;
}
