package com.hadoopweb.pojo.entity;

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
public class P4Bar {
    private String region;

    private Double arrivals;

    private Double foreigner;

    private Double num;

    private Double abroad;

    private Double domestic;
}
