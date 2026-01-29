package com.itheima.service.impl;


import com.itheima.mapper.ClazzMapper;
import com.itheima.mapper.EmpMapper;
import com.itheima.pojo.ClazzCountOption;
import com.itheima.pojo.JobOption;
import com.itheima.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ReportServiceImpl implements ReportService {
    @Autowired
    private EmpMapper empMapper;

    @Autowired
    private ClazzMapper clazzMapper;
    //统计员工各职位数量
    @Override
    public JobOption getEmpJobData() {
        List<Map<String,Object>> list = empMapper.countEmpJobData();
        List<Object> jobList = list.stream().map(dataMap -> dataMap.get("pos")).toList();
        List<Object> dataList = list.stream().map(dataMap -> dataMap.get("total")).toList();
        return new JobOption(jobList, dataList);
    }

    //统计员工性别
    @Override
    public List<Map> getEmpGenderData() {
        return empMapper.countEmpGenderData();
    }




    //统计学员信息接口
    //统计班级人数
    @Override
    public ClazzCountOption getStudentCountData() {
        List<Map<String,Object>>list = clazzMapper.getStudentCountData();
        List<Object> clazzList = list.stream().map(dataMap -> dataMap.get("clazz")).toList();
        List<Object> dataList = list.stream().map(dataMap -> dataMap.get("total")).toList();
        return new ClazzCountOption(clazzList, dataList);
    }

    //统计学员学历

    @Override
    public List<Map> getStudentDegreeData() {
        return clazzMapper.getStudentDegreeData();
    }

}
