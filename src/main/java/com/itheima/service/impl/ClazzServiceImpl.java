package com.itheima.service.impl;


import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.exception.definedExceptions.ClazzHasStudentsException;
import com.itheima.mapper.ClazzMapper;
import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.service.ClazzService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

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

    public boolean hasStudents(Integer id){
        return clazzMapper.hasStudents(id);
    }

    @Transactional
    @Override
    public void deleteClazz(Integer id) throws ClazzHasStudentsException {//增加功能：如果删除的班级有学生则不能删除。
        //首先检测该id对应的班级下有没有学生。
        if (hasStudents(id)){
            throw new ClazzHasStudentsException("该班级下有学生，不能删除");
        }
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
