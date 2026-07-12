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
INSERT INTO `sys_user` VALUES (1,'jingjing','$2a$10$XqsW1TdoAOxFgSjE7Dho8eauaVa1a.jdjvbmmcKcxRD6Zs3T2S62y','jingjing@example.com',NULL,1,'2026-06-06 10:53:56','2026-06-06 10:53:56'),(2,'alice','$2a$10$NGGB4qJMeEOi3z7GqvewqObunTwkEwAJTUEDqImN1WmfQiTsz2uuK','alice@example.com','/avatars/alice.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(3,'bob','$2a$10$6x03ejZe3Tmjd69xuVcP9.TDfnGOFHlHl0Pj9/iMoIe1F2hwWPh5u','bob@example.com','/avatars/bob.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(4,'charlie','$2a$10$3FoR/vtj/pXCqo0ivJPhK.dyWL2a99kL4aD5tGi0GGA729ZiGI91u','charlie@example.com','/avatars/charlie.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(5,'diana','$2a$10$uWsgt0WeNNM9jjHdYHXrV.Biniu4THImV7DrbRnjOflKcqXCpM0SO','diana@example.com','/avatars/diana.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(6,'eve','$2a$10$dB3djuMk57tDgEt72uqNrelSbqUSGAkVX2U1wbE0eT96jMVLxRkdS','eve@example.com','/avatars/eve.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(7,'frank','$2a$10$JTE7U2X8FiTNkDBYjoGvIOF8w5B6yfYIisGwqh.dJ5uzV9xn1CKpa','frank@example.com','/avatars/frank.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(8,'grace','$2a$10$/f6rux511rpbLjL1zIiTbOJC4PYkDkhBJXIlnjHtBwxFPUUhf2mty','grace@example.com','/avatars/grace.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(9,'henry','$2a$10$EgK2O.vZWvegxxtk3n9zm.qvtASjSvyiw6p1qT2mRu7ed2KKNS39i','henry@example.com','/avatars/henry.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(10,'ivy','$2a$10$BbrfAu7mmbS0cL0aUOpmu.iZRnEiGXtNRzTod4ga4HELpGD.uCF6C','ivy@example.com','/avatars/ivy.png',0,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(11,'jack','$2a$10$Tifda5v/ZwmaaosWPSsWLuK11yw5ZL5Tew7I8geBGgGg2W.L4tQ5i','jack@example.com','/avatars/jack.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(12,'kate','$2a$10$Yae.lCf5C3TdOZhE3hfbkeyMZrY/036AEsYXTXxtLRqCRtqDWtuaG','kate@example.com','/avatars/kate.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(13,'leo','$2a$10$avvxzsRLRA4H2MkN4syLuORH02ihiA2LGijBm.VzcJWAaATJgzMN.','leo@example.com','/avatars/leo.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(14,'mia','$2a$10$pdu55RocAahixYtlAfRT7e/Q0YBKdpMBZrYDXh96fgtwWKgYEcb7.','mia@example.com','/avatars/mia.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(15,'nick','$2a$10$K4fYYnwAtlogAS5RLVFWUOlTP.dIKCaoRgE1Lu9UTXNMBpVu4/2Da','nick@example.com','/avatars/nick.png',0,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(16,'olivia','$2a$10$PH9rJrcoHMcltC7xDXJ3Fe1llXgEWwETWBiTTh6KPXJMUJvZ/ZRVW','olivia@example.com','/avatars/olivia.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(17,'peter','$2a$10$HHfELbQe.sFR6btdJbtMzekrbEsOYTFuzleWTz/oPRm6RS/GGzCCy','peter@example.com','/avatars/peter.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(18,'queen','$2a$10$CgE3iaevHKoJJI8XBAYoZOUIfQhbzguOrZVJePF/cr9xoBb0Jt3KO','queen@example.com','/avatars/queen.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(19,'ryan','$2a$10$08uMYme38USFFk1K5MCv/ufV9XELUSCqRMYgTDYyXKL36V412hzb2','ryan@example.com','/avatars/ryan.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(20,'sara','$2a$10$OZFRYxL/vJi8y63FQxniruBNlmj4UKRgeJ82C9NhJ3DV38yE7LeDi','sara@example.com','/avatars/sara.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(21,'tom','$2a$10$malATBtmaC5teNawZHfgwePcF7n7etaI8yNrSq1dSUjOlMXb2KNym','tom@example.com','/avatars/tom.png',1,'2026-06-11 11:46:46','2026-06-11 11:46:46'),(22,'han','$2a$10$XqsW1TdoAOxFgSjE7Dho8eauaVa1a.jdjvbmmcKcxRD6Zs3T2S62y','han@qq.com',NULL,1,'2026-06-15 09:27:43','2026-06-15 09:27:43'),(23,'ting','$2a$10$XqsW1TdoAOxFgSjE7Dho8eauaVa1a.jdjvbmmcKcxRD6Zs3T2S62y','ting@qq.com',NULL,1,'2026-06-15 09:44:16','2026-06-15 09:44:16'),(24,'zhixi','$2a$10$XqsW1TdoAOxFgSjE7Dho8eauaVa1a.jdjvbmmcKcxRD6Zs3T2S62y','zhixi@qq.com',NULL,1,'2026-06-15 18:42:44','2026-06-15 18:42:44');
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

-- ============================================================
-- 1. problem_record 表 - 为用户han(id=22)新增20条刷题记录
-- ============================================================
INSERT INTO `problem_record` (`user_id`, `title`, `platform`, `problem_url`, `difficulty`, `algorithm_tag`, `status`, `error_reason`, `error_type`, `solution_note`, `is_favorite`, `created_at`, `updated_at`) VALUES
(22, '反转链表', 'LeetCode', 'https://leetcode.cn/problems/reverse-linked-list/', 'easy', '链表,递归', 1, '', NULL, '迭代法：pre-cur-next三指针', 1, '2026-07-04 08:30:00', '2026-07-04 08:30:00'),
(22, '环形链表II', 'LeetCode', 'https://leetcode.cn/problems/linked-list-cycle-ii/', 'medium', '链表,快慢指针', 2, '数学推导环入口位置遗忘', '记忆不熟', '相遇后一个从头开始，同速走相遇即入口', 1, '2026-07-05 10:15:00', '2026-07-05 10:15:00'),
(22, '有效的括号', 'LeetCode', 'https://leetcode.cn/problems/valid-parentheses/', 'easy', '栈', 1, '', NULL, '哈希表存映射，栈匹配左括号', 0, '2026-07-06 14:00:00', '2026-07-06 14:00:00'),
(22, '最小栈', 'LeetCode', 'https://leetcode.cn/problems/min-stack/', 'medium', '栈,设计', 0, '辅助栈与主栈不同步导致错误', '代码实现错误', '用辅助栈存最小值，与主栈同步push/pop', 1, '2026-07-07 09:45:00', '2026-07-07 09:45:00'),
(22, '字符串解码', 'LeetCode', 'https://leetcode.cn/problems/decode-string/', 'medium', '栈,递归', 2, '嵌套括号处理混乱', '思路错误', '双栈法：数字栈+字符串栈', 0, '2026-07-08 16:30:00', '2026-07-08 16:30:00'),
(22, '二叉树的中序遍历', 'LeetCode', 'https://leetcode.cn/problems/binary-tree-inorder-traversal/', 'easy', '二叉树,栈', 1, '', NULL, '递归简单，迭代用栈模拟', 1, '2026-07-09 11:00:00', '2026-07-09 11:00:00'),
(22, '二叉树的最大深度', 'LeetCode', 'https://leetcode.cn/problems/maximum-depth-of-binary-tree/', 'easy', '二叉树,递归', 1, '', NULL, 'max(左深度,右深度)+1', 0, '2026-07-10 08:20:00', '2026-07-10 08:20:00'),
(22, '对称二叉树', 'LeetCode', 'https://leetcode.cn/problems/symmetric-tree/', 'easy', '二叉树,递归', 0, '只判断了根左右相等，未递归判断子树', '思路错误', '递归函数同时传入左右两个节点对比', 1, '2026-07-11 13:45:00', '2026-07-11 13:45:00'),
(22, '二叉树的层序遍历', 'LeetCode', 'https://leetcode.cn/problems/binary-tree-level-order-traversal/', 'medium', '二叉树,BFS', 1, '', NULL, 'BFS队列，每层记录size', 0, '2026-07-12 15:10:00', '2026-07-12 15:10:00'),
(22, '从前序与中序遍历序列构造二叉树', 'LeetCode', 'https://leetcode.cn/problems/construct-binary-tree-from-preorder-and-inorder-traversal/', 'medium', '二叉树,递归', 2, '递归区间划分错误', '代码实现错误', '前序第一个是根，中序划分左右子树', 1, '2026-07-13 10:30:00', '2026-07-13 10:30:00'),
(22, '岛屿数量', 'LeetCode', 'https://leetcode.cn/problems/number-of-islands/', 'medium', 'DFS,BFS', 1, '', NULL, '遍历网格，遇到1就DFS沉岛', 0, '2026-07-14 09:00:00', '2026-07-14 09:00:00'),
(22, '课程表', 'LeetCode', 'https://leetcode.cn/problems/course-schedule/', 'medium', '图论,拓扑排序', 0, '入度表构建遗漏', '代码实现错误', '邻接表+入度数组+BFS拓扑排序', 1, '2026-07-15 14:30:00', '2026-07-15 14:30:00'),
(22, '全排列', 'LeetCode', 'https://leetcode.cn/problems/permutations/', 'medium', '回溯', 1, '', NULL, 'used数组标记+回溯恢复现场', 0, '2026-07-16 11:45:00', '2026-07-16 11:45:00'),
(22, '子集', 'LeetCode', 'https://leetcode.cn/problems/subsets/', 'medium', '回溯,位运算', 1, '', NULL, '迭代法：遍历数字，复制已有子集添加新元素', 1, '2026-07-17 08:15:00', '2026-07-17 08:15:00'),
(22, '组合总和', 'LeetCode', 'https://leetcode.cn/problems/combination-sum/', 'medium', '回溯', 2, '未用start去重导致重复组合', '边界条件错误', '回溯函数传入start索引，避免重复搜索', 0, '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(22, '爬楼梯', 'LeetCode', 'https://leetcode.cn/problems/climbing-stairs/', 'easy', '动态规划', 1, '', NULL, 'dp[i]=dp[i-1]+dp[i-2]', 1, '2026-07-19 10:30:00', '2026-07-19 10:30:00'),
(22, '最大子数组和', 'LeetCode', 'https://leetcode.cn/problems/maximum-subarray/', 'medium', '动态规划,分治', 0, '未理解dp[i]含义', '状态定义错误', 'dp[i]=max(nums[i], dp[i-1]+nums[i])', 0, '2026-07-20 13:00:00', '2026-07-20 13:00:00'),
(22, '打家劫舍', 'LeetCode', 'https://leetcode.cn/problems/house-robber/', 'medium', '动态规划', 1, '', NULL, 'dp[i]=max(dp[i-1], dp[i-2]+nums[i])', 1, '2026-07-21 09:45:00', '2026-07-21 09:45:00'),
(22, '零钱兑换', 'LeetCode', 'https://leetcode.cn/problems/coin-change/', 'medium', '动态规划,完全背包', 2, '完全背包内外循环顺序忘记', '记忆不熟', '外层硬币内层金额正序，dp[0]=0', 0, '2026-07-22 15:20:00', '2026-07-22 15:20:00'),
(22, '最长递增子序列', 'LeetCode', 'https://leetcode.cn/problems/longest-increasing-subsequence/', 'medium', '动态规划,二分', 1, '', NULL, 'dp[i]=max(dp[j]+1), j<i且nums[j]<nums[i]', 1, '2026-07-23 11:00:00', '2026-07-23 11:00:00');

-- ============================================================
-- 2. review_record 表 - 为用户han(id=22)新增20条复盘记录
-- ============================================================
INSERT INTO `review_record` (`user_id`, `problem_id`, `review_content`, `mastery_level`, `next_review_time`, `review_count`, `status`, `created_at`, `updated_at`) VALUES
(22, 1, '反转链表已熟练掌握，迭代和递归两种写法都能默写', 5, '2026-07-11 08:00:00', 2, 1, '2026-07-04 09:00:00', '2026-07-04 09:00:00'),
(22, 2, '环形链表环入口的数学推导还需要再回顾一次', 3, '2026-07-12 10:00:00', 1, 1, '2026-07-05 11:00:00', '2026-07-05 11:00:00'),
(22, 3, '栈的经典应用，括号匹配已完全掌握', 5, '2026-07-13 14:00:00', 1, 1, '2026-07-06 15:00:00', '2026-07-06 15:00:00'),
(22, 4, '最小栈辅助栈同步问题还需要重点练习', 2, '2026-07-14 10:00:00', 2, 1, '2026-07-07 10:30:00', '2026-07-07 10:30:00'),
(22, 5, '字符串解码的双栈法理解了，下次尝试递归解法', 3, '2026-07-15 17:00:00', 1, 1, '2026-07-08 17:00:00', '2026-07-08 17:00:00'),
(22, 6, '中序遍历迭代写法已掌握，可以扩展前序和后序', 4, '2026-07-16 12:00:00', 1, 1, '2026-07-09 12:00:00', '2026-07-09 12:00:00'),
(22, 7, '二叉树最大深度很简单，已完全掌握', 5, '2026-07-17 09:00:00', 1, 1, '2026-07-10 09:00:00', '2026-07-10 09:00:00'),
(22, 8, '对称二叉树递归判断左右节点的方法需要牢记', 3, '2026-07-18 14:00:00', 2, 1, '2026-07-11 14:30:00', '2026-07-11 14:30:00'),
(22, 9, '层序遍历BFS模板已经熟练掌握', 4, '2026-07-19 16:00:00', 1, 1, '2026-07-12 16:00:00', '2026-07-12 16:00:00'),
(22, 10, '前中序构造二叉树的递归区间划分还需多练习', 2, '2026-07-20 11:00:00', 1, 0, '2026-07-13 11:00:00', '2026-07-13 11:00:00'),
(22, 11, '岛屿数量DFS沉岛思想已经掌握，尝试BFS版本', 4, '2026-07-21 10:00:00', 1, 1, '2026-07-14 10:00:00', '2026-07-14 10:00:00'),
(22, 12, '课程表拓扑排序入度表构建需要重点复习', 2, '2026-07-22 15:00:00', 2, 1, '2026-07-15 15:00:00', '2026-07-15 15:00:00'),
(22, 13, '全排列回溯模板已能默写，剪枝条件理解清楚', 4, '2026-07-23 12:00:00', 1, 1, '2026-07-16 12:00:00', '2026-07-16 12:00:00'),
(22, 14, '子集迭代法和回溯法都已掌握', 5, '2026-07-24 09:00:00', 1, 1, '2026-07-17 09:00:00', '2026-07-17 09:00:00'),
(22, 15, '组合总和去重的start索引用法需要再理解', 3, '2026-07-25 17:00:00', 2, 1, '2026-07-18 17:00:00', '2026-07-18 17:00:00'),
(22, 16, '爬楼梯是DP入门题，已完全掌握', 5, '2026-07-26 11:00:00', 1, 1, '2026-07-19 11:00:00', '2026-07-19 11:00:00'),
(22, 17, '最大子数组和的dp定义需要重新理解', 2, '2026-07-27 14:00:00', 1, 0, '2026-07-20 14:00:00', '2026-07-20 14:00:00'),
(22, 18, '打家劫舍dp方程已掌握，准备尝试环形版本', 4, '2026-07-28 10:00:00', 2, 1, '2026-07-21 10:00:00', '2026-07-21 10:00:00'),
(22, 19, '零钱兑换完全背包的循环顺序还需加强记忆', 3, '2026-07-29 16:00:00', 1, 1, '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(22, 20, 'LIS二分优化版本还没完全理解，需要继续研究', 3, '2026-07-30 12:00:00', 2, 0, '2026-07-23 12:00:00', '2026-07-23 12:00:00');

-- ============================================================
-- 3. study_plan 表 - 为用户han(id=22)新增20条学习计划
-- ============================================================
INSERT INTO `study_plan` (`user_id`, `title`, `description`, `start_date`, `end_date`, `priority`, `status`, `created_at`, `updated_at`) VALUES
(22, 'LeetCode Hot 100刷题计划', '系统刷完LeetCode热题100，重点攻克动态规划和图论', '2026-07-04', '2026-09-04', 3, 1, '2026-07-04 08:00:00', '2026-07-04 08:00:00'),
(22, '数据结构基础巩固', '重新学习数组、链表、栈、队列、哈希表等基础结构', '2026-07-10', '2026-08-10', 2, 1, '2026-07-04 10:00:00', '2026-07-04 10:00:00'),
(22, '动态规划专项突破', '从入门到进阶，系统掌握DP思想', '2026-07-15', '2026-09-15', 3, 1, '2026-07-05 14:00:00', '2026-07-05 14:00:00'),
(22, 'Java集合框架源码学习', '深入理解ArrayList、LinkedList、HashMap等源码', '2026-07-08', '2026-08-20', 2, 1, '2026-07-05 16:00:00', '2026-07-05 16:00:00'),
(22, '回溯算法系统训练', '排列、组合、子集、棋盘问题全覆盖', '2026-07-12', '2026-08-12', 3, 1, '2026-07-06 09:00:00', '2026-07-06 09:00:00'),
(22, '二叉树题型总结', '遍历、构建、LCA、路径和等高频题型', '2026-07-08', '2026-08-05', 2, 1, '2026-07-06 11:00:00', '2026-07-06 11:00:00'),
(22, 'SQL调优实战', '索引优化、慢查询分析、执行计划解读', '2026-07-10', '2026-08-10', 2, 0, '2026-07-07 15:00:00', '2026-07-07 15:00:00'),
(22, 'Spring Boot项目实战', '从零搭建企业级项目，整合MyBatis、Redis', '2026-07-15', '2026-09-01', 3, 0, '2026-07-07 17:00:00', '2026-07-07 17:00:00'),
(22, '设计模式学习', '23种设计模式逐一学习，结合框架源码理解', '2026-07-20', '2026-09-20', 1, 0, '2026-07-08 08:00:00', '2026-07-08 08:00:00'),
(22, '计算机网络面试突击', 'TCP/IP、HTTP、HTTPS、DNS等高频考点', '2026-07-05', '2026-07-25', 3, 1, '2026-07-08 10:00:00', '2026-07-08 10:00:00'),
(22, '操作系统核心概念', '进程线程、内存管理、文件系统', '2026-07-25', '2026-08-25', 2, 0, '2026-07-09 13:00:00', '2026-07-09 13:00:00'),
(22, 'Redis深度解析', '数据结构、持久化、集群、缓存策略', '2026-07-18', '2026-08-18', 3, 1, '2026-07-10 09:00:00', '2026-07-10 09:00:00'),
(22, 'MySQL进阶学习', '存储引擎、事务隔离、MVCC、分库分表', '2026-08-01', '2026-09-15', 2, 0, '2026-07-11 14:00:00', '2026-07-11 14:00:00'),
(22, '消息队列学习', 'RabbitMQ、Kafka原理与实战', '2026-08-10', '2026-09-10', 2, 0, '2026-07-12 11:00:00', '2026-07-12 11:00:00'),
(22, 'Docker与K8s入门', '容器化部署、编排管理', '2026-08-15', '2026-09-30', 1, 0, '2026-07-13 16:00:00', '2026-07-13 16:00:00'),
(22, '贪心算法专题', '区间调度、跳跃游戏、分配问题', '2026-07-18', '2026-08-08', 2, 1, '2026-07-14 08:00:00', '2026-07-14 08:00:00'),
(22, '双指针与滑动窗口', '掌握双指针和滑动窗口的经典模板', '2026-07-08', '2026-07-28', 2, 1, '2026-07-15 10:00:00', '2026-07-15 10:00:00'),
(22, '图论算法系统学习', 'DFS/BFS、拓扑排序、最短路径、最小生成树', '2026-07-22', '2026-08-30', 3, 0, '2026-07-16 13:00:00', '2026-07-16 13:00:00'),
(22, 'Git高级用法', '分支策略、rebase、cherry-pick、submodule', '2026-08-05', '2026-08-20', 1, 0, '2026-07-18 15:00:00', '2026-07-18 15:00:00'),
(22, '项目部署与CI/CD', 'Jenkins、GitHub Actions、自动化部署', '2026-09-01', '2026-09-30', 2, 0, '2026-07-20 09:00:00', '2026-07-20 09:00:00');

-- ============================================================
-- 4. study_task 表 - 为用户han(id=22)新增20条学习任务
-- ============================================================
INSERT INTO `study_task` (`user_id`, `plan_id`, `title`, `description`, `task_type`, `task_date`, `deadline`, `status`, `created_at`, `updated_at`) VALUES
(22, 24, '刷5道链表题', '反转链表、环形链表、合并有序链表、删除倒数第N个、回文链表', '算法刷题', '2026-07-04', '2026-07-04 23:59:59', 1, '2026-07-04 08:30:00', '2026-07-04 08:30:00'),
(22, 24, '刷5道栈和队列题', '有效括号、最小栈、字符串解码、滑动窗口最大值、用栈实现队列', '算法刷题', '2026-07-06', '2026-07-06 23:59:59', 0, '2026-07-04 10:00:00', '2026-07-04 10:00:00'),
(22, 25, '复习数组和链表基础', '动态数组实现、单链表双链表操作', '基础知识', '2026-07-07', '2026-07-07 23:59:59', 1, '2026-07-05 09:00:00', '2026-07-05 09:00:00'),
(22, 25, '学习HashMap原理', '哈希冲突解决、扩容机制、红黑树转换', '源码学习', '2026-07-10', '2026-07-12 23:59:59', 0, '2026-07-05 14:00:00', '2026-07-05 14:00:00'),
(22, 26, 'DP入门练习', '爬楼梯、斐波那契、最小花费爬楼梯', '动态规划', '2026-07-08', '2026-07-08 23:59:59', 1, '2026-07-06 10:30:00', '2026-07-06 10:30:00'),
(22, 26, '背包问题学习', '01背包、完全背包模板练习', '动态规划', '2026-07-12', '2026-07-14 23:59:59', 0, '2026-07-06 15:00:00', '2026-07-06 15:00:00'),
(22, 27, 'ArrayList源码阅读', '扩容机制、迭代器、fail-fast', '源码学习', '2026-07-09', '2026-07-11 23:59:59', 1, '2026-07-07 11:00:00', '2026-07-07 11:00:00'),
(22, 27, 'LinkedList源码阅读', '节点结构、add/remove实现', '源码学习', '2026-07-14', '2026-07-16 23:59:59', 0, '2026-07-07 16:00:00', '2026-07-07 16:00:00'),
(22, 28, '回溯模板练习', '排列、组合、子集三大模板', '算法模板', '2026-07-10', '2026-07-11 23:59:59', 1, '2026-07-08 08:00:00', '2026-07-08 08:00:00'),
(22, 28, '棋盘问题练习', 'N皇后、解数独', '算法刷题', '2026-07-15', '2026-07-18 23:59:59', 0, '2026-07-08 14:00:00', '2026-07-08 14:00:00'),
(22, 29, '二叉树遍历大全', '前中后序递归+迭代遍历', '算法练习', '2026-07-11', '2026-07-12 23:59:59', 1, '2026-07-09 09:30:00', '2026-07-09 09:30:00'),
(22, 29, '二叉树路径问题', '路径和、所有路径、直径', '算法刷题', '2026-07-16', '2026-07-18 23:59:59', 0, '2026-07-09 15:00:00', '2026-07-09 15:00:00'),
(22, 30, 'TCP三次握手四次挥手', '抓包分析、状态转换、常见面试题', '网络', '2026-07-12', '2026-07-13 23:59:59', 1, '2026-07-10 08:00:00', '2026-07-10 08:00:00'),
(22, 30, 'HTTP与HTTPS', 'HTTP1.0/1.1/2.0差异、HTTPS加密流程', '网络', '2026-07-15', '2026-07-17 23:59:59', 0, '2026-07-10 14:00:00', '2026-07-10 14:00:00'),
(22, 32, 'Redis数据类型实战', 'String、Hash、List、Set、ZSet命令', '数据库', '2026-07-13', '2026-07-14 23:59:59', 1, '2026-07-11 10:00:00', '2026-07-11 10:00:00'),
(22, 32, 'Redis缓存策略', '缓存穿透、击穿、雪崩解决方案', '数据库', '2026-07-18', '2026-07-20 23:59:59', 0, '2026-07-12 15:00:00', '2026-07-12 15:00:00'),
(22, 34, '区间调度问题', '无重叠区间、合并区间、会议室', '贪心算法', '2026-07-14', '2026-07-15 23:59:59', 1, '2026-07-13 09:00:00', '2026-07-13 09:00:00'),
(22, 34, '跳跃游戏', '跳跃游戏I/II', '贪心算法', '2026-07-19', '2026-07-21 23:59:59', 0, '2026-07-14 14:00:00', '2026-07-14 14:00:00'),
(22, 35, '双指针模板练习', '左右指针、快慢指针经典题', '算法模板', '2026-07-15', '2026-07-16 23:59:59', 1, '2026-07-15 10:30:00', '2026-07-15 10:30:00'),
(22, 35, '滑动窗口练习', '无重复字符最长子串、最小覆盖子串', '算法刷题', '2026-07-20', '2026-07-22 23:59:59', 0, '2026-07-16 13:00:00', '2026-07-16 13:00:00');