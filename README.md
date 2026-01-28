# Tilas 班级管理系统

本项目是基于 Spring Boot + MyBatis + Vue 的培训机构班级管理系统。
## day9
## 🚀 核心改进与技术亮点
- **SQL 动态计算状态**：放弃了在 Service 层遍历计算，利用 MySQL `CASE WHEN` 实现了开课状态（未开课/在读/已结课）的动态组织，显著提升了分页查询性能。
- **复杂条件分页查询**：实现了班级与班主任（Teacher）的 `LEFT JOIN` 关联查询，支持多条件动态拼接 SQL。

## 🛠️ 技术栈
- 后端：Spring Boot, MyBatis, MySQL
- 前端：Vue.js, Element Plus, Nginx

## 📈 个人收获
- 深入理解了数据库计算下推（Computation Pushdown）的思想。
- 掌握了 Git 特性分支开发流程。


## day10

完成了第10天要求的作业。
包括：
- 文件上传
- 删除员工
- 修改员工
- 全局异常处理
- 员工职位人数统计

新增功能：
- 查询全部员工的接口开发
- 班级列表查询的接口开发
- 删除班级的接口开发
- 修改班级的接口开发