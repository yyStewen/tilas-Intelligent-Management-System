# Tilas 班级管理系统 (后端增强版)

本项目是基于 Spring Boot + MyBatis + Vue 的培训机构班级管理系统。

## 🚀 核心改进与技术亮点
- **SQL 动态计算状态**：放弃了在 Service 层遍历计算，利用 MySQL `CASE WHEN` 实现了开课状态（未开课/在读/已结课）的动态组织，显著提升了分页查询性能。
- **复杂条件分页查询**：实现了班级与班主任（Teacher）的 `LEFT JOIN` 关联查询，支持多条件动态拼接 SQL。

## 🛠️ 技术栈
- 后端：Spring Boot, MyBatis, MySQL
- 前端：Vue.js, Element Plus, Nginx

## 📈 个人收获
- 深入理解了数据库计算下推（Computation Pushdown）的思想。
- 掌握了 Git 特性分支开发流程。
