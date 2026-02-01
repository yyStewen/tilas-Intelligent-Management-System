package com.itheima.aop;

import com.alibaba.fastjson.JSONObject;
import com.itheima.mapper.OperateLogMapper;
import com.itheima.pojo.OperateLog;
import com.itheima.utils.BaseContext;

import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;


import java.time.LocalDateTime;
import java.util.Arrays;

@Slf4j
@Component
@Aspect // 标识为切面类
public class LogAspect {


    @Autowired
    private OperateLogMapper operateLogMapper;

    @Around("@annotation(com.itheima.anno.LogOperation)")
    public Object recordLog(ProceedingJoinPoint joinPoint) throws Throwable {

        // 1. 获取操作人ID (通常从JWT令牌中解析，此处假设已在拦截器存入Request或Session)
        // 提示：此处逻辑需根据您的登录实现调整，常见为 request.getHeader("token") 解析出的 ID
        Integer operateEmpId = BaseContext.getCurrentId();

        // 2. 记录执行前时间
        long begin = System.currentTimeMillis();

        // 3. 执行原始方法
        Object result = joinPoint.proceed();

        // 4. 记录执行后时间并计算耗时
        long end = System.currentTimeMillis();
        long costTime = end - begin;

        // 5. 获取其他元数据
        String className = joinPoint.getTarget().getClass().getName(); // 类名
        String methodName = joinPoint.getSignature().getName(); // 方法名
        Object[] args = joinPoint.getArgs(); // 方法参数
        String methodParams = Arrays.toString(args);
        String returnValue = JSONObject.toJSONString(result); // 返回值转JSON

        // 6. 封装并保存日志对象
        OperateLog operateLog = new OperateLog((Integer) null, operateEmpId, LocalDateTime.now(),
                                              className, methodName, methodParams,
                                              returnValue, (long) costTime,null);

        operateLogMapper.insertOperateLog(operateLog);

        log.info("AOP记录操作日志成功: {}", operateLog);

        return result;
    }


}