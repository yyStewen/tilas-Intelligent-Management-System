package com.itheima.controller;


import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.LogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;



@Slf4j
@RestController
@RequestMapping("/log")
public class LogController {
    @Autowired
    private LogService logService;
    @GetMapping("/page")
    public Result page(@RequestParam Integer page, @RequestParam Integer pageSize) { // Changed from @PathVariable to @RequestParam
        log.info("分页查询，参数：page={},pageSize={}", page, pageSize);
        PageResult<OperateLog> operateLogs = logService.page(page, pageSize);
        return Result.success(operateLogs);
    }

}
