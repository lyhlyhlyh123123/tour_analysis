package com.hadoopweb.pojo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


@Data
@AllArgsConstructor
@NoArgsConstructor
@TableName("p2_bar2")
public class P2Bar2 {
    @TableId(type = IdType.NONE)
    private String province;

    private Double domestic;

    private Double abroad;
}
