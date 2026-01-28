package com.itheima.service;

import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;

import java.util.List;

public interface EmpService {

    //PageResult<Emp> page(Integer page, Integer pageSize, String name, Integer gender, LocalDate begin , LocalDate end);
    PageResult<Emp> page(EmpQueryParam empQueryParam);

    void save(Emp emp);


    void deleteByIds(List<Integer> ids);

    Emp getInfo(Integer id);

    /**
     * 修改员工信息
     * @param emp
     */
    void update(Emp emp);

    List<Emp> list(EmpQueryParam empQueryParam);
}
