package com.itheima.mapper;

import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.PageResult;
import org.apache.ibatis.annotations.MapKey;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Options;
import org.apache.ibatis.annotations.Select;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

//管理员工信息
@Mapper
public interface EmpMapper {

    //查询符合条件的总记录数

    //原始的分页查询
//    @Select("select count(*) from emp e left join dept d on e.dept_id = d.id")
//    Long count();
//
//    @Select("select e.*,d.name deptName from emp e left join dept d on e.dept_id = d.id  order  by e.update_time desc limit #{start},#{pageSize}" )
//    List<Emp> list(Integer start, Integer pageSize);

//使用pageHelper
//注意使用pageHelper结尾不能加分号
//注意pageHelper只能对紧紧跟着它的第一个sql语句生效
    //@Select("select e.*,d.name deptName from emp e left join dept d on e.dept_id = d.id  order  by e.update_time desc")
//    List<Emp> list(String name, Integer gender, LocalDate begin , LocalDate end);
    List<Emp> list(EmpQueryParam empQueryParam);


    //@Options(useGeneratedKeys = true,keyProperty = "id")//主键返回，获取生成的主键值
    void insert(Emp emp);

    void deleteByIds(List<Integer> ids);

    Emp getById(Integer id);

    void updateById(Emp emp);

    @MapKey("pos")
    List<Map<String, Object>> countEmpJobData();

    @MapKey("name")
    List<Map> countEmpGenderData();

    Emp getUsernameAndPassword(Emp emp);
}
