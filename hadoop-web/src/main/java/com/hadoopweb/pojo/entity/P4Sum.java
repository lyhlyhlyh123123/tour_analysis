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
public class P4Sum {
    private BigDecimal arrivals;

    private BigDecimal foreigner;

    private BigDecimal num;

    private BigDecimal income;
}
