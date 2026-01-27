package com.itheima.pojo;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
@Data
public class EmpQueryParam {
    private Integer page=1;//页码
    private Integer pageSize=10;//每页数量
    private String name;//姓名
    private Integer gender;//性别
    private @DateTimeFormat(pattern = "yyyy-MM-dd")
    LocalDate begin ;//开始日期
    private  @DateTimeFormat (pattern = "yyyy-MM-dd") LocalDate end;//结束日期

}
