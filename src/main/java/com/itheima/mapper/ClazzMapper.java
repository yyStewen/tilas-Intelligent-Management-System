package com.itheima.mapper;

import com.github.pagehelper.Page;
import com.itheima.pojo.Clazz;
import com.itheima.pojo.ClazzQueryParam;
import org.apache.ibatis.annotations.MapKey;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;

@Mapper
public interface ClazzMapper {
    void add(Clazz clazz);


    Page<Clazz> list(ClazzQueryParam clazzQueryParam);

    void deleteClazz(Integer id);


    //这里可能是因为查询返回的字段数量少于Clazz类定义的字段，导致MyBatisX报错。不影响程序功能正常执行。
    Clazz findClazzById(Integer id);

    void updateClazz(Clazz clazz);

    boolean hasStudents(Integer id);

    @MapKey("clazz")
    List<Map<String, Object>> getStudentCountData();

    @MapKey("name")
    List<Map> getStudentDegreeData();
}
