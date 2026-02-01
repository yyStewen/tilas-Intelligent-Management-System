package com.itheima.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.mapper.OperateLogMapper;
import com.itheima.pojo.Emp;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;
import com.itheima.service.LogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LogServiceImpl implements LogService {
    @Autowired
    private OperateLogMapper logMapper;
    @Override
    public PageResult<OperateLog> page(Integer page, Integer pageSize) {
        //改用pageHelper分页查询
        PageHelper.startPage(page, pageSize);
        //执行查询
        List<OperateLog> rows = logMapper.list();

        //解析和封装结果
        Page<OperateLog> p = (Page<OperateLog>) rows;
        return new PageResult<OperateLog>(p.getTotal(), p.getResult());
    }
}
