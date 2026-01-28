package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Clazz {
    private Integer id; //ID
    private String name; //班级名称
    private String room; //班级教室
    private LocalDate beginDate; //开课时间
    private LocalDate endDate; //结课时间
    private Integer masterId; //班主任
    private Integer subject; //学科
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //修改时间

    //班主任姓名
    private String masterName;

    //字符串表示开班状态，未开班，已开班，已结课
    private String status;

//    public void judgeStatus() {
//        if(beginDate == null || endDate == null){
//            status= "未开班";
//        }
//        else if(LocalDate.now().isBefore(beginDate)){
//            status= "未开班";
//        }
//        else if(LocalDate.now().isAfter(endDate)){
//            status= "已结课";
//        }
//        else status= "已开班";
//    }
}
