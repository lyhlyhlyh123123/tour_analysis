package com.hadoopweb.pojo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.text.DecimalFormat;

@Data
@TableName("p2_scatter")
@AllArgsConstructor
@NoArgsConstructor
public class P2Scatter {
    @TableId(type = IdType.NONE)
    private Double num;

    private Double income;

}
