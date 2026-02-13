-- MySQL dump 10.13  Distrib 9.5.0, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: tilas
-- ------------------------------------------------------
-- Server version	9.5.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'ce1b8b6c-ae8f-11f0-9832-30560f03bbd4:1-3194';

--
-- Table structure for table `clazz`
--

DROP TABLE IF EXISTS `clazz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clazz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(30) NOT NULL COMMENT '班级名称',
  `room` varchar(20) DEFAULT NULL COMMENT '班级教室',
  `begin_date` date NOT NULL COMMENT '开课时间',
  `end_date` date NOT NULL COMMENT '结课时间',
  `master_id` int unsigned DEFAULT NULL COMMENT '班主任ID, 关联员工表ID',
  `subject` tinyint unsigned NOT NULL COMMENT '学科, 1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6: 嵌入式',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='班级表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clazz`
--

LOCK TABLES `clazz` WRITE;
/*!40000 ALTER TABLE `clazz` DISABLE KEYS */;
INSERT INTO `clazz` VALUES (1,'JavaEE就业163期','212','2024-04-30','2024-06-29',10,1,'2024-06-01 17:08:23','2024-06-01 17:39:58'),(2,'前端就业90期','210','2024-07-10','2024-01-20',3,2,'2024-06-01 17:45:12','2024-06-01 17:45:12'),(3,'JavaEE就业165期','108','2024-06-15','2024-12-25',6,1,'2024-06-01 17:45:40','2024-06-01 17:45:40'),(4,'JavaEE就业166期','105','2024-07-20','2024-02-20',20,1,'2024-06-01 17:46:10','2024-06-01 17:46:10'),(5,'大数据就业58期','209','2024-08-01','2024-02-15',7,3,'2024-06-01 17:51:21','2024-06-01 17:51:21'),(6,'JavaEE就业167期','325','2024-11-20','2024-05-10',36,1,'2024-11-15 11:35:46','2024-12-13 14:31:24');
/*!40000 ALTER TABLE `clazz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dept`
--

DROP TABLE IF EXISTS `dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dept` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `name` varchar(10) NOT NULL COMMENT '部门名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dept`
--

LOCK TABLES `dept` WRITE;
/*!40000 ALTER TABLE `dept` DISABLE KEYS */;
INSERT INTO `dept` VALUES (1,'学工部','2024-09-25 09:47:40','2024-09-25 09:47:40'),(2,'教研部','2024-09-25 09:47:40','2024-09-09 15:17:04'),(3,'咨询部','2024-09-25 09:47:40','2024-09-30 21:26:24'),(4,'就业部','2024-09-25 09:47:40','2024-09-25 09:47:40'),(5,'人事部','2024-09-25 09:47:40','2024-09-25 09:47:40'),(11,'计算机学部','2026-02-06 01:52:35','2026-02-06 01:52:35'),(12,'软件学部','2026-02-06 01:56:50','2026-02-06 01:56:50');
/*!40000 ALTER TABLE `dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp`
--

DROP TABLE IF EXISTS `emp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `username` varchar(20) NOT NULL COMMENT '用户名',
  `password` varchar(32) DEFAULT '123456' COMMENT '密码',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1:男, 2:女',
  `phone` char(11) NOT NULL COMMENT '手机号',
  `job` tinyint unsigned DEFAULT NULL COMMENT '职位, 1 班主任, 2 讲师 , 3 学工主管, 4 教研主管, 5 咨询师',
  `salary` int unsigned DEFAULT NULL COMMENT '薪资',
  `image` varchar(255) DEFAULT NULL COMMENT '头像',
  `entry_date` date DEFAULT NULL COMMENT '入职日期',
  `dept_id` int unsigned DEFAULT NULL COMMENT '部门ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp`
--

LOCK TABLES `emp` WRITE;
/*!40000 ALTER TABLE `emp` DISABLE KEYS */;
INSERT INTO `emp` VALUES (1,'shinaian','123456','施耐庵',1,'13309090001',4,15000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2000-01-01',2,'2023-10-20 16:35:33','2023-11-16 16:11:26'),(2,'songjiang','123456','宋江',1,'13309090002',2,8600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:37'),(3,'lujunyi','123456','卢俊义',1,'13309090003',2,8900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-05-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:39'),(4,'wuyong','123456','吴用',1,'13309090004',2,9200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2007-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:41'),(5,'gongsunsheng','123456','公孙胜',1,'13309090005',2,9500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-12-05',2,'2023-10-20 16:35:33','2023-10-20 16:35:43'),(6,'huosanniang','123456','扈三娘',2,'13309090006',3,6500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2013-09-05',1,'2023-10-20 16:35:33','2023-10-20 16:35:45'),(7,'chaijin','123456','柴进',1,'13309090007',1,4700,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2005-08-01',1,'2023-10-20 16:35:33','2023-10-20 16:35:47'),(8,'likui','123456','李逵',1,'13309090008',1,4800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2014-11-09',1,'2023-10-20 16:35:33','2023-10-20 16:35:49'),(9,'wusong','123456','武松',1,'13309090009',1,4900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-03-11',1,'2023-10-20 16:35:33','2023-10-20 16:35:51'),(10,'linchong','123456','林冲',1,'13309090010',1,5000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2013-09-05',1,'2023-10-20 16:35:33','2023-10-20 16:35:53'),(11,'huyanzhuo','123456','呼延灼',1,'13309090011',2,9700,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2007-02-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:55'),(12,'xiaoliguang','123456','小李广',1,'13309090012',2,10000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-08-18',2,'2023-10-20 16:35:33','2023-10-20 16:35:57'),(13,'yangzhi','123456','杨志',1,'13309090013',1,5300,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-11-01',1,'2023-10-20 16:35:33','2023-10-20 16:35:59'),(14,'shijin','123456','史进',1,'13309090014',2,10600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2002-08-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:01'),(15,'sunerniang','123456','孙二娘',2,'13309090015',2,10900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-05-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:03'),(16,'luzhishen','123456','鲁智深',1,'13309090016',2,9600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2010-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:05'),(17,'liying','12345678','李应',1,'13309090017',1,5800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-03-21',1,'2023-10-20 16:35:33','2023-10-20 16:36:07'),(18,'shiqian','123456','时迁',1,'13309090018',2,10200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:09'),(19,'gudasao','123456','顾大嫂',2,'13309090019',2,10500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:11'),(20,'ruanxiaoer','123456','阮小二',1,'13309090020',2,10800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2018-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:36:13'),(21,'ruanxiaowu','123456','阮小五',1,'13309090021',5,5200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:15'),(22,'ruanxiaoqi','123456','阮小七',1,'13309090022',5,5500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2016-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:17'),(23,'ruanji','123456','阮籍',1,'13309090023',5,5800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:19'),(24,'tongwei','123456','童威',1,'13309090024',5,5000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2006-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:21'),(25,'tongmeng','123456','童猛',1,'13309090025',5,4800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2002-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:36:23'),(26,'yanshun','123456','燕顺',1,'13309090026',5,5400,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-01-01',3,'2023-10-20 16:35:33','2023-11-08 22:12:46'),(27,'lijun','123456','李俊',1,'13309090027',2,6600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2004-01-01',2,'2023-10-20 16:35:33','2023-11-16 17:56:59'),(30,'liyun','123456','李云',1,'13309090030',NULL,NULL,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2020-03-01',NULL,'2023-10-20 16:35:33','2023-10-20 16:36:31'),(36,'linghuchong','123456','令狐冲',1,'18809091212',2,6800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2023-10-19',2,'2023-10-20 20:44:54','2023-11-09 09:41:04'),(44,'Steven','123456','梁耀匀',1,'15363143898',1,10000,'https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/a14f9e0f-bdc9-412b-bb9c-191b0698eed2.png','2026-02-11',12,'2026-02-11 15:55:39','2026-02-11 15:55:39');
/*!40000 ALTER TABLE `emp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_expr`
--

DROP TABLE IF EXISTS `emp_expr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_expr` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `emp_id` int unsigned DEFAULT NULL COMMENT '员工ID',
  `begin` date DEFAULT NULL COMMENT '开始时间',
  `end` date DEFAULT NULL COMMENT '结束时间',
  `company` varchar(50) DEFAULT NULL COMMENT '公司名称',
  `job` varchar(50) DEFAULT NULL COMMENT '职位',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工作经历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_expr`
--

LOCK TABLES `emp_expr` WRITE;
/*!40000 ALTER TABLE `emp_expr` DISABLE KEYS */;
INSERT INTO `emp_expr` VALUES (4,44,'1982-02-10','2001-06-13','cillum','sint in'),(7,45,'2023-02-02','2024-02-02','xxx科技有限公司','经理'),(8,45,'2024-02-03','2025-02-02','字节','Java开发'),(15,44,'2024-02-04','2026-01-01','小米','Java后端');
/*!40000 ALTER TABLE `emp_expr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_log`
--

DROP TABLE IF EXISTS `emp_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `info` varchar(2000) DEFAULT NULL COMMENT '日志信息',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_log`
--

LOCK TABLES `emp_log` WRITE;
/*!40000 ALTER TABLE `emp_log` DISABLE KEYS */;
INSERT INTO `emp_log` VALUES (4,'2026-01-27 12:51:11','新增员工：Emp(id=49, username=ccccc, password=null, name=ccccc, gender=1, phone=13445564567, job=null, salary=null, image=, entryDate=null, deptId=null, createTime=2026-01-27T12:51:11.397549700, updateTime=2026-01-27T12:51:11.397549700, deptName=null, exprList=[])'),(5,'2026-01-27 19:39:55','新增员工：Emp(id=50, username=cola, password=null, name=李可乐, gender=1, phone=13824562132, job=3, salary=100000, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/01/5acb6a9b-309e-4743-90c4-426db043b9ee.png, entryDate=2026-01-01, deptId=7, createTime=2026-01-27T19:39:55.233210800, updateTime=2026-01-27T19:39:55.233210800, deptName=null, exprList=[EmpExpr(id=null, empId=50, begin=2026-01-01, end=2026-01-03, company=java科技, job=java开发)])'),(6,'2026-02-09 17:42:52','新增员工：Emp(id=null, username=ererer, password=null, name=wrrer, gender=1, phone=1111111111111, job=1, salary=45444, image=, entryDate=null, deptId=null, createTime=2026-02-09T17:42:51.576138, updateTime=2026-02-09T17:42:51.576138, deptName=null, exprList=[EmpExpr(id=null, empId=null, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(7,'2026-02-09 17:43:22','新增员工：Emp(id=37, username=ererer, password=null, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=, entryDate=null, deptId=null, createTime=2026-02-09T17:43:21.617908800, updateTime=2026-02-09T17:43:21.617908800, deptName=null, exprList=[EmpExpr(id=null, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(8,'2026-02-09 18:47:04','新增员工：Emp(id=37, username=ererer, password=123456, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=, entryDate=null, deptId=null, createTime=2026-02-09T18:47:04.249107800, updateTime=2026-02-09T18:47:04.249107800, deptName=null, exprList=[EmpExpr(id=9, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(9,'2026-02-09 18:47:38','新增员工：Emp(id=37, username=ererer, password=123456, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/15497afb-6336-470b-8413-e33f53d9a32e.png, entryDate=null, deptId=null, createTime=2026-02-09T18:47:37.666574200, updateTime=2026-02-09T18:47:37.666574200, deptName=null, exprList=[EmpExpr(id=9, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(10,'2026-02-09 18:47:55','新增员工：Emp(id=37, username=ererer, password=123456, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:47:55.212722200, updateTime=2026-02-09T18:47:55.212722200, deptName=null, exprList=[EmpExpr(id=9, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(11,'2026-02-09 18:48:05','新增员工：Emp(id=37, username=erere, password=123456, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:05.368257800, updateTime=2026-02-09T18:48:05.368257800, deptName=null, exprList=[EmpExpr(id=9, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(12,'2026-02-09 18:48:13','新增员工：Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=11111111119, job=1, salary=45444, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:13.449556700, updateTime=2026-02-09T18:48:13.449556700, deptName=null, exprList=[EmpExpr(id=9, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])'),(13,'2026-02-09 19:48:44','新增员工：Emp(id=43, username=bochii, password=null, name=波奇, gender=2, phone=13380805230, job=null, salary=null, image=, entryDate=null, deptId=null, createTime=2026-02-09T19:48:43.945298900, updateTime=2026-02-09T19:48:43.945298900, deptName=null, exprList=[])'),(14,'2026-02-11 15:55:39','新增员工：Emp(id=44, username=Steven, password=null, name=梁耀匀, gender=1, phone=15363143898, job=1, salary=10000, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/a14f9e0f-bdc9-412b-bb9c-191b0698eed2.png, entryDate=2026-02-11, deptId=12, createTime=2026-02-11T15:55:39.283229800, updateTime=2026-02-11T15:55:39.283229800, deptName=null, exprList=[EmpExpr(id=null, empId=44, begin=2024-02-04, end=2026-01-01, company=小米, job=Java后端)])');
/*!40000 ALTER TABLE `emp_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_login_log`
--

DROP TABLE IF EXISTS `emp_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_login_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(20) DEFAULT NULL COMMENT '用户名',
  `password` varchar(32) DEFAULT NULL COMMENT '密码',
  `login_time` datetime DEFAULT NULL COMMENT '登录时间',
  `is_success` tinyint unsigned DEFAULT NULL COMMENT '是否成功, 1:成功, 0:失败',
  `jwt` varchar(1000) DEFAULT NULL COMMENT 'JWT令牌',
  `cost_time` bigint unsigned DEFAULT NULL COMMENT '耗时, 单位:ms',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='登录日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_login_log`
--

LOCK TABLES `emp_login_log` WRITE;
/*!40000 ALTER TABLE `emp_login_log` DISABLE KEYS */;
INSERT INTO `emp_login_log` VALUES (1,'songjiang','123456','2026-02-01 18:05:38',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzY5OTQzOTM3LCJpYXQiOjE3Njk5NDAzMzcsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.L91HdY6J2T1ga_TBwJNdJUI0umiXmzZaq8jBkxKMhd8',60),(2,'songjiang','123456','2026-02-09 19:04:38',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjM4Njc3LCJpYXQiOjE3NzA2MzUwNzcsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.GxZbYn8bAzmK5eCr05X7oxfaNa8c4CwkwVNkwurhWNE',73),(3,'songjiang','123','2026-02-09 21:10:15',0,NULL,5),(4,'songjiang','123456','2026-02-09 21:10:22',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjQ2MjIxLCJpYXQiOjE3NzA2NDI2MjEsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.cwiQJoCftlBiKlNF9jXkRKq_Rc6EYgvJABgmhzoRChE',26),(5,'songjiang','1234567','2026-02-09 21:12:50',0,NULL,2),(6,'songjiang','123456','2026-02-09 21:12:58',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjQ2Mzc3LCJpYXQiOjE3NzA2NDI3NzcsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.dOogoAri_y1Az1M5mm4_Fubws3cdYnU7fFIFpDMNfIY',2),(7,'songjiang','123456','2026-02-09 23:39:53',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjU1MTkyLCJpYXQiOjE3NzA2NTE1OTIsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.lSWxI4yvsJ2L_wn024S1n0Rt0oCijuotXFr-oZRZA2o',10),(8,'songjiang','123456','2026-02-09 23:52:49',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjU1OTY5LCJpYXQiOjE3NzA2NTIzNjksInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.l8mOw-8XPL3xhLYVB43zGP376mxYzHoxNDOPCmw0nsI',2),(9,'songjiang','123456','2026-02-09 23:55:44',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjU2MTQzLCJpYXQiOjE3NzA2NTI1NDMsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.ZaGu3oevCz2GgbNrhpWOY_jaYRyrxd1BvRjr_Miux6s',3),(10,'linchong','123456','2026-02-09 23:56:11',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDY1NjE3MSwiaWF0IjoxNzcwNjUyNTcxLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.LWHodN1ZHxsyEcf-2XcEJ6rWftAnbLuBIstky-ngJSA',2),(11,'songjiang','123456','2026-02-10 00:14:52',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjU3MjkxLCJpYXQiOjE3NzA2NTM2OTEsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.Z7IIWx-5Tstv8fKCmnJ-fC0940WNsOr5MtON1wrFPhk',2),(12,'songjiang','123456','2026-02-10 01:22:13',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNjYxMzMzLCJpYXQiOjE3NzA2NTc3MzMsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.lOMKsPGTMmjT56zHFOvmVfKx_IdvCVJ9_JPxu5UkmU8',3),(13,'linchong','123456','2026-02-10 01:28:52',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDY2MTczMSwiaWF0IjoxNzcwNjU4MTMxLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.9gLOQovaMBN3f86WWw5N_4V-gf7s79siObUPrTdI22U',2),(14,'songjiang','123456','2026-02-10 14:21:19',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzA4MDc4LCJpYXQiOjE3NzA3MDQ0NzgsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0._US5khAsd6BArdABsMr7qw2Ncv0Ja-J05pOsy5sI5g4',8),(15,'songjiang','123456','2026-02-10 15:24:31',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzExODcxLCJpYXQiOjE3NzA3MDgyNzEsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.eMVmQcy4pOeeQ25tuLn48DV7ifjpuI2YgCdwf-da85E',214),(16,'songjiang','123456','2026-02-10 16:10:38',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzE0NjM3LCJpYXQiOjE3NzA3MTEwMzcsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.7pZKaJB6__O28KcetT3vDhzj5dSXfWZS6ftIhtN5PWU',2),(17,'songjiang','123456','2026-02-10 16:27:32',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzE1NjUyLCJpYXQiOjE3NzA3MTIwNTIsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.E6ueDYmr01UCfgOWedB_CIwnTeCMIb8PzzKxHpNVEZA',2),(18,'songjiang','123456','2026-02-10 17:38:29',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzE5OTA5LCJpYXQiOjE3NzA3MTYzMDksInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.Rhp3TJrKO-swlfkz4iSr8eSn6ZAjN8JmQx6rkFr_VIg',3),(19,'songjiang','123456','2026-02-10 19:00:44',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzI0ODQ0LCJpYXQiOjE3NzA3MjEyNDQsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.p6M49JG70EP6e2Q2-MeFzUtpN0N31gXi0Ew76jPAb9Q',3),(20,'songjiang','123456','2026-02-10 20:04:27',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzI4NjY3LCJpYXQiOjE3NzA3MjUwNjcsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.TqAQN5dKpB1IYzO5E1iREQuFuXkyVpaK0vpcRggFdyU',3),(21,'linchong','123456','2026-02-10 20:07:23',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDcyODg0MywiaWF0IjoxNzcwNzI1MjQzLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.mfkeBig9zH5fxonKYOBPEtPUpiVne31C-DtLzw1_eNg',2),(22,'linchong','123456','2026-02-11 00:24:41',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDc0NDI4MSwiaWF0IjoxNzcwNzQwNjgxLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.6149l2LJwFQkC63Z5bNuSE-nM6GCJT3nYn0zXM9fAJI',3),(23,'songjiang','123456','2026-02-11 01:25:22',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzQ3OTIyLCJpYXQiOjE3NzA3NDQzMjIsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.Wk0uegRJzWraMBTB_dbZ6aRAnwEVw7hCIcjdReEZ-YM',2),(24,'linchong','1234565','2026-02-11 02:01:16',0,NULL,1),(25,'linchong','123456','2026-02-11 02:01:20',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDc1MDA4MCwiaWF0IjoxNzcwNzQ2NDgwLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.YdLbigqqbxyPzl23nCLnC0LlBRAJf1gDFHhxlucKMck',1),(26,'linchong','123456','2026-02-11 02:34:23',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDc1MjA2MiwiaWF0IjoxNzcwNzQ4NDYyLCJ1c2VybmFtZSI6ImxpbmNob25nIn0.O-3tkRcA6hKWALLVdNPZhNAGjEDlXn1Rj11smeWBAVE',2),(27,'songjiang','123456','2026-02-11 12:18:07',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzg3MDg2LCJpYXQiOjE3NzA3ODM0ODYsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.HaxZ4o3FxbAbI72aF6Eb5OeHTr9UyYyMYRcM-zrtS44',338),(28,'songjiang','123456','2026-02-11 14:17:03',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzk0MjIzLCJpYXQiOjE3NzA3OTA2MjMsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.mKaLn8giGXAv1x42q9c0mG-vGTCTb11SUIaJ4YCDTmA',0),(29,'songjiang','123456','2026-02-11 15:21:49',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwNzk4MTA4LCJpYXQiOjE3NzA3OTQ1MDgsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.iRm2DT52PiHLafPgWMkeOwRAdaVE53QD4lnMyhcRyzI',1),(30,'songjiang','123456','2026-02-11 16:53:55',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwODAzNjM0LCJpYXQiOjE3NzA4MDAwMzQsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.RCoxe436h_J8t0IRdvesN4P_tfdaMIlSn5ocOHLUJHw',0),(31,'songjiang','123456','2026-02-11 16:57:47',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwODAzODY2LCJpYXQiOjE3NzA4MDAyNjYsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.4E4fqmdYD3o7XL06ZMXut0KjN0aVKREknzbP0ttmDbw',0),(32,'songjiang','123456','2026-02-11 17:01:52',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwODAwNTcyLCJpYXQiOjE3NzA4MDA1MTIsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.OptR_lBeqVKtfMz3GWfsF_UE1SqBXi2AfYtQjGTm__c',8),(33,'songjiang','123456','2026-02-11 17:03:45',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwiZXhwIjoxNzcwODAwNjg0LCJpYXQiOjE3NzA4MDA2MjQsInVzZXJuYW1lIjoic29uZ2ppYW5nIn0.2rAxauDHpHjU7JiNiiaYOvjkM9EcEI8ZxsOvdMCbkPU',8),(34,'linchong','123456','2026-02-11 17:21:48',1,'eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsImV4cCI6MTc3MDgwNTMwNywiaWF0IjoxNzcwODAxNzA3LCJ1c2VybmFtZSI6ImxpbmNob25nIn0.DwUTC3UX8DI9j8EET5krkwPsBJDF9-MYEEZ6Nq9ChBc',57);
/*!40000 ALTER TABLE `emp_login_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operate_log`
--

DROP TABLE IF EXISTS `operate_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operate_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `operate_emp_id` int unsigned DEFAULT NULL COMMENT '操作人ID',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `class_name` varchar(100) DEFAULT NULL COMMENT '操作的类名',
  `method_name` varchar(100) DEFAULT NULL COMMENT '操作的方法名',
  `method_params` varchar(2000) DEFAULT NULL COMMENT '方法参数',
  `return_value` varchar(2000) DEFAULT NULL COMMENT '返回值',
  `cost_time` bigint unsigned DEFAULT NULL COMMENT '方法执行耗时, 单位:ms',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operate_log`
--

LOCK TABLES `operate_log` WRITE;
/*!40000 ALTER TABLE `operate_log` DISABLE KEYS */;
INSERT INTO `operate_log` VALUES (1,2,'2026-02-01 13:02:31','com.itheima.controller.DeptController','add','[Dept(id=null, name=5678, createTime=2026-02-01T13:02:30.773801200, updateTime=2026-02-01T13:02:30.773801200)]','{\"code\":1,\"msg\":\"success\"}',10),(2,2,'2026-02-01 13:02:36','com.itheima.controller.DeptController','updateById','[Dept(id=8, name=56781234, createTime=2026-02-01T13:02:31, updateTime=2026-02-01T13:02:35.773255200)]','{\"code\":1,\"msg\":\"success\"}',4),(3,2,'2026-02-01 13:02:38','com.itheima.controller.DeptController','delete','[8]','{\"code\":1,\"msg\":\"success\"}',5),(4,10,'2026-02-01 15:59:11','com.itheima.controller.DeptController','add','[Ljava.lang.Object;@496ebdf1','Result(code=1, msg=success, data=null)',11),(5,10,'2026-02-01 15:59:15','com.itheima.controller.DeptController','updateById','[Ljava.lang.Object;@6a032573','Result(code=1, msg=success, data=null)',5),(6,10,'2026-02-01 15:59:17','com.itheima.controller.DeptController','delete','[Ljava.lang.Object;@370c1d0f','Result(code=1, msg=success, data=null)',4),(7,9,'2026-02-01 16:02:07','com.itheima.controller.DeptController','add','[Dept(id=null, name=xxxddd, createTime=2026-02-01T16:02:06.537766900, updateTime=2026-02-01T16:02:06.537766900)]','Result(code=1, msg=success, data=null)',6),(8,9,'2026-02-01 16:02:10','com.itheima.controller.DeptController','updateById','[Dept(id=10, name=xxxdddccc, createTime=2026-02-01T16:02:07, updateTime=2026-02-01T16:02:10.169473900)]','Result(code=1, msg=success, data=null)',4),(9,9,'2026-02-01 16:02:13','com.itheima.controller.DeptController','delete','[10]','Result(code=1, msg=success, data=null)',3),(10,NULL,'2026-02-06 01:52:35','com.itheima.controller.DeptController','add','[Dept(id=null, name=计算机学部, createTime=2026-02-06T01:52:35.280016400, updateTime=2026-02-06T01:52:35.280016400)]','{\"code\":1,\"msg\":\"success\"}',16),(11,NULL,'2026-02-06 01:56:50','com.itheima.controller.DeptController','add','[Dept(id=null, name=软件学部, createTime=2026-02-06T01:56:49.880262300, updateTime=2026-02-06T01:56:49.880262300)]','{\"code\":1,\"msg\":\"success\"}',6),(12,NULL,'2026-02-06 02:08:50','com.itheima.controller.DeptController','add','[Dept(id=null, name=, createTime=2026-02-06T02:08:49.779904100, updateTime=2026-02-06T02:08:49.779904100)]','{\"code\":1,\"msg\":\"success\"}',8),(13,NULL,'2026-02-06 02:35:38','com.itheima.controller.DeptController','add','[Dept(id=null, name=666, createTime=2026-02-06T02:35:38.130131900, updateTime=2026-02-06T02:35:38.130131900)]','{\"code\":1,\"msg\":\"success\"}',12),(14,NULL,'2026-02-06 16:08:09','com.itheima.controller.DeptController','add','[Dept(id=16, name=666000, createTime=2026-02-06T16:08:08.425099, updateTime=2026-02-06T16:08:08.425099)]','{\"code\":1,\"msg\":\"success\"}',26),(15,NULL,'2026-02-06 16:09:30','com.itheima.controller.DeptController','add','[Dept(id=16, name=666999, createTime=2026-02-06T16:09:30.113874100, updateTime=2026-02-06T16:09:30.113874100)]','{\"code\":1,\"msg\":\"success\"}',8),(16,NULL,'2026-02-06 16:15:06','com.itheima.controller.DeptController','updateById','[Dept(id=19, name=666777, createTime=2026-02-06T16:09:30, updateTime=2026-02-06T16:15:05.619628)]','{\"code\":1,\"msg\":\"success\"}',26),(17,NULL,'2026-02-06 16:15:20','com.itheima.controller.DeptController','updateById','[Dept(id=19, name=698, createTime=2026-02-06T16:09:30, updateTime=2026-02-06T16:15:19.756161800)]','{\"code\":1,\"msg\":\"success\"}',7),(18,NULL,'2026-02-06 16:28:10','com.itheima.controller.DeptController','delete','[15]','{\"code\":1,\"msg\":\"success\"}',28),(19,NULL,'2026-02-06 16:33:53','com.itheima.controller.DeptController','delete','[19]','{\"code\":1,\"msg\":\"success\"}',2),(20,NULL,'2026-02-06 16:33:56','com.itheima.controller.DeptController','delete','[17]','{\"code\":1,\"msg\":\"success\"}',3),(21,NULL,'2026-02-06 16:33:57','com.itheima.controller.DeptController','delete','[16]','{\"code\":1,\"msg\":\"success\"}',2),(22,NULL,'2026-02-09 17:43:22','com.itheima.controller.EmpController','save','[Emp(id=37, username=ererer, password=null, name=wrrer, gender=1, phone=11111111111, job=1, salary=45444, image=, entryDate=null, deptId=null, createTime=2026-02-09T17:43:21.617908800, updateTime=2026-02-09T17:43:21.617908800, deptName=null, exprList=[EmpExpr(id=null, empId=37, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',27),(23,NULL,'2026-02-09 18:48:13','com.itheima.controller.EmpController','save','[Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=11111111119, job=1, salary=45444, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:13.449556700, updateTime=2026-02-09T18:48:13.449556700, deptName=null, exprList=[EmpExpr(id=9, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',10),(24,2,'2026-02-09 19:06:13','com.itheima.controller.EmpController','update','[Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=11111111119, job=1, salary=454445, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:13, updateTime=2026-02-09T19:06:13.081958400, deptName=null, exprList=[EmpExpr(id=10, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',27),(25,NULL,'2026-02-09 19:16:32','com.itheima.controller.EmpController','update','[Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=13828678927, job=1, salary=4544456, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:13, updateTime=2026-02-09T19:16:32.366164400, deptName=null, exprList=[EmpExpr(id=11, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',18),(26,NULL,'2026-02-09 19:17:11','com.itheima.controller.EmpController','update','[Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=13828678928, job=1, salary=4544456, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=null, deptId=null, createTime=2026-02-09T18:48:13, updateTime=2026-02-09T19:17:11.323123600, deptName=null, exprList=[EmpExpr(id=12, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',8),(27,NULL,'2026-02-09 19:21:25','com.itheima.controller.EmpController','update','[Emp(id=42, username=erere, password=123456, name=wrrer, gender=1, phone=13828678928, job=1, salary=4544456, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/fabb1b0c-bf33-4898-88f8-d7a97405d1e1.png, entryDate=2026-02-02, deptId=null, createTime=2026-02-09T18:48:13, updateTime=2026-02-09T19:21:25.193332200, deptName=null, exprList=[EmpExpr(id=13, empId=42, begin=2026-02-04, end=2026-03-07, company=sdfs, job=3434)])]','{\"code\":1,\"msg\":\"success\"}',10),(28,NULL,'2026-02-09 19:48:44','com.itheima.controller.EmpController','save','[Emp(id=43, username=bochii, password=null, name=波奇, gender=2, phone=13380805230, job=null, salary=null, image=, entryDate=null, deptId=null, createTime=2026-02-09T19:48:43.945298900, updateTime=2026-02-09T19:48:43.945298900, deptName=null, exprList=[])]','{\"code\":1,\"msg\":\"success\"}',11),(29,NULL,'2026-02-09 19:53:24','com.itheima.controller.EmpController','update','[Emp(id=43, username=bochii, password=123456, name=波奇, gender=2, phone=13380805237, job=null, salary=null, image=, entryDate=null, deptId=null, createTime=2026-02-09T19:48:44, updateTime=2026-02-09T19:53:24.180783700, deptName=null, exprList=[])]','{\"code\":1,\"msg\":\"success\"}',5),(30,NULL,'2026-02-09 20:05:13','com.itheima.controller.EmpController','delete','[[42]]','{\"code\":1,\"msg\":\"success\"}',10),(31,NULL,'2026-02-09 20:05:17','com.itheima.controller.EmpController','delete','[[37]]','{\"code\":1,\"msg\":\"success\"}',7),(32,NULL,'2026-02-09 20:42:27','com.itheima.controller.EmpController','delete','[[43, 28]]','{\"code\":1,\"msg\":\"success\"}',16),(33,2,'2026-02-10 15:25:17','com.itheima.controller.ClazzController','add','[Clazz(id=null, name=计科3, room=345, beginDate=2026-02-10, endDate=2026-02-21, masterId=27, subject=1, createTime=2026-02-10T15:25:16.752736, updateTime=2026-02-10T15:25:16.752736, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',12),(34,2,'2026-02-10 16:29:13','com.itheima.controller.ClazzController','add','[Clazz(id=null, name=极客3班, room=456, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:12.779677300, updateTime=2026-02-10T16:29:12.779677300, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',7),(35,2,'2026-02-10 18:07:34','com.itheima.controller.ClazzController','updateClazz','[Clazz(id=8, name=极客4班, room=456, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:13, updateTime=2026-02-10T18:07:34.376477300, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',8),(36,2,'2026-02-10 18:09:20','com.itheima.controller.ClazzController','updateClazz','[Clazz(id=8, name=极客4班, room=456, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:13, updateTime=2026-02-10T18:09:19.724605600, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',9),(37,2,'2026-02-10 18:09:34','com.itheima.controller.ClazzController','updateClazz','[Clazz(id=8, name=极客49班, room=465, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:13, updateTime=2026-02-10T18:09:34.403065300, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',3),(38,2,'2026-02-10 18:09:41','com.itheima.controller.ClazzController','updateClazz','[Clazz(id=8, name=极客49班, room=, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:13, updateTime=2026-02-10T18:09:41.419417200, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',8),(39,2,'2026-02-10 18:10:10','com.itheima.controller.ClazzController','updateClazz','[Clazz(id=8, name=极客49班, room=456, beginDate=2026-02-10, endDate=2026-02-28, masterId=27, subject=1, createTime=2026-02-10T16:29:13, updateTime=2026-02-10T18:10:10.435406300, masterName=null, status=null)]','{\"code\":1,\"msg\":\"success\"}',8),(40,2,'2026-02-10 18:20:05','com.itheima.controller.ClazzController','deleteClazz','[8]','{\"code\":1,\"msg\":\"success\"}',21),(41,2,'2026-02-10 18:21:12','com.itheima.controller.ClazzController','deleteClazz','[7]','{\"code\":1,\"msg\":\"success\"}',8),(42,10,'2026-02-11 01:04:32','com.itheima.controller.StudentController','save','[Student(id=null, name=abcd, no=2023213106, gender=1, phone=11111111111, idCard=222222111111113333, isCollege=1, address=qwdwfwf, degree=1, graduationDate=2026-02-12, clazzId=1, violationCount=null, violationScore=null, createTime=2026-02-11T01:04:31.599342800, updateTime=2026-02-11T01:04:31.599342800, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',10),(43,2,'2026-02-11 01:28:45','com.itheima.controller.StudentController','save','[Student(id=null, name=张晓明, no=1234432132, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=null, violationScore=null, createTime=2026-02-11T01:28:44.691013300, updateTime=2026-02-11T01:28:44.691013300, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',3),(44,2,'2026-02-11 01:57:11','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=1234432130, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T01:57:11.343051800, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',4),(45,2,'2026-02-11 01:57:16','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=1234432139, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T01:57:16.491609300, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',8),(46,2,'2026-02-11 01:57:42','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2023213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T01:57:42.043667500, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',8),(47,2,'2026-02-11 01:59:56','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2024213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T01:59:56.387300300, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',9),(48,10,'2026-02-11 02:01:39','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2025213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T02:01:38.774776600, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',7),(49,2,'2026-02-11 02:05:20','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2026213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T02:05:20.247043800, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',3),(50,2,'2026-02-11 02:05:32','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2026213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T02:05:31.862133300, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',4),(51,2,'2026-02-11 02:06:36','com.itheima.controller.StudentController','update','[Student(id=21, name=张晓明, no=2025213111, gender=1, phone=13324243535, idCard=440904200012300430, isCollege=0, address=小北区432号789, degree=1, graduationDate=2026-02-27, clazzId=1, violationCount=0, violationScore=0, createTime=2026-02-11T01:28:45, updateTime=2026-02-11T02:06:35.596033900, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',4),(52,2,'2026-02-11 02:17:17','com.itheima.controller.StudentController','delete','[[20]]','{\"code\":1,\"msg\":\"success\"}',5),(53,2,'2026-02-11 02:18:52','com.itheima.controller.StudentController','delete','[[21]]','{\"code\":1,\"msg\":\"success\"}',4),(54,10,'2026-02-11 02:41:10','com.itheima.controller.StudentController','update','[Student(id=19, name=梁耀匀Steven, no=2023213107, gender=1, phone=15363143897, idCard=440902200410090479, isCollege=0, address=nowhereeeeee, degree=5, graduationDate=2027-06-29, clazzId=5, violationCount=3, violationScore=1, createTime=2026-01-29T17:41:06, updateTime=2026-02-11T02:41:09.747332100, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',3),(55,10,'2026-02-11 02:41:50','com.itheima.controller.StudentController','update','[Student(id=19, name=梁耀匀Steven, no=2023213107, gender=1, phone=15363143897, idCard=440902200410090479, isCollege=0, address=nowhereeeeee, degree=5, graduationDate=2027-06-29, clazzId=5, violationCount=3, violationScore=1, createTime=2026-01-29T17:41:06, updateTime=2026-02-11T02:41:50.226560, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',7),(56,10,'2026-02-11 02:41:54','com.itheima.controller.StudentController','update','[Student(id=19, name=梁耀匀Steven, no=2023213107, gender=1, phone=15363143897, idCard=440902200410090479, isCollege=0, address=nowhereeeeee, degree=5, graduationDate=2027-06-29, clazzId=5, violationCount=3, violationScore=1, createTime=2026-01-29T17:41:06, updateTime=2026-02-11T02:41:54.058923100, clazzName=null)]','{\"code\":1,\"msg\":\"success\"}',4),(57,2,'2026-02-11 15:55:39','com.itheima.controller.EmpController','save','[Emp(id=44, username=Steven, password=null, name=梁耀匀, gender=1, phone=15363143898, job=1, salary=10000, image=https://java-ai-lyy.oss-cn-shenzhen.aliyuncs.com/2026/02/a14f9e0f-bdc9-412b-bb9c-191b0698eed2.png, entryDate=2026-02-11, deptId=12, createTime=2026-02-11T15:55:39.283229800, updateTime=2026-02-11T15:55:39.283229800, deptName=null, exprList=[EmpExpr(id=null, empId=44, begin=2024-02-04, end=2026-01-01, company=小米, job=Java后端)])]','{\"code\":1,\"msg\":\"success\"}',43);
/*!40000 ALTER TABLE `operate_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `no` char(10) NOT NULL COMMENT '学号',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1: 男, 2: 女',
  `phone` varchar(11) NOT NULL COMMENT '手机号',
  `id_card` char(18) NOT NULL COMMENT '身份证号',
  `is_college` tinyint unsigned NOT NULL COMMENT '是否来自于院校, 1:是, 0:否',
  `address` varchar(100) DEFAULT NULL COMMENT '联系地址',
  `degree` tinyint unsigned DEFAULT NULL COMMENT '最高学历, 1:初中, 2:高中, 3:大专, 4:本科, 5:硕士, 6:博士',
  `graduation_date` date DEFAULT NULL COMMENT '毕业时间',
  `clazz_id` int unsigned NOT NULL COMMENT '班级ID, 关联班级表ID',
  `violation_count` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪次数',
  `violation_score` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪扣分',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `no` (`no`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `id_card` (`id_card`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='学员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'段誉','2022000001',1,'18800000001','110120000300200001',1,'北京市昌平区建材城西路1号',1,'2021-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-15 16:20:59'),(2,'萧峰','2022000002',1,'18800210003','110120000300200002',1,'北京市昌平区建材城西路2号',2,'2022-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(3,'虚竹','2022000003',1,'18800013001','110120000300200003',1,'北京市昌平区建材城西路3号',2,'2024-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(4,'萧远山','2022000004',1,'18800003211','110120000300200004',1,'北京市昌平区建材城西路4号',3,'2024-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(5,'阿朱','2022000005',2,'18800160002','110120000300200005',1,'北京市昌平区建材城西路5号',4,'2020-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(6,'阿紫','2022000006',2,'18800000034','110120000300200006',1,'北京市昌平区建材城西路6号',4,'2021-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(7,'游坦之','2022000007',1,'18800000067','110120000300200007',1,'北京市昌平区建材城西路7号',4,'2022-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(8,'康敏','2022000008',2,'18800000077','110120000300200008',1,'北京市昌平区建材城西路8号',5,'2024-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(9,'徐长老','2022000009',1,'18800000341','110120000300200009',1,'北京市昌平区建材城西路9号',3,'2024-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(10,'云中鹤','2022000010',1,'18800006571','110120000300200010',1,'北京市昌平区建材城西路10号',2,'2020-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(13,'耶律洪基','2022000013',1,'18800008901','110120000300200013',1,'北京市昌平区建材城西路13号',4,'2024-07-06',2,1,2,'2024-11-14 21:22:19','2026-02-11 02:36:13'),(14,'天山童姥','2022000014',2,'18800009201','110120000300200014',1,'北京市昌平区建材城西路14号',4,'2024-07-01',1,1,3,'2024-11-14 21:22:19','2026-02-11 02:37:05'),(15,'刘竹庄','2022000015',1,'18800009401','110120000300200015',1,'北京市昌平区建材城西路15号',3,'2020-07-01',4,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(16,'李春来','2022000016',1,'18800008501','110120000300200016',1,'北京市昌平区建材城西路16号',4,'2021-07-01',4,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(17,'王语嫣','2022000017',2,'18800007601','110120000300200017',1,'北京市昌平区建材城西路17号',2,'2022-07-01',4,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(19,'梁耀匀Steven','2023213107',1,'15363143897','440902200410090479',0,'nowhereeeeee',5,'2027-06-29',5,3,1,'2026-01-29 17:41:06','2026-02-11 02:41:54');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-13 11:55:11
