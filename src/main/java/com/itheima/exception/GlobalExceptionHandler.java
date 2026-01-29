package com.itheima.exception;

import com.itheima.exception.definedExceptions.ClazzHasStudentsException;
import com.itheima.exception.definedExceptions.DeptHasEmpsException;
import com.itheima.pojo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    //处理异常
    @ExceptionHandler
    public Result ex(Exception e){//方法形参中指定能够处理的异常类型
        log.error("程序出错，",e);
        //捕获到异常之后，响应一个标准的Result
        return Result.error("对不起,操作失败,请联系管理员");
    }

    @ExceptionHandler
    public Result handleDuplicateKeyException(DuplicateKeyException e){
        log.error("程序出错，",e);
        String message = e.getMessage();
        int i=message.indexOf("Duplicate entry");
        String errMsg=message.substring(i);
        String[] arr=errMsg.split(" ");
        return Result.error(arr[2]+"已存在");


    }

    //接受自定义抛出异常。如果要删除的班级下关联的有学生，是不允许删除的，并提示错误信息："对不起, 该班级下有学生, 不能直接删除"。 (提示：可以通过自定义异常 + 全局异常处理器实现)
    @ExceptionHandler
    public Result handleClazzHasStudentsException(ClazzHasStudentsException e){
        log.error("班级删除异常：{}", e.getMessage());
        return Result.error(e.getMessage());  // 直接返回异常中的错误信息
    }

    //删除部门下有员工，不允许删除部门
    @ExceptionHandler
    public Result handleDeptHasEmpsException(DeptHasEmpsException e){
        log.error("部门删除异常：{}", e.getMessage());
        return Result.error(e.getMessage());  // 直接返回异常中的错误信息
    }


}
