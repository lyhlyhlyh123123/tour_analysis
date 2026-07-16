package com.hadoopweb.pojo.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.Year;

/**
    @author:宋抗非
    @version:1.0
**/
@Data
@AllArgsConstructor
@NoArgsConstructor
public class P4Line2 {
    private Year year;

    private BigDecimal d_add_rate;

    private BigDecimal a_add_rate;
}
