package com.itheima.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.mapper.EmpExprMapper;
import com.itheima.mapper.EmpMapper;
import com.itheima.pojo.*;
import com.itheima.service.EmpLogService;
import com.itheima.service.EmpService;
import com.itheima.utils.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class EmpServiceImpl implements EmpService {

    @Autowired
    private EmpMapper empMapper;


    @Autowired
    private EmpExprMapper empExprMapper;

    @Autowired
    private EmpLogService empLogService;
//    @Override
//    public PageResult<Emp> page(Integer page, Integer pageSize,String name, Integer gender, LocalDate begin , LocalDate end) {
//        //原始分页查询
////        //1.调用Mapper查询总记录数
////        Long total = empMapper.count();
////        //2.分页查询当前页数据
////        Integer start = (page-1)*pageSize;
////        List<Emp> rows = empMapper.list(start, pageSize);
////        //封装结果
////        return  new PageResult<>(total,rows);
//
//        //改用pageHelper分页查询
//        PageHelper.startPage(page, pageSize);
//        //执行查询
//        List<Emp> rows = empMapper.list(name ,gender,begin,end);
//
//        //解析和封装结果
//        Page<Emp> p = (Page<Emp>) rows;
//        return new PageResult<Emp>(p.getTotal(), p.getResult());
//    }

@Override
public PageResult<Emp> page(EmpQueryParam empQueryParam) {
    //原始分页查询
//        //1.调用Mapper查询总记录数
//        Long total = empMapper.count();
//        //2.分页查询当前页数据
//        Integer start = (page-1)*pageSize;
//        List<Emp> rows = empMapper.list(start, pageSize);
//        //封装结果
//        return  new PageResult<>(total,rows);

    //改用pageHelper分页查询
    PageHelper.startPage(empQueryParam.getPage(), empQueryParam.getPageSize());
    //执行查询
    List<Emp> rows = empMapper.list(empQueryParam);

    //解析和封装结果
    Page<Emp> p = (Page<Emp>) rows;
    return new PageResult<Emp>(p.getTotal(), p.getResult());
}

    @Transactional
    @Override
    public void save(Emp emp) {
        try {
            //补全基础属性
            emp.setCreateTime(LocalDateTime.now());
            emp.setUpdateTime(LocalDateTime.now());
            //保存员工基本信息
            empMapper.insert(emp);

            //保存员工工作信息
            List<EmpExpr> exprList = emp.getExprList();
            if(!CollectionUtils.isEmpty(exprList)){
                //主键返回之后，需要遍历集合，为每一个员工工作信息设置员工id
                exprList.forEach(expr -> expr.setEmpId(emp.getId()));
                empExprMapper.insertBatch(exprList);
            }
        } finally {//无论是否成功失败都记录日志
            EmpLog empLog = new EmpLog(null, LocalDateTime.now(), "新增员工：" + emp);
            empLogService.insertLog(empLog);

        }

    }

    @Transactional
    @Override
    public void deleteByIds(List<Integer> ids) {
        //1. 根据ID批量删除员工基本信息
        empMapper.deleteByIds(ids);

        //2. 根据员工的ID批量删除员工的工作经历信息
        empExprMapper.deleteByEmpIds(ids);
    }

    @Override
    public Emp getInfo(Integer id) {
        return empMapper.getById(id);
    }

    @Transactional
    @Override
    public void update(Emp emp) {
        //1. 根据ID更新员工基本信息
        emp.setUpdateTime(LocalDateTime.now());
        empMapper.updateById(emp);

        //2. 根据员工ID删除员工的工作经历信息 【删除老的】
        empExprMapper.deleteByEmpIds(Arrays.asList(emp.getId()));

        //3. 新增员工的工作经历数据 【新增新的】
        Integer empId = emp.getId();
        List<EmpExpr> exprList = emp.getExprList();
        if(!CollectionUtils.isEmpty(exprList)){
            exprList.forEach(empExpr -> empExpr.setEmpId(empId));
            empExprMapper.insertBatch(exprList);
        }
    }

    @Override
    public List<Emp> list(EmpQueryParam empQueryParam) {
        return empMapper.list(empQueryParam);
    }

    @Override
    public LoginInfo login(Emp emp) {
        Emp empLogin = empMapper.getUsernameAndPassword(emp);
        if(empLogin != null){
            Map<String, Object> claims = new HashMap<>();
            claims.put("id", empLogin.getId());
            claims.put("username", empLogin.getUsername());
            String token = JwtUtils.generateToken(claims);
            LoginInfo loginInfo = new LoginInfo(empLogin.getId(), empLogin.getUsername(), empLogin.getName(), token);
            return loginInfo;
        }
        return null;
    }


}
