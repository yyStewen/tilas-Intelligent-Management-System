package com.itheima.service;

import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import com.itheima.pojo.PageResult;

import java.util.List;

public interface ClazzService {

    void add(Clazz clazz);


    PageResult<Clazz> page(ClazzQueryParam clazzQueryParam);

    void deleteClazz(Integer id);

    Clazz findClazzById(Integer id);

    void updateClazz(Clazz clazz);

    List<Clazz> list(ClazzQueryParam clazzQueryParam);
}
