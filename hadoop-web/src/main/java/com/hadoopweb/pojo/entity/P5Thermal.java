package com.hadoopweb.pojo.entity;

import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
    @author:宋抗非
    @version:1.0
**/
@Data
@AllArgsConstructor
@NoArgsConstructor
public class P5Thermal {
    private String province;

    private BigDecimal income2011;

    private BigDecimal income2012;

    private BigDecimal income2013;

    private BigDecimal income2014;

    private BigDecimal income2015;

    private BigDecimal income2016;

    private BigDecimal income2017;

    private BigDecimal income2018;

    private BigDecimal income2019;
}
