/*
 Navicat Premium Data Transfer

 Source Server         : Mysql
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : gym-managemet-system

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 17/07/2026 18:49:02
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `admin_account` int NOT NULL COMMENT '管理员账号',
  `admin_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '管理员密码',
  PRIMARY KEY (`admin_account`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '1');
INSERT INTO `admin` VALUES (1001, '123456');
INSERT INTO `admin` VALUES (1002, '123456');
INSERT INTO `admin` VALUES (1003, '123456');

-- ----------------------------
-- Table structure for class_order
-- ----------------------------
DROP TABLE IF EXISTS `class_order`;
CREATE TABLE `class_order`  (
  `class_order_id` int NOT NULL AUTO_INCREMENT COMMENT '报名表id',
  `class_id` int NULL DEFAULT NULL COMMENT '课程id',
  `class_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程名称',
  `coach` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教练',
  `member_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '会员姓名',
  `member_account` int NULL DEFAULT NULL COMMENT '会员账号',
  `class_begin` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '开课时间',
  PRIMARY KEY (`class_order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of class_order
-- ----------------------------
INSERT INTO `class_order` VALUES (2, 2, '瑜伽', '瑜伽教练', '王五', 202132539, '2026年1月2日 10:20');
INSERT INTO `class_order` VALUES (4, 1, '增肌', '增肌教练', 'Mike', 202156754, '2026年1月1日 15:00');
INSERT INTO `class_order` VALUES (5, 1, '增肌', '增肌教练', 'Tylor', 202183406, '2026年1月1日 15:00');
INSERT INTO `class_order` VALUES (6, 2, '瑜伽', '瑜伽教练', 'Tylor', 202183406, '2026年1月2日 10:20');
INSERT INTO `class_order` VALUES (7, 1, '增肌', '增肌教练', '李四', 202100788, '2026年1月1日 15:00');
INSERT INTO `class_order` VALUES (8, 1, '增肌', '增肌教练', '马六', 202186416, '2026年1月1日 15:00');
INSERT INTO `class_order` VALUES (9, 3, '减脂', '减脂教练', '马六', 202186416, '2026年3月6日 18:00');
INSERT INTO `class_order` VALUES (10, 3, '减脂', '减脂教练', 'Lily', 202123664, '2026年3月6日 18:00');
INSERT INTO `class_order` VALUES (11, 3, '减脂', '减脂教练', 'Emma', 202153468, '2026年3月6日 18:00');
INSERT INTO `class_order` VALUES (12, 3424, '22', '2', NULL, NULL, '2');
INSERT INTO `class_order` VALUES (14, 1, '1', '1', NULL, NULL, '1');
INSERT INTO `class_order` VALUES (15, 1, '1', '1', NULL, NULL, '11');
INSERT INTO `class_order` VALUES (19, 4, '运动康复', '运动康复教练', '1', 1, '2026年2月2日 10:00');

-- ----------------------------
-- Table structure for class_table
-- ----------------------------
DROP TABLE IF EXISTS `class_table`;
CREATE TABLE `class_table`  (
  `class_id` int NOT NULL DEFAULT 0 COMMENT '课程id',
  `class_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程名称',
  `class_begin` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '开课时间',
  `class_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程时长',
  `coach` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教练',
  PRIMARY KEY (`class_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of class_table
-- ----------------------------
INSERT INTO `class_table` VALUES (1, '增肌', '2026年1月1日 15:00', '60分钟', '增肌教练');
INSERT INTO `class_table` VALUES (2, '瑜伽', '2026年1月2日 10:20', '90分钟', '瑜伽教练');
INSERT INTO `class_table` VALUES (3, '减脂', '2026年3月6日 18:00', '90分钟', '减脂教练');
INSERT INTO `class_table` VALUES (4, '运动康复', '2026年2月2日 10:00', '45分钟', '运动康复教练');
INSERT INTO `class_table` VALUES (5, '综合格斗', '2026年2月3日 15:00', '60分钟', '综合格斗教练');
INSERT INTO `class_table` VALUES (6, '塑形', '2026年2月3日 15:00', '60分钟', '塑形教练');
INSERT INTO `class_table` VALUES (7, '普拉提', '2026年3月1日 17:30', '60分钟', '普拉提教练');
INSERT INTO `class_table` VALUES (8, '爵士舞', '2026年2月22日 09:00', '90分钟', '爵士舞教练');
INSERT INTO `class_table` VALUES (9, '杠铃操', '2026年2月4日 15:00', '60分钟', '杠铃操教练');
INSERT INTO `class_table` VALUES (10, '动感单车', '2026年3月8日 15:00', '45分钟', '动感单车教练');
INSERT INTO `class_table` VALUES (11, '健美操', '2026年2月22日 18:00', '60分钟', '健美操教练');
INSERT INTO `class_table` VALUES (111, '111', '11', '11', '11');

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `employee_account` int NOT NULL COMMENT '员工账号',
  `employee_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `employee_gender` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '员工性别',
  `employee_age` int NULL DEFAULT NULL COMMENT '员工年龄',
  `entry_time` date NULL DEFAULT NULL COMMENT '入职时间',
  `staff` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职务',
  `employee_message` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注信息',
  PRIMARY KEY (`employee_account`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of employee
-- ----------------------------
INSERT INTO `employee` VALUES (100136747, '32', '232', 32, '2026-07-13', '323', '21');
INSERT INTO `employee` VALUES (100167182, '2', '3', 2, '2026-07-13', '3', '3');
INSERT INTO `employee` VALUES (100179536, '2', '3', 2, '2026-07-13', '3', '3');
INSERT INTO `employee` VALUES (101034208, '保洁2', '女', 48, '2025-08-01', '保洁员', '');
INSERT INTO `employee` VALUES (101038721, '教练1', '女', 26, '2026-06-29', '健身教练', '健美冠军');
INSERT INTO `employee` VALUES (101045354, '教练4', '男', 24, '2026-01-07', '健身教练', '职业教练');
INSERT INTO `employee` VALUES (101053687, '教练3', '男', 30, '2025-06-06', '健身教练', '职业教练');
INSERT INTO `employee` VALUES (101058973, '保洁1', '女', 48, '2024-08-24', '保洁员', '模范员工');
INSERT INTO `employee` VALUES (101068283, '教练2', '男', 34, '2025-01-06', '健身教练', '职业教练');

-- ----------------------------
-- Table structure for equipment
-- ----------------------------
DROP TABLE IF EXISTS `equipment`;
CREATE TABLE `equipment`  (
  `equipment_id` int NOT NULL AUTO_INCREMENT COMMENT '器材id',
  `equipment_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '器材名称',
  `equipment_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '器材位置',
  `equipment_status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '器材状态',
  `equipment_message` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '器材备注信息',
  PRIMARY KEY (`equipment_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of equipment
-- ----------------------------
INSERT INTO `equipment` VALUES (1, '哑铃12', '1号房间', '正常', '');
INSERT INTO `equipment` VALUES (2, '杠铃1', '2号房间', '损坏', '待维修');
INSERT INTO `equipment` VALUES (3, '跑步机1', '2号房间', '维修中', '联系厂家维修');
INSERT INTO `equipment` VALUES (4, '跑步机2', '2号房间', '正常', '');
INSERT INTO `equipment` VALUES (5, '跑步机3', '2号房间', '正常', '');
INSERT INTO `equipment` VALUES (6, '杠铃1', '1号房间', '正常', '');
INSERT INTO `equipment` VALUES (7, '杠铃2', '1号房间', '正常', '');
INSERT INTO `equipment` VALUES (8, '21', '21', '21', '21');

-- ----------------------------
-- Table structure for member
-- ----------------------------
DROP TABLE IF EXISTS `member`;
CREATE TABLE `member`  (
  `member_account` int NOT NULL COMMENT '会员账号',
  `member_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '123456' COMMENT '会员密码',
  `member_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '会员姓名',
  `member_gender` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '' COMMENT '会员性别',
  `member_age` int NULL DEFAULT NULL COMMENT '会员年龄',
  `member_height` int NULL DEFAULT NULL COMMENT '会员身高',
  `member_weight` int NULL DEFAULT NULL COMMENT '会员体重',
  `member_phone` bigint NULL DEFAULT NULL COMMENT '会员电话',
  `card_time` date NULL DEFAULT NULL COMMENT '办卡时间',
  `card_class` int NULL DEFAULT NULL COMMENT '购买课时',
  `card_next_class` int NULL DEFAULT NULL COMMENT '剩余课时',
  PRIMARY KEY (`member_account`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of member
-- ----------------------------
INSERT INTO `member` VALUES (1, '1', '1', '1', 1, 1, 1, 1, NULL, NULL, NULL);
INSERT INTO `member` VALUES (101138352, '123456', '1', '1', 1, 1, 1, 1, NULL, 1, NULL);
INSERT INTO `member` VALUES (202009867, '123456', '张三', '女', 24, 182, 60, 13515548482, '2025-06-05', 40, 40);
INSERT INTO `member` VALUES (202100788, '123456', '李四', '男', 31, 178, 60, 13131554873, '2026-01-01', 50, 50);
INSERT INTO `member` VALUES (202106725, '123456', 'Tom', '男', 24, 178, 88, 13758784959, '2026-02-26', 30, 30);
INSERT INTO `member` VALUES (202121345, '123456', 'Ava', '女', 28, 160, 40, 13754457488, '2026-03-02', 30, 30);
INSERT INTO `member` VALUES (202123664, '123456', 'Lily', '女', 25, 165, 51, 15986457423, '2026-03-27', 30, 30);
INSERT INTO `member` VALUES (202132539, '123456', '王五', '男', 31, 178, 60, 13154875489, '2026-01-01', 40, 40);
INSERT INTO `member` VALUES (202153468, '123456', 'Emma', '女', 25, 173, 44, 13786457124, '2026-03-01', 50, 50);
INSERT INTO `member` VALUES (202156754, '123456', 'Mike', '男', 36, 166, 67, 13786532448, '2026-02-28', 30, 30);
INSERT INTO `member` VALUES (202176587, '123456', 'Jack', '男', 33, 177, 90, 13767546666, '2026-02-27', 30, 30);
INSERT INTO `member` VALUES (202183406, '123456', 'Tylor', '女', 19, 170, 60, 13786457488, '2026-02-27', 30, 30);
INSERT INTO `member` VALUES (202186416, '123456', '马六', '女', 23, 160, 45, 13124576857, '2026-01-16', 30, 30);
INSERT INTO `member` VALUES (202189776, '123456', 'Chloe', '女', 27, 170, 50, 13986337489, '2026-03-23', 30, 30);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', 'admin123');
INSERT INTO `user` VALUES (2, 'gym001', '123456');
INSERT INTO `user` VALUES (3, 'gym002', '123456');
INSERT INTO `user` VALUES (4, '4', '4');

SET FOREIGN_KEY_CHECKS = 1;
