package com.itheima.aop;

import com.itheima.mapper.OperateLogMapper;
import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpLoginLog;
import com.itheima.pojo.Result;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

@Slf4j
@Component
@Aspect
public class LoginLogAspect {
    @Autowired
    private OperateLogMapper operateLogMapper;
    // 切入点精准定位到登录方法
    @Around("execution(* com.itheima.controller.LoginController.login(..))")
    public Object recordLoginLog(ProceedingJoinPoint joinPoint) throws Throwable {
        
        // 1. 获取登录参数 (用户名和密码)
        // 假设登录方法的参数是一个 Emp 对象，或者是 String username, String password
        Object[] args = joinPoint.getArgs();
        String username = "";
        String password = "";
        
        if (args != null && args.length > 0) {
            if (args[0] instanceof Emp) {
                Emp emp = (Emp) args[0];
                username = emp.getUsername();
                password = emp.getPassword();
            }
            // 如果参数是分开的，则根据索引获取：username = (String) args[0];
        }

        // 2. 记录开始时间
        long begin = System.currentTimeMillis();

        // 3. 执行原始登录方法
        Object result = null;
        try {
            result = joinPoint.proceed();
        } catch (Throwable e) {
            // 即使方法内部抛出异常，也可以在这里捕获记录失败日志
            log.error("登录方法执行异常: {}", e.getMessage());
            throw e; 
        } finally {
            // 4. 计算耗时
            long end = System.currentTimeMillis();
            long costTime = end - begin;

            // 5. 获取返回值中的信息 (是否成功、JWT令牌)
            String jwt = null;
            boolean isSuccess = false;



            if (result instanceof Result) {
                Result r = (Result) result;
                if (r.getCode() == 1) { // 登录成功
                    isSuccess = true;

                    // 获取 data 对象
                    Object data = r.getData();

                    if (data instanceof java.util.Map) {
                        // 如果 data 是 Map 类型（常见于 Spring 直接返回的情况）
                        java.util.Map<String, Object> dataMap = (java.util.Map<String, Object>) data;
                        jwt = (String) dataMap.get("token");
                    } else if (data != null) {
                        // 如果 data 是一个具体的实体类（比如登录返回的 LoginUser 实体）
                        // 推荐方案：使用 FastJSON 或是 Jackson 将其转换为 JSON 再解析，或者利用反射
                        String jsonString = com.alibaba.fastjson.JSONObject.toJSONString(data);
                        com.alibaba.fastjson.JSONObject jsonObject = com.alibaba.fastjson.JSONObject.parseObject(jsonString);
                        jwt = jsonObject.getString("token");
                    }
                }
            }

            // 6. 打印或保存日志 (此处以日志输出为例，你也可以存入数据库)
            EmpLoginLog empLoginLog = new EmpLoginLog(null, username, password, LocalDateTime.now(), (short)(isSuccess ? 1 : 0), jwt, costTime);
            log.info("【登录日志】时间: {}, 用户名: {}, 密码: {}, 状态: {}, 令牌: {}, 耗时: {}ms",
                    LocalDateTime.now(), username, password, isSuccess ? "成功" : "失败", jwt, costTime);
            operateLogMapper.insertLoginLog(empLoginLog);
        }

        return result;
    }
}