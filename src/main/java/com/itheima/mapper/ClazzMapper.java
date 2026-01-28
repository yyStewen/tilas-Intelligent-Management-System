package com.itheima.mapper;

import com.github.pagehelper.Page;
import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ClazzMapper {
    void add(Clazz clazz);


    Page<Clazz> list(ClazzQueryParam clazzQueryParam);

    void deleteClazz(Integer id);


    //这里可能是因为查询返回的字段数量少于Clazz类定义的字段，导致MyBatisX报错。不影响功能正常执行。
    Clazz findClazzById(Integer id);

    void updateClazz(Clazz clazz);
}
