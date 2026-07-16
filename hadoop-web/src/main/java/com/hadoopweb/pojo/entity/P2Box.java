package com.hadoopweb.pojo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


@Data
@TableName("p2_box")
@AllArgsConstructor
@NoArgsConstructor
public class P2Box {
    @TableId(type = IdType.NONE)
    private String province;

    private Double income;
}
