package com.itheima.controller;


import com.itheima.anno.LogOperation;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.pojo.Student;
import com.itheima.pojo.StudentQueryParam;
import com.itheima.service.StudentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/students")
public class StudentController {

    @Autowired
    private StudentService studentService;
    @GetMapping
    public Result page(StudentQueryParam studentQueryParam){
        log.info("查询学生数据，参数：{}", studentQueryParam);
        PageResult<Student> pageResult = studentService.page(studentQueryParam);
        return Result.success(pageResult);

    }


    //批量删除学员的接口
    @DeleteMapping("/{ids}")
    @LogOperation
    public Result delete(@PathVariable List<Integer> ids){
        log.info("根据id批量删除学生:{} ", ids);
        studentService.deleteByIds(ids);
        return Result.success();
    }


    //新增学员的接口
    @PostMapping
    @LogOperation
    public Result save(@RequestBody Student student){
        log.info("新增学员:{} ", student);
        studentService.save(student);
        return Result.success();
    }

    //查询回显接口，根据id查询学员信息
    @GetMapping("/{id}")
    public Result findStudentById(@PathVariable Integer id){
        log.info("根据id查询学员的详细信息：{}",id);
        Student student  = studentService.findStudentById(id);
        return Result.success(student);
    }

    //修改学员信息接口
    @PutMapping
    @LogOperation
    public Result update(@RequestBody Student student){
        log.info("修改学员信息:{} ", student);
        studentService.update(student);
        return Result.success();
    }

    //违反纪律扣分功能实现接口
    @PutMapping("/violation/{id}/{score}")
    public Result reduceScore(@PathVariable Integer id,@PathVariable Integer score){
        log.info("根据id查询学员的详细信息：{}",id);
        Student student  = studentService.findStudentById(id);
        student.setViolationCount((short) (student.getViolationCount()+1));
        student.setViolationScore((short) (student.getViolationScore()+score));
        studentService.update(student);
        return Result.success();
    }
}
