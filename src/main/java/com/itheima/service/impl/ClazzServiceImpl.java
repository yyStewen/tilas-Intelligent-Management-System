package com.itheima.service.impl;


import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.mapper.ClazzMapper;
import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.service.ClazzService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ClazzServiceImpl implements ClazzService {

    @Autowired
    private ClazzMapper clazzMapper;

    @Override
    public void add(Clazz clazz) {

        clazz.setCreateTime(LocalDateTime.now());
        clazz.setUpdateTime(LocalDateTime.now());
        clazzMapper.add(clazz);
    }



    @Override
    public PageResult<Clazz> page(ClazzQueryParam clazzQueryParam) {
        //先用PageHelper进行分页
        PageHelper.startPage(clazzQueryParam.getPage(), clazzQueryParam.getPageSize());

        //执行查询
        Page<Clazz> clazzPage = clazzMapper.list(clazzQueryParam);


        //确定开班状态

//        for (Clazz clazz : clazzPage.getResult()) {
//            clazz.judgeStatus();
//        }
        //封装返回结果
        return new PageResult<>(clazzPage.getTotal(), clazzPage.getResult());
    }

    @Override
    public void deleteClazz(Integer id) {
        clazzMapper.deleteClazz(id);
    }

    @Override
    public Clazz findClazzById(Integer id) {
        return clazzMapper.findClazzById(id);
    }

    @Override
    public void updateClazz(Clazz clazz) {
        clazz.setUpdateTime(LocalDateTime.now());
        clazzMapper.updateClazz(clazz);
    }

    @Override
    public List<Clazz> list(ClazzQueryParam clazzQueryParam) {
        return clazzMapper.list(clazzQueryParam);
    }
}
