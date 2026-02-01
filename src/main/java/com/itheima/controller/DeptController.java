package com.itheima.controller;

import com.itheima.anno.LogOperation;
import com.itheima.exception.definedExceptions.DeptHasEmpsException;
import com.itheima.pojo.Dept;
import com.itheima.pojo.Result;
import com.itheima.service.DeptService;
import lombok.extern.slf4j.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.List;


@Slf4j
@RestController
public class DeptController {


    @Autowired
    private DeptService deptService;
    @RequestMapping (value="/depts", method = RequestMethod.GET)
    public Result list(){
        //System.out.println("查询部门数据");
        log.info("查询部门数据");
        List<Dept> deptlist = deptService.findAll();
        return Result.success(deptlist);
    }


    //如果部门下有员工，则不允许删除该部门，并给前端提示错误信息：对不起，当前部门下有员工，不能直接删除！
    @Transactional
    @LogOperation
    @RequestMapping (value="/depts", method = RequestMethod.DELETE)
    public Result delete(Integer id){
        //System.out.println("根据id删除部门数据："+id);
        log.info("根据id删除部门数据："+id);
        deptService.delete(id);
        return Result.success();
    }

    //新增部门数据
    @RequestMapping (value="/depts", method = RequestMethod.POST)
    @LogOperation
    public Result add(@RequestBody Dept dept){//封装对象要保证属性名有一个是相同的
        //System.out.println("新增部门数据："+dept);
        log.info("新增部门数据："+dept);
        deptService.add(dept);
        return Result.success();
    }

    //回调查询
    @RequestMapping (value="/depts/{id}", method = RequestMethod.GET)
    public Result findById(@PathVariable Integer id){
        //System.out.println("回查部门数据："+id);
        log.info("回查部门数据："+id);
        Dept dept = deptService.findById(id);
        return Result.success(dept);
    }

    //修改部门数据
    @RequestMapping(value="/depts",method=RequestMethod.PUT)
    @LogOperation
    public Result updateById(@RequestBody Dept dept){
        //System.out.println("修改部门数据：" + dept);
        log.info("修改部门数据：" + dept);
        deptService.updateById(dept);
        return Result.success();
    }
}
