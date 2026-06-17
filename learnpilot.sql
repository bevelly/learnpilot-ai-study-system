-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: learnpilot
-- ------------------------------------------------------
-- Server version	8.0.43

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

--
-- Table structure for table `problem_record`
--

DROP TABLE IF EXISTS `problem_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problem_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '题目记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目名称',
  `platform` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '平台：LeetCode、洛谷、牛客、HDU等',
  `problem_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '题目链接',
  `difficulty` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '难度：easy、medium、hard',
  `algorithm_tag` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '算法标签',
  `status` tinyint DEFAULT '0' COMMENT '状态：0未通过，1已通过，2需要复盘',
  `error_reason` text COLLATE utf8mb4_unicode_ci COMMENT '错误原因',
  `error_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '错因类型',
  `solution_note` text COLLATE utf8mb4_unicode_ci COMMENT '解题笔记',
  `is_favorite` tinyint DEFAULT '0' COMMENT '是否收藏：0否，1是',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problem_record`
--

LOCK TABLES `problem_record` WRITE;
/*!40000 ALTER TABLE `problem_record` DISABLE KEYS */;
INSERT INTO `problem_record` VALUES (1,1,'01背包问题','HDU','https://acm.hdu.edu.cn/showproblem.php?pid=2602','medium','动态规划,背包',2,'已理解倒序遍历原因','思路错误','01背包每个物品只能选一次，所以容量必须倒序，防止重复使用同一个物品。',1,'2026-06-06 18:55:32','2026-06-14 10:11:37'),(2,1,'Two Sum','LeetCode','https://leetcode.com/problems/two-sum','easy','哈希表',1,'',NULL,'用map存差值',1,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(3,1,'Reverse Linked List','LeetCode','https://leetcode.com/problems/reverse-linked-list','easy','链表',0,'指针指向错误','代码实现错误','三指针法',1,'2026-06-11 11:47:18','2026-06-14 10:11:37'),(4,2,'最长回文子串','洛谷','https://luogu.com.cn/problem/P1001','medium','动态规划',2,'dp方程未理解','状态定义错误','中心扩展法更好',1,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(5,3,'快速排序','HDU','http://acm.hdu.edu.cn/showproblem.php?pid=1000','medium','排序',1,'',NULL,'基准选择优化',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(6,4,'LRU Cache','LeetCode','https://leetcode.com/problems/lru-cache','medium','设计',1,'',NULL,'双向链表+哈希',1,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(7,5,'Dijkstra算法','洛谷','https://luogu.com.cn/problem/P2002','hard','图论',0,'优先队列未优化','时间复杂度错误','',0,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(8,6,'合并两个有序数组','牛客','https://www.nowcoder.com/practice/...','easy','双指针',1,'',NULL,'从后往前填',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(9,7,'二叉树层序遍历','LeetCode','https://leetcode.com/problems/binary-tree-level-order-traversal','medium','树',2,'队列使用不熟','代码实现错误','BFS模板',1,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(10,8,'背包问题','洛谷','https://luogu.com.cn/problem/P3003','medium','DP',1,'',NULL,'一维数组优化',1,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(11,9,'N皇后','LeetCode','https://leetcode.com/problems/n-queens','hard','回溯',0,'剪枝条件遗漏','边界条件错误','',0,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(12,10,'字符串匹配','HDU','http://acm.hdu.edu.cn/showproblem.php?pid=1711','medium','KMP',0,'next数组计算错','记忆不熟','',0,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(13,11,'岛屿数量','LeetCode','https://leetcode.com/problems/number-of-islands','medium','DFS/BFS',1,'',NULL,'沉岛思想',1,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(14,12,'旋转数组最小数字','牛客','https://www.nowcoder.com/practice/...','easy','二分查找',1,'',NULL,'比较mid与右边界',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(15,13,'斐波那契数列','LeetCode','https://leetcode.com/problems/fibonacci-number','easy','递归/迭代',1,'',NULL,'可用矩阵快速幂',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(16,14,'全排列','洛谷','https://luogu.com.cn/problem/P4004','medium','回溯',2,'swap回溯未恢复','代码实现错误','next_permutation',0,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(17,15,'最小生成树','HDU','http://acm.hdu.edu.cn/showproblem.php?pid=1233','medium','图论',1,'',NULL,'Kruskal算法',1,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(18,16,'爬楼梯','LeetCode','https://leetcode.com/problems/climbing-stairs','easy','DP',1,'',NULL,'斐波那契变种',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(19,17,'括号生成','LeetCode','https://leetcode.com/problems/generate-parentheses','medium','回溯',0,'左右括号条件错','边界条件错误','',1,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(20,18,'拓扑排序','洛谷','https://luogu.com.cn/problem/P5005','medium','图论',2,'入度表未更新','思路错误','BFS实现',1,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(21,19,'最长递增子序列','牛客','https://www.nowcoder.com/practice/...','medium','DP/二分',1,'',NULL,'dp+二分优化',0,'2026-06-11 11:47:18','2026-06-11 11:47:18'),(22,20,'滑动窗口最大值','LeetCode','https://leetcode.com/problems/sliding-window-maximum','hard','队列',0,'未用单调队列','思路错误','',1,'2026-06-11 11:47:18','2026-06-14 10:11:38'),(23,1,'测试题目-两数之和','LeetCode','https://leetcode.cn/problems/two-sum/','easy','哈希表',2,NULL,NULL,NULL,0,'2026-06-14 09:25:39','2026-06-14 09:25:39'),(24,1,'二叉树的最大深度','LeetCode',NULL,'easy','二叉树',2,NULL,NULL,NULL,0,'2026-06-14 09:29:11','2026-06-14 09:29:11'),(25,1,'两数之和','LeetCode','https://leetcode.cn/problems/two-sum/','easy','哈希表',0,'没考虑到用哈希表优化，直接用了暴力循环','思路错误','哈希表存储已遍历元素，O(n)时间复杂度',0,'2026-06-14 10:08:55','2026-06-14 10:08:55'),(26,1,'最长回文子串','LeetCode','https://leetcode.cn/problems/longest-palindromic-substring/','medium','动态规划',2,'状态转移方程没写对，边界条件处理错误','状态定义错误','dp[i][j]表示s[i..j]是否为回文，从长度1开始递推',1,'2026-06-14 10:09:08','2026-06-14 10:09:08'),(27,1,'接雨水','LeetCode','https://leetcode.cn/problems/trapping-rain-water/','hard','双指针',0,'没想清楚左右指针的移动条件','思路错误','双指针从两端向中间移动，维护左右最大高度',0,'2026-06-14 10:09:16','2026-06-14 10:09:16'),(28,1,'合并两个有序链表','LeetCode','https://leetcode.cn/problems/merge-two-sorted-lists/','easy','链表',1,'','','递归合并，比较两个链表头节点，小的在前',0,'2026-06-14 10:09:23','2026-06-14 10:09:23'),(29,1,'二叉树的层序遍历','LeetCode','https://leetcode.cn/problems/binary-tree-level-order-traversal/','medium','二叉树',2,'BFS队列忘了判空，空节点也入队了','边界条件错误','BFS用队列，每层记录size，注意空节点不入队',0,'2026-06-14 10:09:30','2026-06-14 10:09:30'),(30,1,'爬楼梯','LeetCode','https://leetcode.cn/problems/climbing-stairs/','easy','动态规划',1,'','','dp[i]=dp[i-1]+dp[i-2]，本质是斐波那契',1,'2026-06-14 10:09:38','2026-06-14 10:09:38'),(31,1,'爬楼梯','LeetCode','https://leetcode.cn/problems/climbing-stairs/','easy','动态规划',1,'','','dp[i]=dp[i-1]+dp[i-2]，本质是斐波那契',1,'2026-06-14 10:09:43','2026-06-14 10:09:43'),(32,1,'全排列','LeetCode','https://leetcode.cn/problems/permutations/','medium','回溯',0,'回溯的剪枝条件写错了，导致重复结果','代码实现错误','用used数组标记已选元素，回溯时恢复现场',0,'2026-06-14 10:09:47','2026-06-14 10:09:47'),(33,1,'背包问题','HDU','http://acm.hdu.edu.cn/showproblem.php?pid=2602','medium','动态规划',2,'一维数组优化时内循环方向反了，0-1背包要倒序','记忆不熟','0-1背包倒序，完全背包正序，记住这个规律',1,'2026-06-14 10:09:56','2026-06-14 10:09:56');
/*!40000 ALTER TABLE `problem_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review_record`
--

DROP TABLE IF EXISTS `review_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '复盘记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `problem_id` bigint NOT NULL COMMENT '题目ID',
  `review_content` text COLLATE utf8mb4_unicode_ci COMMENT '复盘内容',
  `mastery_level` tinyint DEFAULT '1' COMMENT '掌握程度：1完全不会，2看懂但不会写，3能复现，4能独立写，5能举一反三',
  `next_review_time` datetime DEFAULT NULL COMMENT '下次复盘时间',
  `review_count` int DEFAULT '0' COMMENT '复盘次数',
  `status` tinyint DEFAULT '0' COMMENT '状态：0待复盘，1已完成',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_record`
--

LOCK TABLES `review_record` WRITE;
/*!40000 ALTER TABLE `review_record` DISABLE KEYS */;
INSERT INTO `review_record` VALUES (1,1,1,'哈希解法已掌握，尝试用双指针二刷',4,'2026-06-15 10:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(2,1,2,'还是不太懂，需要再练',2,'2026-06-16 09:23:40',3,1,'2026-06-11 11:47:30','2026-06-14 09:23:40'),(3,2,3,'DP状态转移方程理解加深，中心扩展法已实现',3,'2026-07-01 09:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(4,3,4,'快排模板可默写，随机化优化已加',4,'2026-06-20 16:00:00',2,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(5,4,5,'LRU实现完美，注意线程安全问题',5,'2026-08-01 11:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(6,5,6,'Dijkstra堆优化版本仍需练习',2,'2026-06-25 15:00:00',1,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(7,6,7,'双指针归并思路清晰，边界处理需注意',4,'2026-07-10 10:30:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(8,7,8,'BFS模板熟练，变种题需多练',3,'2026-07-05 08:00:00',2,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(9,8,9,'一维背包空间优化理解透彻',4,'2026-07-20 13:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(10,9,10,'N皇后剪枝策略还需梳理',2,'2026-06-30 17:00:00',1,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(11,10,11,'KMP next数组手动推导正确',3,'2026-07-15 12:00:00',2,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(12,11,12,'沉岛DFS写法熟练，BFS版本待写',4,'2026-08-05 09:30:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(13,12,13,'二分细节已掌握，注意等号处理',4,'2026-07-25 14:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(14,13,14,'矩阵快速幂已实现，性能提升明显',5,'2026-09-01 10:00:00',2,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(15,14,15,'回溯模板需巩固，swap恢复位置易错',2,'2026-07-10 11:00:00',1,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(16,15,16,'Kruskal并查集优化版本已掌握',4,'2026-08-10 15:30:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(17,16,17,'DP状态转移写错两次，需加强',2,'2026-07-05 16:00:00',2,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(18,17,18,'括号生成左右条件记忆口诀已总结',3,'2026-07-20 08:30:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(19,18,19,'拓扑排序BFS与DFS两种方法均实现',4,'2026-08-15 12:00:00',2,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(20,19,20,'LIS二分优化dp已理解，细节待巩固',3,'2026-07-30 10:00:00',1,1,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(21,20,20,'滑动窗口单调队列模板未形成肌肉记忆',2,'2026-06-20 17:00:00',1,0,'2026-06-11 11:47:30','2026-06-11 11:47:30'),(22,1,1,'第一次复盘',2,'2026-06-14 00:00:00',0,0,'2026-06-14 09:43:01','2026-06-14 09:43:01');
/*!40000 ALTER TABLE `review_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_plan`
--

DROP TABLE IF EXISTS `study_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '计划标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '计划描述',
  `start_date` date DEFAULT NULL COMMENT '开始日期',
  `end_date` date DEFAULT NULL COMMENT '结束日期',
  `priority` tinyint DEFAULT '2' COMMENT '优先级：1低，2中，3高',
  `status` tinyint DEFAULT '0' COMMENT '状态：0未开始，1进行中，2已完成，3已放弃',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_plan`
--

LOCK TABLES `study_plan` WRITE;
/*!40000 ALTER TABLE `study_plan` DISABLE KEYS */;
INSERT INTO `study_plan` VALUES (2,1,'两个月刷完动态规划','每天刷2道DP题，并复盘错题','2026-06-06','2026-08-06',3,1,'2026-06-06 16:56:55','2026-06-06 16:56:55'),(3,1,'算法入门','学习基础算法与数据结构','2026-05-01','2026-07-01',3,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(4,1,'Java进阶','深入理解JVM与并发编程','2026-06-01','2026-08-01',2,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(5,2,'前端冲刺','React与TypeScript专项','2026-04-15','2026-06-15',3,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(6,3,'数据库复习','MySQL与Redis重点','2026-03-01','2026-05-01',1,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(7,4,'操作系统','进程线程与内存管理','2026-05-10','2026-07-10',2,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(8,5,'网络协议','TCP/IP与HTTP详解','2026-06-01','2026-08-01',3,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(9,6,'设计模式','23种常用设计模式','2026-04-01','2026-06-01',2,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(10,7,'机器学习','监督学习与神经网络','2026-07-01','2026-09-01',1,3,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(11,8,'C++指针','智能指针与内存模型','2026-05-20','2026-06-20',3,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(12,9,'Python爬虫','Scrapy与反爬策略','2026-03-15','2026-04-15',2,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(13,10,'Linux命令','Shell脚本与系统管理','2026-06-10','2026-08-10',1,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(14,11,'数据结构','树、图与哈希表','2026-05-01','2026-07-01',3,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(15,12,'编译原理','词法分析与语法分析','2026-08-01','2026-10-01',2,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(16,13,'软件工程','敏捷开发与UML','2026-04-01','2026-06-01',1,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(17,14,'深度学习','CNN与RNN基础','2026-07-15','2026-09-15',3,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(18,15,'网络安全','Web漏洞与渗透测试','2026-05-01','2026-07-01',2,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(19,16,'算法强化','动态规划与贪心','2026-06-01','2026-08-01',3,1,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(20,17,'系统设计','高并发架构设计','2026-05-15','2026-07-15',2,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(21,18,'英语提升','技术文档阅读','2026-04-10','2026-06-10',1,2,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(22,19,'移动开发','Flutter与Dart','2026-06-01','2026-08-01',3,0,'2026-06-11 11:46:58','2026-06-11 11:46:58'),(23,20,'云计算','AWS与Docker实战','2026-07-01','2026-09-01',2,1,'2026-06-11 11:46:58','2026-06-11 11:46:58');
/*!40000 ALTER TABLE `study_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_task`
--

DROP TABLE IF EXISTS `study_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `plan_id` bigint DEFAULT NULL COMMENT '所属计划ID',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '任务描述',
  `task_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务类型',
  `task_date` date DEFAULT NULL COMMENT '任务日期',
  `deadline` datetime DEFAULT NULL COMMENT '截止时间',
  `status` tinyint DEFAULT '0' COMMENT '状态：0未完成，1已完成，2已延期',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_task`
--

LOCK TABLES `study_task` WRITE;
/*!40000 ALTER TABLE `study_task` DISABLE KEYS */;
INSERT INTO `study_task` VALUES (1,1,1,'刷两道动态规划题','重点理解状态转移方程','算法','2026-06-06','2026-06-06 23:59:00',0,'2026-06-06 16:57:15','2026-06-06 16:57:15'),(2,1,NULL,'完成3道01背包问题','来自HDU',NULL,'2026-06-11',NULL,0,'2026-06-11 10:04:24','2026-06-11 10:04:24'),(3,1,1,'学习数组排序','实现快速排序与归并排序','算法','2026-05-05','2026-05-10 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(4,1,1,'学习链表','单链表、双链表操作','算法','2026-05-12','2026-05-17 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(5,2,2,'配置Webpack','从零搭建React环境','前端','2026-06-05','2026-06-10 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(6,3,3,'Redis持久化','RDB与AOF对比','数据库','2026-04-01','2026-04-07 23:59:59',2,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(7,4,4,'进程调度算法','FCFS、SJF、RR模拟','OS','2026-05-15','2026-05-20 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(8,5,5,'TCP三次握手','抓包分析握手过程','网络','2026-06-10','2026-06-15 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(9,6,6,'单例模式实现','懒汉与饿汉线程安全','设计模式','2026-04-10','2026-04-15 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(10,7,7,'线性回归实战','用sklearn预测房价','ML','2026-07-05','2026-07-10 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(11,8,8,'unique_ptr用法','所有权转移与释放','C++','2026-05-25','2026-05-30 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(12,9,9,'Scrapy中间件','编写UA代理池','爬虫','2026-03-20','2026-03-25 23:59:59',2,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(13,10,10,'grep与awk','日志分析与统计','Linux','2026-06-15','2026-06-20 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(14,11,11,'二叉树遍历','前中后序递归与非递归','数据结构','2026-05-10','2026-05-15 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(15,12,12,'正则表达式','NFA与DFA转换','编译原理','2026-08-05','2026-08-10 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(16,13,13,'用例图绘制','图书馆系统用例','软工','2026-04-15','2026-04-20 23:59:59',2,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(17,14,14,'CNN卷积层','手写卷积前向传播','DL','2026-07-20','2026-07-25 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(18,15,15,'SQL注入实验','DVWA平台low级别','安全','2026-05-10','2026-05-15 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(19,16,16,'背包问题','0-1背包与完全背包','DP','2026-06-05','2026-06-10 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(20,17,17,'缓存设计','Redis缓存穿透与雪崩','架构','2026-06-01','2026-06-05 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(21,18,18,'翻译论文摘要','Attention Is All You Need','英语','2026-04-20','2026-04-25 23:59:59',1,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(22,19,19,'Flutter路由','命名路由与传参','移动端','2026-06-10','2026-06-15 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06'),(23,20,20,'Dockerfile编写','多阶段构建优化','云原生','2026-07-10','2026-07-15 23:59:59',0,'2026-06-11 11:47:06','2026-06-11 11:47:06');
/*!40000 ALTER TABLE `study_task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `status` tinyint DEFAULT '1' COMMENT '状态：1正常，0禁用',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,'jingjing','e10adc3949ba59abbe56e057f20f883e','jingjing@example.com',NULL,1,'2026-06-06 10:53:56','2026-06-06 10:53:56'),(2,'alice','pass123','alice@example.com','/avatars/alice.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(3,'bob','pass456','bob@example.com','/avatars/bob.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(4,'charlie','pass789','charlie@example.com','/avatars/charlie.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(5,'diana','pass012','diana@example.com','/avatars/diana.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(6,'eve','pass345','eve@example.com','/avatars/eve.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(7,'frank','pass678','frank@example.com','/avatars/frank.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(8,'grace','pass901','grace@example.com','/avatars/grace.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(9,'henry','pass234','henry@example.com','/avatars/henry.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(10,'ivy','pass567','ivy@example.com','/avatars/ivy.png',0,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(11,'jack','pass890','jack@example.com','/avatars/jack.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(12,'kate','pass111','kate@example.com','/avatars/kate.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(13,'leo','pass222','leo@example.com','/avatars/leo.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(14,'mia','pass333','mia@example.com','/avatars/mia.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(15,'nick','pass444','nick@example.com','/avatars/nick.png',0,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(16,'olivia','pass555','olivia@example.com','/avatars/olivia.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(17,'peter','pass666','peter@example.com','/avatars/peter.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(18,'queen','pass777','queen@example.com','/avatars/queen.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(19,'ryan','pass888','ryan@example.com','/avatars/ryan.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(20,'sara','pass999','sara@example.com','/avatars/sara.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(21,'tom','pass000','tom@example.com','/avatars/tom.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(22,'han','081d71ba80fe7bd93f908b1e87b53b3c','han@qq.com',NULL,1,'2026-06-15 09:27:43','2026-06-15 09:27:43'),(23,'ting','a1006d4161f0fa57bc9eff8dd9bfad7d','ting@qq.com',NULL,1,'2026-06-15 09:44:16','2026-06-15 09:44:16'),(24,'zhixi','40ca40b9e3b3fea7bb2726af76043ed0','zhixi@qq.com',NULL,1,'2026-06-15 18:42:44','2026-06-15 18:42:44');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- VIP and AI configuration support
--

ALTER TABLE `sys_user`
  ADD COLUMN `vip_status` tinyint DEFAULT '0' COMMENT 'VIP status: 0 normal, 1 active' AFTER `status`,
  ADD COLUMN `vip_expire_time` datetime DEFAULT NULL COMMENT 'VIP expiration time' AFTER `vip_status`;

UPDATE `sys_user`
SET `vip_status` = 1,
    `vip_expire_time` = '2099-12-31 23:59:59'
WHERE `id` = 1;

DROP TABLE IF EXISTS `user_ai_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_ai_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'AI config ID',
  `user_id` bigint NOT NULL COMMENT 'User ID',
  `provider` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'AI provider',
  `base_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'API base URL',
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Model name',
  `api_key` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Encrypted or raw API key',
  `enabled` tinyint DEFAULT '1' COMMENT 'Enabled: 0 no, 1 yes',
  `is_default` tinyint DEFAULT '0' COMMENT 'Default config: 0 no, 1 yes',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT 'Created time',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Updated time',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_provider` (`user_id`,`provider`),
  KEY `idx_user_default` (`user_id`,`is_default`),
  CONSTRAINT `fk_user_ai_config_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-15 21:25:57
