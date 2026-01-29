package com.itheima.pojo;

import lombok.Data;


@Data
public class StudentQueryParam {
    private Integer page=1;//页码
    private Integer pageSize=10;//每页数量
    private Integer degree;//学位
    private Integer clazzId;//班级ID
    private String name;//姓名
}
