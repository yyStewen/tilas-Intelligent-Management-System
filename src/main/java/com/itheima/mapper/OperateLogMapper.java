package com.itheima.mapper;

import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpLoginLog;
import com.itheima.pojo.OperateLog;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface OperateLogMapper {

    //插入日志数据
    @Insert("insert into operate_log (operate_emp_id, operate_time, class_name, method_name, method_params, return_value, cost_time) " +
            "values (#{operateEmpId}, #{operateTime}, #{className}, #{methodName}, #{methodParams}, #{returnValue}, #{costTime});")
    public void insertOperateLog(OperateLog log);

    @Select("select operate_log.* ,emp.name as operateEmpName from operate_log left join emp on operate_emp_id=emp.id")
    public List<OperateLog> list();

    //插入登录日志
    @Insert("insert into emp_login_log (id,username,password, login_time, is_success, jwt, cost_time) " +
            "values (#{id},#{username},#{password},#{loginTime},#{isSuccess},#{jwt},#{costTime})")
    public void insertLoginLog(EmpLoginLog emploginLog);
}
