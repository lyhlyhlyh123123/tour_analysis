package com.hadoopweb.pojo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Year;

@Data
@TableName("p2_line")
@AllArgsConstructor
@NoArgsConstructor
public class P2Line {
    @TableId(type = IdType.NONE)
    private Year year;

    private Double forex;
}
