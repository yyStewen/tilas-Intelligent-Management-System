package com.itheima.mapper;

import com.itheima.pojo.Dept;
import org.apache.ibatis.annotations.*;
import org.apache.ibatis.annotations.Delete;

import java.util.List;

@Mapper
public interface DeptMapper {

    @Results(value = {// 结果集映射，手动封装

            @Result(property = "createTime", column = "create_time"),
            @Result(property = "updateTime", column = "update_time")
    })
    @Select("select id,name,create_time,update_time from dept order by update_time desc")
    List<Dept> findAll();

    @Delete("delete from dept where id=#{id}")
    void delete(Integer id);

    @Insert("insert into dept(name,create_time,update_time) values(#{name},#{createTime},#{updateTime})")
    void add(Dept dept);

    @Select("select id,name,create_time,update_time from dept where id=#{id}")
    Dept findById(Integer id);


    @Update("update dept set name=#{name} , update_time = #{updateTime} where id=#{id} ")
    void updateById(Dept dept);

    @Select("select if(count(*)=0 , false,true) from emp where dept_id= #{id}")
    boolean hasEmp(Integer id);
}
