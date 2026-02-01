package com.itheima.controller;


import com.itheima.anno.LogOperation;
import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.ClazzService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;


@Slf4j
@RestController
@RequestMapping("/clazzs")
public class ClazzController {//班级信息控制器
    @Autowired
    private ClazzService clazzService;
    //添加班级信息的接口开发
    @PostMapping
    @LogOperation
    public Result add(@RequestBody Clazz clazz){
        log.info("添加班级信息" + clazz);
        clazzService.add(clazz);
        return Result.success();
    }

    //查询所有班级信息的接口开发
    @GetMapping("/list")
    public Result list(ClazzQueryParam clazzQueryParam){
        log.info("查询所有班级信息");
        List<Clazz> clazzList = clazzService.list(clazzQueryParam);
        return Result.success(clazzList);
    }


    //班级分页查询的接口开发
    @GetMapping
    public Result page(ClazzQueryParam clazzQueryParam){

        log.info("查询班级信息：" + clazzQueryParam);
        PageResult<Clazz> pageResult = clazzService.page(clazzQueryParam);
        return Result.success(pageResult);
    }


    //班级删除的接口开发
    @DeleteMapping("/{id}")
    @LogOperation
    public Result deleteClazz(@PathVariable Integer id){
        log.info("删除班级，被删除的班级id：{}",id);
        clazzService.deleteClazz(id);
        return Result.success();
    }

    //实现查询回显，根据id查询对应班级。
    @GetMapping("/{id}")
    public Result findClazzById(@PathVariable Integer id){
        log.info("查找id为:{}的对应班级",id);
        Clazz clazz = clazzService.findClazzById(id);
        return Result.success(clazz);
    }

    //修改班级的接口实现
    @PutMapping
    @LogOperation
    public Result updateClazz(@RequestBody Clazz clazz){
        log.info("修改班级信息:{}",clazz);
        clazzService.updateClazz(clazz);
        return Result.success();
    }
}
