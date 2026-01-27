package com.itheima.pojo;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;

@Data
public class ClazzQueryParam {//解决班级管理中的分页条件查询参数封装
    private String name;
    private @DateTimeFormat(pattern = "yyyy-MM-dd")
    LocalDate begin ;//开始日期
    private  @DateTimeFormat (pattern = "yyyy-MM-dd")
    LocalDate end;//结束日期
    private Integer page=1;//默认为1
    private Integer pageSize=10;//默认为10
}
