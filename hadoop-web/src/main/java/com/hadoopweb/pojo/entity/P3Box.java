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
public class P3Box {
    private String star;

    private BigDecimal star_min;

    private BigDecimal star_Q1;

    private BigDecimal star_me;

    private BigDecimal star_Q3;

    private BigDecimal star_max;
}
