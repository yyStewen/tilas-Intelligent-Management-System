package com.itheima.controller;

import com.itheima.anno.LogOperation;
import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.EmpService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;


//员工管理的Controller
@Slf4j
@RestController
@RequestMapping("/emps")
public class EmpController {

    @Autowired
    private EmpService empService;
    //分页查询
//    @GetMapping
//    public Result page(@RequestParam(defaultValue = "1") Integer page,
//                       @RequestParam(defaultValue = "10") Integer pageSize,
//                       String name, Integer gender,
//                       @DateTimeFormat (pattern = "yyyy-MM-dd") LocalDate begin ,
//                       @DateTimeFormat (pattern = "yyyy-MM-dd") LocalDate end) {
//        log.info("分页查询员工数据，{}，{}，{}，{}，{}，{}", page, pageSize,name,gender,begin,end);
//        PageResult<Emp> pageResult = empService.page(page, pageSize,name,gender,begin,end);
//
//        return Result.success(pageResult);
//    }

    @GetMapping
    public Result page(EmpQueryParam empQueryParam) {
        log.info("条件分页查询员工数据，{}", empQueryParam);
        PageResult<Emp> pageResult = empService.page(empQueryParam);

        return Result.success(pageResult);
    }

    //新增员工

    @PostMapping
    @LogOperation
    public Result save(@RequestBody Emp emp) {
        log.info("请求参数emp：{}",emp);
        empService.save(emp);
        return Result.success();
    }

    //查询全部员工
    @GetMapping("/list")
    public Result list(EmpQueryParam empQueryParam) {
        log.info("查询全部员工数据");

        return Result.success(empService.list(empQueryParam));
    }

    //删除员工
    @DeleteMapping
    @LogOperation
    public Result delete(@RequestParam List<Integer> ids){
        log.info("根据id批量删除员工:{} ", ids);
        empService.deleteByIds(ids);
        return Result.success();
    }

    //查询回显
    /**
     * 查询回显
     */
    @GetMapping("/{id}")
    public Result getInfo(@PathVariable Integer id){
        log.info("根据id查询员工的详细信息");
        Emp emp  = empService.getInfo(id);
        return Result.success(emp);
    }

    /**
     * 更新员工信息
     */
    @LogOperation
    @PutMapping
    public Result update(@RequestBody Emp emp){
        log.info("修改员工信息, {}", emp);
        empService.update(emp);
        return Result.success();
    }

}
