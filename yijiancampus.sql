/*
 Navicat Premium Dump SQL

 Source Server         : fliescerko
 Source Server Type    : MySQL
 Source Server Version : 80042 (8.0.42)
 Source Host           : localhost:3306
 Source Schema         : yijiancampus

 Target Server Type    : MySQL
 Target Server Version : 80042 (8.0.42)
 File Encoding         : 65001

 Date: 04/04/2026 14:59:37
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `admin_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'admin',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `birthday` date NULL DEFAULT NULL,
  `gender` enum('男','女') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES ('A20260001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王德明', 'admin', '13812340126', '1985-06-11', '男', '2025-09-01 09:00:00');
INSERT INTO `admin` VALUES ('A20260002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李淑华', 'admin', '13956780127', '1987-09-23', '女', '2025-09-03 11:25:33');
INSERT INTO `admin` VALUES ('A20260003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张建国', 'admin', '15012340128', '1984-12-05', '男', '2025-09-05 08:45:17');
INSERT INTO `admin` VALUES ('A20260004', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘玉芬', 'admin', '15234560129', '1986-03-18', '女', '2025-09-07 13:52:44');
INSERT INTO `admin` VALUES ('A20260005', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈志远', 'admin', '15789010130', '1989-08-29', '男', '2025-09-09 10:18:29');
INSERT INTO `admin` VALUES ('A20260006', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '赵桂兰', 'admin', '15823450131', '1983-11-14', '女', '2025-09-11 15:37:56');
INSERT INTO `admin` VALUES ('A20260007', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '周德明', 'admin', '15987650132', '1988-04-27', '男', '2025-09-13 09:05:13');
INSERT INTO `admin` VALUES ('A20260008', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '吴秀英', 'admin', '18234560133', '1985-07-09', '女', '2025-09-15 14:20:48');
INSERT INTO `admin` VALUES ('A20260009', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '郑国庆', 'admin', '18345670134', '1990-01-15', '男', '2025-09-17 08:30:22');
INSERT INTO `admin` VALUES ('A20260010', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '林凤英', 'admin', '18712340135', '1986-10-02', '女', '2025-09-19 11:48:35');

-- ----------------------------
-- Table structure for appointments
-- ----------------------------
DROP TABLE IF EXISTS `appointments`;
CREATE TABLE `appointments`  (
  `appointment_id` int NOT NULL,
  `patient_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doctor_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `appointment_time` datetime NOT NULL,
  `status` enum('completed','cancelled','pending') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'pending',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`appointment_id`) USING BTREE,
  INDEX `patient_id`(`patient_id` ASC) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appointments
-- ----------------------------
INSERT INTO `appointments` VALUES (1, 'S20260001', 'D20260001', '2025-09-03 09:00:00', 'completed', '2025-08-28 10:00:00');
INSERT INTO `appointments` VALUES (2, 'S20260001', 'D20260005', '2025-11-15 14:30:00', 'completed', '2025-11-10 09:30:00');
INSERT INTO `appointments` VALUES (3, 'S20260001', 'D20260009', '2026-01-20 10:00:00', 'cancelled', '2026-01-15 14:20:00');
INSERT INTO `appointments` VALUES (4, 'S20260002', 'D20260002', '2025-09-10 10:30:00', 'completed', '2025-09-05 11:00:00');
INSERT INTO `appointments` VALUES (5, 'S20260002', 'D20260010', '2025-12-05 09:00:00', 'completed', '2025-11-30 08:00:00');
INSERT INTO `appointments` VALUES (6, 'S20260003', 'D20260003', '2025-09-18 14:00:00', 'completed', '2025-09-13 13:00:00');
INSERT INTO `appointments` VALUES (7, 'S20260004', 'D20260004', '2025-09-22 11:00:00', 'completed', '2025-09-17 08:00:00');
INSERT INTO `appointments` VALUES (8, 'S20260004', 'D20260014', '2026-01-08 08:30:00', 'completed', '2026-01-03 14:30:00');
INSERT INTO `appointments` VALUES (9, 'S20260004', 'D20260008', '2026-03-15 10:30:00', 'pending', '2026-03-10 11:00:00');
INSERT INTO `appointments` VALUES (10, 'S20260005', 'D20260006', '2025-10-08 09:30:00', 'completed', '2025-10-03 09:00:00');
INSERT INTO `appointments` VALUES (11, 'S20260005', 'D20260001', '2025-12-18 14:00:00', 'completed', '2025-12-13 10:30:00');
INSERT INTO `appointments` VALUES (12, 'S20260006', 'D20260007', '2025-10-15 15:00:00', 'completed', '2025-10-10 10:00:00');
INSERT INTO `appointments` VALUES (13, 'S20260007', 'D20260013', '2025-10-20 08:30:00', 'completed', '2025-10-15 08:00:00');
INSERT INTO `appointments` VALUES (14, 'S20260007', 'D20260002', '2026-02-20 14:30:00', 'pending', '2026-02-15 13:00:00');
INSERT INTO `appointments` VALUES (15, 'S20260008', 'D20260004', '2025-10-28 09:00:00', 'completed', '2025-10-23 14:00:00');
INSERT INTO `appointments` VALUES (16, 'S20260009', 'D20260005', '2025-09-03 08:30:00', 'completed', '2025-08-29 09:00:00');
INSERT INTO `appointments` VALUES (17, 'S20260009', 'D20260008', '2025-12-22 13:30:00', 'completed', '2025-12-17 09:30:00');
INSERT INTO `appointments` VALUES (18, 'S20260009', 'D20260001', '2026-02-05 09:00:00', 'completed', '2026-01-31 15:00:00');
INSERT INTO `appointments` VALUES (19, 'S20260010', 'D20260010', '2025-11-10 14:00:00', 'completed', '2025-11-05 10:00:00');
INSERT INTO `appointments` VALUES (20, 'S20260010', 'D20260003', '2026-01-18 11:00:00', 'completed', '2026-01-13 14:00:00');
INSERT INTO `appointments` VALUES (21, 'S20260011', 'D20260012', '2025-11-20 09:30:00', 'completed', '2025-11-15 08:00:00');
INSERT INTO `appointments` VALUES (22, 'S20260012', 'D20260014', '2025-11-25 15:00:00', 'completed', '2025-11-20 11:00:00');
INSERT INTO `appointments` VALUES (23, 'S20260012', 'D20260006', '2026-01-12 08:30:00', 'completed', '2026-01-07 09:00:00');
INSERT INTO `appointments` VALUES (24, 'S20260013', 'D20260001', '2025-12-01 10:00:00', 'completed', '2025-11-26 08:00:00');
INSERT INTO `appointments` VALUES (25, 'S20260014', 'D20260011', '2025-12-08 11:00:00', 'completed', '2025-12-03 13:00:00');
INSERT INTO `appointments` VALUES (26, 'S20260014', 'D20260013', '2026-03-20 10:00:00', 'pending', '2026-03-15 09:00:00');
INSERT INTO `appointments` VALUES (27, 'S20260015', 'D20260002', '2025-12-15 14:30:00', 'completed', '2025-12-10 08:30:00');
INSERT INTO `appointments` VALUES (28, 'S20260015', 'D20260009', '2026-02-15 09:30:00', 'cancelled', '2026-02-10 14:00:00');
INSERT INTO `appointments` VALUES (29, 'S20260015', 'D20260005', '2026-03-25 11:30:00', 'pending', '2026-03-20 11:00:00');
INSERT INTO `appointments` VALUES (30, 'S20260016', 'D20260015', '2025-12-20 09:00:00', 'completed', '2025-12-15 10:00:00');
INSERT INTO `appointments` VALUES (31, 'S20260016', 'D20260004', '2026-01-28 15:00:00', 'completed', '2026-01-23 14:00:00');
INSERT INTO `appointments` VALUES (32, 'S20260017', 'D20260008', '2026-01-05 10:30:00', 'completed', '2025-12-31 08:00:00');
INSERT INTO `appointments` VALUES (33, 'S20260018', 'D20260003', '2026-01-10 14:00:00', 'completed', '2026-01-05 09:00:00');
INSERT INTO `appointments` VALUES (34, 'S20260018', 'D20260012', '2026-03-18 15:30:00', 'pending', '2026-03-13 10:00:00');
INSERT INTO `appointments` VALUES (35, 'S20260019', 'D20260014', '2026-01-15 08:30:00', 'completed', '2026-01-10 11:00:00');
INSERT INTO `appointments` VALUES (36, 'S20260019', 'D20260007', '2026-02-08 09:30:00', 'completed', '2026-02-03 08:00:00');
INSERT INTO `appointments` VALUES (37, 'S20260020', 'D20260006', '2026-01-22 11:00:00', 'completed', '2026-01-17 14:00:00');
INSERT INTO `appointments` VALUES (38, 'S20260021', 'D20260009', '2026-02-01 14:30:00', 'completed', '2026-01-27 09:00:00');
INSERT INTO `appointments` VALUES (39, 'S20260021', 'D20260011', '2026-03-12 08:30:00', 'cancelled', '2026-03-07 15:00:00');
INSERT INTO `appointments` VALUES (40, 'S20260022', 'D20260013', '2026-02-12 10:00:00', 'completed', '2026-02-07 10:30:00');
INSERT INTO `appointments` VALUES (41, 'S20260022', 'D20260002', '2026-03-22 14:00:00', 'pending', '2026-03-17 08:00:00');
INSERT INTO `appointments` VALUES (42, 'S20260022', 'D20260010', '2026-04-01 10:00:00', 'pending', '2026-03-27 15:00:00');
INSERT INTO `appointments` VALUES (43, 'S20260023', 'D20260005', '2026-02-18 15:00:00', 'completed', '2026-02-13 11:00:00');
INSERT INTO `appointments` VALUES (44, 'S20260024', 'D20260008', '2026-02-22 09:00:00', 'completed', '2026-02-17 09:00:00');
INSERT INTO `appointments` VALUES (45, 'S20260025', 'D20260010', '2026-02-25 10:30:00', 'completed', '2026-02-20 13:00:00');
INSERT INTO `appointments` VALUES (46, 'S20260025', 'D20260003', '2026-03-30 09:00:00', 'pending', '2026-03-25 10:00:00');
INSERT INTO `appointments` VALUES (47, 'S20260026', 'D20260001', '2025-09-05 08:30:00', 'completed', '2025-08-31 14:00:00');
INSERT INTO `appointments` VALUES (48, 'S20260026', 'D20260012', '2026-01-30 13:30:00', 'completed', '2026-01-25 08:30:00');
INSERT INTO `appointments` VALUES (49, 'S20260027', 'D20260014', '2025-09-12 15:00:00', 'completed', '2025-09-07 09:00:00');
INSERT INTO `appointments` VALUES (50, 'S20260027', 'D20260006', '2025-12-28 14:00:00', 'completed', '2025-12-23 10:00:00');
INSERT INTO `appointments` VALUES (51, 'S20260027', 'D20260015', '2026-03-08 11:00:00', 'pending', '2026-03-03 14:30:00');
INSERT INTO `appointments` VALUES (52, 'S20260028', 'D20260006', '2025-09-25 09:30:00', 'completed', '2025-09-20 11:00:00');
INSERT INTO `appointments` VALUES (53, 'S20260028', 'D20260007', '2025-12-28 14:00:00', 'completed', '2025-12-23 10:00:00');
INSERT INTO `appointments` VALUES (54, 'S20260029', 'D20260011', '2025-10-02 11:00:00', 'completed', '2025-09-27 08:00:00');
INSERT INTO `appointments` VALUES (55, 'S20260029', 'D20260013', '2026-02-14 09:00:00', 'completed', '2026-02-09 14:30:00');
INSERT INTO `appointments` VALUES (56, 'S20260030', 'D20260002', '2025-10-10 14:30:00', 'completed', '2025-10-05 09:00:00');
INSERT INTO `appointments` VALUES (57, 'S20260030', 'D20260005', '2026-03-17 15:30:00', 'pending', '2026-03-12 11:00:00');
INSERT INTO `appointments` VALUES (58, 'S20260031', 'D20260008', '2025-10-18 08:30:00', 'completed', '2025-10-13 10:00:00');
INSERT INTO `appointments` VALUES (59, 'S20260031', 'D20260001', '2026-01-08 09:00:00', 'completed', '2026-01-03 08:30:00');
INSERT INTO `appointments` VALUES (60, 'S20260032', 'D20260015', '2025-10-25 10:00:00', 'completed', '2025-10-20 08:30:00');
INSERT INTO `appointments` VALUES (61, 'S20260032', 'D20260004', '2026-01-05 14:00:00', 'completed', '2025-12-31 14:00:00');
INSERT INTO `appointments` VALUES (62, 'S20260032', 'D20260010', '2026-03-24 09:00:00', 'pending', '2026-03-19 09:30:00');
INSERT INTO `appointments` VALUES (63, 'S20260033', 'D20260003', '2025-11-02 10:30:00', 'completed', '2025-10-28 14:00:00');
INSERT INTO `appointments` VALUES (64, 'S20260034', 'D20260006', '2025-11-08 14:45:00', 'completed', '2025-11-03 09:00:00');
INSERT INTO `appointments` VALUES (65, 'S20260034', 'D20260009', '2026-02-01 09:30:00', 'completed', '2026-01-27 11:00:00');
INSERT INTO `appointments` VALUES (66, 'S20260035', 'D20260005', '2025-11-12 09:15:00', 'completed', '2025-11-07 11:00:00');
INSERT INTO `appointments` VALUES (67, 'S20260036', 'D20260014', '2025-11-18 15:30:00', 'completed', '2025-11-13 10:00:00');
INSERT INTO `appointments` VALUES (68, 'S20260036', 'D20260002', '2026-01-23 08:30:00', 'completed', '2026-01-18 10:00:00');
INSERT INTO `appointments` VALUES (69, 'S20260036', 'D20260011', '2026-03-16 11:00:00', 'pending', '2026-03-11 09:00:00');
INSERT INTO `appointments` VALUES (70, 'S20260037', 'D20260010', '2025-11-22 10:00:00', 'completed', '2025-11-17 14:30:00');
INSERT INTO `appointments` VALUES (71, 'S20260038', 'D20260004', '2025-11-28 14:20:00', 'completed', '2025-11-23 09:00:00');
INSERT INTO `appointments` VALUES (72, 'S20260038', 'D20260012', '2026-02-04 15:00:00', 'completed', '2026-01-30 14:00:00');
INSERT INTO `appointments` VALUES (73, 'S20260039', 'D20260011', '2025-12-02 09:45:00', 'completed', '2025-11-27 11:00:00');
INSERT INTO `appointments` VALUES (74, 'S20260040', 'D20260003', '2025-12-06 11:00:00', 'completed', '2025-12-01 10:30:00');
INSERT INTO `appointments` VALUES (75, 'S20260040', 'D20260008', '2026-01-31 09:00:00', 'completed', '2026-01-26 08:30:00');
INSERT INTO `appointments` VALUES (76, 'S20260041', 'D20260008', '2025-12-10 14:30:00', 'completed', '2025-12-05 13:00:00');
INSERT INTO `appointments` VALUES (77, 'S20260042', 'D20260015', '2025-12-14 09:00:00', 'completed', '2025-12-09 08:00:00');
INSERT INTO `appointments` VALUES (78, 'S20260042', 'D20260007', '2026-02-12 14:00:00', 'completed', '2026-02-07 11:30:00');
INSERT INTO `appointments` VALUES (79, 'S20260043', 'D20260002', '2025-12-18 10:30:00', 'completed', '2025-12-13 15:00:00');
INSERT INTO `appointments` VALUES (80, 'S20260043', 'D20260014', '2026-03-04 10:00:00', 'pending', '2026-02-27 09:00:00');
INSERT INTO `appointments` VALUES (81, 'S20260044', 'D20260007', '2025-12-22 15:00:00', 'completed', '2025-12-17 09:30:00');
INSERT INTO `appointments` VALUES (82, 'S20260045', 'D20260012', '2025-12-26 08:30:00', 'completed', '2025-12-21 14:00:00');
INSERT INTO `appointments` VALUES (83, 'S20260045', 'D20260001', '2026-02-20 13:00:00', 'completed', '2026-02-15 15:00:00');
INSERT INTO `appointments` VALUES (84, 'S20260045', 'D20260005', '2026-03-28 10:00:00', 'pending', '2026-03-23 13:00:00');
INSERT INTO `appointments` VALUES (85, 'S20260046', 'D20260001', '2025-12-30 11:00:00', 'completed', '2025-12-25 10:00:00');
INSERT INTO `appointments` VALUES (86, 'S20260047', 'D20260006', '2026-01-03 14:00:00', 'completed', '2025-12-29 13:30:00');
INSERT INTO `appointments` VALUES (87, 'S20260047', 'D20260013', '2026-02-18 09:00:00', 'completed', '2026-02-13 10:00:00');
INSERT INTO `appointments` VALUES (88, 'S20260048', 'D20260009', '2026-01-07 09:30:00', 'completed', '2026-01-02 08:00:00');
INSERT INTO `appointments` VALUES (89, 'S20260049', 'D20260013', '2026-01-11 15:00:00', 'completed', '2026-01-06 11:00:00');
INSERT INTO `appointments` VALUES (90, 'S20260049', 'D20260004', '2026-02-22 09:00:00', 'completed', '2026-02-17 15:00:00');
INSERT INTO `appointments` VALUES (91, 'S20260050', 'D20260005', '2026-01-15 10:00:00', 'completed', '2026-01-10 09:00:00');
INSERT INTO `appointments` VALUES (92, 'S20260051', 'D20260010', '2026-01-19 14:30:00', 'completed', '2026-01-14 15:30:00');
INSERT INTO `appointments` VALUES (93, 'S20260051', 'D20260002', '2026-03-05 08:30:00', 'pending', '2026-02-28 10:00:00');
INSERT INTO `appointments` VALUES (94, 'S20260052', 'D20260002', '2026-01-23 08:30:00', 'completed', '2026-01-18 10:00:00');
INSERT INTO `appointments` VALUES (95, 'S20260053', 'D20260014', '2026-01-27 11:30:00', 'completed', '2026-01-22 13:00:00');
INSERT INTO `appointments` VALUES (96, 'S20260053', 'D20260009', '2026-03-08 14:30:00', 'pending', '2026-03-03 11:00:00');
INSERT INTO `appointments` VALUES (97, 'S20260054', 'D20260008', '2026-01-31 09:00:00', 'completed', '2026-01-26 08:30:00');
INSERT INTO `appointments` VALUES (98, 'S20260055', 'D20260004', '2026-02-04 15:00:00', 'completed', '2026-01-30 14:00:00');
INSERT INTO `appointments` VALUES (99, 'S20260055', 'D20260015', '2026-03-20 09:00:00', 'pending', '2026-03-15 10:00:00');
INSERT INTO `appointments` VALUES (100, 'S20260056', 'D20260011', '2026-02-08 10:30:00', 'completed', '2026-02-03 09:00:00');
INSERT INTO `appointments` VALUES (101, 'S20260057', 'D20260007', '2026-02-12 14:00:00', 'completed', '2026-02-07 11:30:00');
INSERT INTO `appointments` VALUES (102, 'S20260057', 'D20260001', '2026-03-25 09:00:00', 'pending', '2026-03-20 08:00:00');
INSERT INTO `appointments` VALUES (103, 'S20260058', 'D20260015', '2026-02-16 08:00:00', 'completed', '2026-02-11 10:00:00');
INSERT INTO `appointments` VALUES (104, 'S20260059', 'D20260001', '2026-02-20 13:00:00', 'completed', '2026-02-15 15:00:00');
INSERT INTO `appointments` VALUES (105, 'S20260059', 'D20260012', '2026-03-29 14:00:00', 'pending', '2026-03-24 14:30:00');
INSERT INTO `appointments` VALUES (106, 'S20260060', 'D20260003', '2026-02-24 09:30:00', 'completed', '2026-02-19 08:00:00');
INSERT INTO `appointments` VALUES (107, 'S20260060', 'D20260006', '2026-03-12 10:00:00', 'pending', '2026-03-07 13:00:00');
INSERT INTO `appointments` VALUES (108, 'S20260061', 'D20260012', '2026-02-28 16:00:00', 'pending', '2026-02-23 13:30:00');
INSERT INTO `appointments` VALUES (109, 'S20260062', 'D20260006', '2026-03-04 10:00:00', 'pending', '2026-02-27 09:00:00');
INSERT INTO `appointments` VALUES (110, 'S20260062', 'D20260010', '2025-10-22 14:30:00', 'completed', '2025-10-17 08:00:00');
INSERT INTO `appointments` VALUES (111, 'S20260063', 'D20260009', '2026-03-08 14:30:00', 'pending', '2026-03-03 11:00:00');
INSERT INTO `appointments` VALUES (112, 'S20260064', 'D20260005', '2026-03-12 08:30:00', 'pending', '2026-03-07 14:30:00');
INSERT INTO `appointments` VALUES (113, 'S20260064', 'D20260014', '2025-11-05 11:00:00', 'completed', '2025-10-31 13:30:00');
INSERT INTO `appointments` VALUES (114, 'S20260065', 'D20260013', '2026-03-16 11:00:00', 'pending', '2026-03-11 09:00:00');
INSERT INTO `appointments` VALUES (115, 'S20260066', 'D20260002', '2026-03-20 15:30:00', 'pending', '2026-03-15 10:30:00');
INSERT INTO `appointments` VALUES (116, 'S20260066', 'D20260008', '2025-11-19 09:00:00', 'completed', '2025-11-14 10:00:00');
INSERT INTO `appointments` VALUES (117, 'S20260066', 'D20260004', '2025-12-03 15:00:00', 'completed', '2025-11-28 09:30:00');
INSERT INTO `appointments` VALUES (118, 'S20260067', 'D20260010', '2026-03-24 09:00:00', 'pending', '2026-03-19 13:00:00');
INSERT INTO `appointments` VALUES (119, 'S20260068', 'D20260014', '2026-03-28 13:30:00', 'pending', '2026-03-23 08:30:00');
INSERT INTO `appointments` VALUES (120, 'S20260068', 'D20260003', '2025-11-09 11:00:00', 'completed', '2025-11-04 10:00:00');
INSERT INTO `appointments` VALUES (121, 'S20260069', 'D20260008', '2026-04-01 10:00:00', 'pending', '2026-03-27 15:00:00');
INSERT INTO `appointments` VALUES (122, 'S20260070', 'D20260004', '2025-10-05 09:00:00', 'completed', '2025-09-30 10:00:00');
INSERT INTO `appointments` VALUES (123, 'S20260070', 'D20260011', '2025-11-16 14:30:00', 'completed', '2025-11-11 08:00:00');
INSERT INTO `appointments` VALUES (124, 'S20260071', 'D20260011', '2025-10-12 14:00:00', 'completed', '2025-10-07 08:30:00');
INSERT INTO `appointments` VALUES (125, 'S20260072', 'D20260015', '2025-10-19 10:30:00', 'completed', '2025-10-14 13:00:00');
INSERT INTO `appointments` VALUES (126, 'S20260072', 'D20260007', '2025-11-30 13:00:00', 'completed', '2025-11-25 11:30:00');
INSERT INTO `appointments` VALUES (127, 'S20260073', 'D20260007', '2025-10-26 15:00:00', 'completed', '2025-10-21 09:00:00');
INSERT INTO `appointments` VALUES (128, 'S20260073', 'D20260002', '2025-12-21 08:00:00', 'completed', '2025-12-16 10:30:00');
INSERT INTO `appointments` VALUES (129, 'S20260073', 'D20260009', '2026-01-11 15:00:00', 'completed', '2026-01-06 11:00:00');
INSERT INTO `appointments` VALUES (130, 'S20260074', 'D20260001', '2025-11-02 08:30:00', 'completed', '2025-10-28 14:30:00');
INSERT INTO `appointments` VALUES (131, 'S20260075', 'D20260003', '2025-11-09 11:00:00', 'completed', '2025-11-04 10:00:00');
INSERT INTO `appointments` VALUES (132, 'S20260075', 'D20260012', '2025-12-26 08:30:00', 'completed', '2025-12-21 14:00:00');
INSERT INTO `appointments` VALUES (133, 'S20260076', 'D20260012', '2025-11-16 14:30:00', 'completed', '2025-11-11 08:00:00');
INSERT INTO `appointments` VALUES (134, 'S20260077', 'D20260006', '2025-11-23 09:00:00', 'completed', '2025-11-18 15:00:00');
INSERT INTO `appointments` VALUES (135, 'S20260077', 'D20260015', '2026-01-05 14:00:00', 'completed', '2025-12-31 14:00:00');
INSERT INTO `appointments` VALUES (136, 'S20260078', 'D20260009', '2025-11-30 13:00:00', 'completed', '2025-11-25 11:30:00');
INSERT INTO `appointments` VALUES (137, 'S20260078', 'D20260005', '2026-02-18 15:00:00', 'completed', '2026-02-13 11:00:00');
INSERT INTO `appointments` VALUES (138, 'S20260079', 'D20260005', '2025-12-07 10:00:00', 'completed', '2025-12-02 09:00:00');
INSERT INTO `appointments` VALUES (139, 'S20260080', 'D20260013', '2025-12-14 15:30:00', 'completed', '2025-12-09 14:00:00');
INSERT INTO `appointments` VALUES (140, 'S20260080', 'D20260008', '2026-01-31 09:00:00', 'completed', '2026-01-26 08:30:00');
INSERT INTO `appointments` VALUES (141, 'S20260080', 'D20260004', '2026-03-18 15:30:00', 'pending', '2026-03-13 10:00:00');
INSERT INTO `appointments` VALUES (142, 'S20260081', 'D20260002', '2025-12-21 08:00:00', 'completed', '2025-12-16 10:30:00');
INSERT INTO `appointments` VALUES (143, 'S20260082', 'D20260010', '2025-12-28 11:30:00', 'completed', '2025-12-23 08:00:00');
INSERT INTO `appointments` VALUES (144, 'S20260082', 'D20260003', '2026-02-24 09:30:00', 'completed', '2026-02-19 08:00:00');
INSERT INTO `appointments` VALUES (145, 'S20260083', 'D20260014', '2026-01-04 14:00:00', 'completed', '2025-12-30 13:30:00');
INSERT INTO `appointments` VALUES (146, 'S20260084', 'D20260008', '2026-01-11 09:30:00', 'completed', '2026-01-06 10:00:00');
INSERT INTO `appointments` VALUES (147, 'S20260084', 'D20260001', '2026-02-28 16:00:00', 'pending', '2026-02-23 13:30:00');
INSERT INTO `appointments` VALUES (148, 'S20260085', 'D20260004', '2026-01-18 15:00:00', 'completed', '2026-01-13 08:30:00');
INSERT INTO `appointments` VALUES (149, 'S20260086', 'D20260011', '2026-01-25 10:00:00', 'completed', '2026-01-20 14:00:00');
INSERT INTO `appointments` VALUES (150, 'S20260086', 'D20260013', '2026-03-12 08:30:00', 'cancelled', '2026-03-07 15:00:00');
INSERT INTO `appointments` VALUES (151, 'S20260087', 'D20260015', '2026-02-01 13:30:00', 'completed', '2026-01-27 09:00:00');
INSERT INTO `appointments` VALUES (152, 'S20260088', 'D20260007', '2026-02-08 08:00:00', 'completed', '2026-02-03 11:30:00');
INSERT INTO `appointments` VALUES (153, 'S20260088', 'D20260010', '2026-03-22 14:00:00', 'pending', '2026-03-17 08:00:00');
INSERT INTO `appointments` VALUES (154, 'S20260089', 'D20260001', '2026-02-15 14:30:00', 'completed', '2026-02-10 10:00:00');
INSERT INTO `appointments` VALUES (155, 'S20260090', 'D20260003', '2026-02-22 09:00:00', 'completed', '2026-02-17 15:00:00');
INSERT INTO `appointments` VALUES (156, 'S20260090', 'D20260006', '2026-03-08 15:00:00', 'pending', '2026-03-03 13:00:00');
INSERT INTO `appointments` VALUES (157, 'S20260091', 'D20260012', '2026-03-01 11:30:00', 'pending', '2026-02-24 08:30:00');
INSERT INTO `appointments` VALUES (158, 'S20260092', 'D20260006', '2026-03-08 15:00:00', 'pending', '2026-03-03 13:00:00');
INSERT INTO `appointments` VALUES (159, 'S20260092', 'D20260002', '2025-10-08 09:00:00', 'completed', '2025-10-03 10:00:00');
INSERT INTO `appointments` VALUES (160, 'S20260093', 'D20260009', '2026-03-15 08:30:00', 'pending', '2026-03-10 10:30:00');
INSERT INTO `appointments` VALUES (161, 'S20260094', 'D20260005', '2026-03-22 10:00:00', 'pending', '2026-03-17 09:00:00');
INSERT INTO `appointments` VALUES (162, 'S20260094', 'D20260014', '2025-12-14 09:00:00', 'completed', '2025-12-09 08:00:00');
INSERT INTO `appointments` VALUES (163, 'S20260095', 'D20260013', '2026-03-29 14:00:00', 'pending', '2026-03-24 14:30:00');
INSERT INTO `appointments` VALUES (164, 'S20260096', 'D20260002', '2025-10-08 09:00:00', 'completed', '2025-10-03 10:00:00');
INSERT INTO `appointments` VALUES (165, 'S20260096', 'D20260015', '2025-11-23 09:00:00', 'completed', '2025-11-18 15:00:00');
INSERT INTO `appointments` VALUES (166, 'S20260096', 'D20260007', '2026-01-15 08:30:00', 'completed', '2026-01-10 11:00:00');
INSERT INTO `appointments` VALUES (167, 'S20260097', 'D20260010', '2025-10-22 14:30:00', 'completed', '2025-10-17 08:00:00');
INSERT INTO `appointments` VALUES (168, 'S20260098', 'D20260014', '2025-11-05 11:00:00', 'completed', '2025-10-31 13:30:00');
INSERT INTO `appointments` VALUES (169, 'S20260098', 'D20260001', '2026-01-22 11:00:00', 'completed', '2026-01-17 14:00:00');
INSERT INTO `appointments` VALUES (170, 'S20260099', 'D20260008', '2025-11-19 09:00:00', 'completed', '2025-11-14 10:00:00');
INSERT INTO `appointments` VALUES (171, 'S20260100', 'D20260004', '2025-12-03 15:00:00', 'completed', '2025-11-28 09:30:00');
INSERT INTO `appointments` VALUES (172, 'S20260100', 'D20260011', '2026-01-14 10:30:00', 'completed', '2026-01-09 14:00:00');
INSERT INTO `appointments` VALUES (173, 'S20260033', 'D20260009', '2026-03-03 10:30:00', 'pending', '2026-02-26 15:00:00');
INSERT INTO `appointments` VALUES (174, 'S20260037', 'D20260004', '2026-01-28 15:00:00', 'completed', '2026-01-23 14:00:00');
INSERT INTO `appointments` VALUES (175, 'S20260039', 'D20260012', '2026-02-10 15:30:00', 'pending', '2026-02-05 10:00:00');
INSERT INTO `appointments` VALUES (176, 'S20260041', 'D20260015', '2026-03-10 10:00:00', 'pending', '2026-03-05 15:00:00');
INSERT INTO `appointments` VALUES (177, 'S20260044', 'D20260005', '2026-02-25 10:30:00', 'completed', '2026-02-20 13:00:00');
INSERT INTO `appointments` VALUES (178, 'S20260046', 'D20260013', '2026-03-20 10:00:00', 'pending', '2026-03-15 09:00:00');
INSERT INTO `appointments` VALUES (179, 'S20260050', 'D20260008', '2026-02-22 09:00:00', 'completed', '2026-02-17 09:00:00');
INSERT INTO `appointments` VALUES (180, 'S20260052', 'D20260003', '2026-03-30 09:00:00', 'pending', '2026-03-25 10:00:00');
INSERT INTO `appointments` VALUES (181, 'S20260054', 'D20260007', '2026-02-08 09:30:00', 'completed', '2026-02-03 08:00:00');
INSERT INTO `appointments` VALUES (182, 'S20260056', 'D20260010', '2026-03-24 09:00:00', 'pending', '2026-03-19 09:30:00');
INSERT INTO `appointments` VALUES (183, 'S20260058', 'D20260002', '2026-03-22 14:00:00', 'pending', '2026-03-17 08:00:00');
INSERT INTO `appointments` VALUES (184, 'S20260061', 'D20260006', '2026-03-04 10:00:00', 'pending', '2026-02-27 09:00:00');
INSERT INTO `appointments` VALUES (185, 'S20260063', 'D20260011', '2026-03-16 11:00:00', 'pending', '2026-03-11 09:00:00');
INSERT INTO `appointments` VALUES (186, 'S20260065', 'D20260009', '2026-03-08 14:30:00', 'pending', '2026-03-03 11:00:00');
INSERT INTO `appointments` VALUES (187, 'S20260067', 'D20260005', '2026-03-28 10:00:00', 'pending', '2026-03-23 13:00:00');
INSERT INTO `appointments` VALUES (188, 'S20260069', 'D20260001', '2026-03-25 09:00:00', 'pending', '2026-03-20 08:00:00');
INSERT INTO `appointments` VALUES (189, 'S20260071', 'D20260014', '2026-03-04 10:00:00', 'pending', '2026-02-27 09:00:00');
INSERT INTO `appointments` VALUES (190, 'S20260074', 'D20260004', '2026-03-18 15:30:00', 'pending', '2026-03-13 10:00:00');
INSERT INTO `appointments` VALUES (191, 'S20260076', 'D20260015', '2026-03-08 11:00:00', 'pending', '2026-03-03 14:30:00');
INSERT INTO `appointments` VALUES (192, 'S20260079', 'D20260012', '2026-03-01 11:30:00', 'pending', '2026-02-24 08:30:00');
INSERT INTO `appointments` VALUES (193, 'S20260081', 'D20260003', '2026-02-24 09:30:00', 'completed', '2026-02-19 08:00:00');
INSERT INTO `appointments` VALUES (194, 'S20260083', 'D20260008', '2026-03-15 10:30:00', 'pending', '2026-03-10 11:00:00');
INSERT INTO `appointments` VALUES (195, 'S20260085', 'D20260013', '2026-03-29 14:00:00', 'pending', '2026-03-24 14:30:00');
INSERT INTO `appointments` VALUES (196, 'S20260087', 'D20260007', '2026-03-12 14:00:00', 'pending', '2026-03-07 11:30:00');
INSERT INTO `appointments` VALUES (197, 'S20260089', 'D20260010', '2026-03-20 15:30:00', 'pending', '2026-03-15 10:30:00');
INSERT INTO `appointments` VALUES (198, 'S20260091', 'D20260002', '2026-03-05 08:30:00', 'pending', '2026-02-28 10:00:00');
INSERT INTO `appointments` VALUES (199, 'S20260093', 'D20260004', '2026-03-22 10:00:00', 'pending', '2026-03-17 09:00:00');
INSERT INTO `appointments` VALUES (200, 'S20260095', 'D20260001', '2026-03-28 10:00:00', 'pending', '2026-03-23 13:00:00');

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `dept_id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `intro` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`dept_id`) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  CONSTRAINT `department_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of department
-- ----------------------------
INSERT INTO `department` VALUES (15, 'D20260001', '内科', '常见病、慢性病诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (16, 'D20260002', '妇产科', '女性健康、孕期保健', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (17, 'D20260003', '外科', '手术治疗、外伤处理', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (18, 'D20260004', '儿科', '儿童疾病预防与治疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (19, 'D20260005', '急诊科', '急诊急救、突发疾病', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (20, 'D20260006', '眼科', '眼部疾病诊疗、视力保健', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (21, 'D20260007', '耳鼻喉科', '耳、鼻、咽喉疾病诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (22, 'D20260008', '皮肤科', '皮肤病、过敏诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (23, 'D20260009', '口腔科', '口腔疾病、牙齿诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (24, 'D20260010', '中医科', '中医调理、传统诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (25, 'D20260011', '康复科', '术后康复、功能恢复', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (26, 'D20260012', '精神科', '心理疏导、精神疾病诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (27, 'D20260013', '全科', '综合诊疗、健康管理', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (28, 'D20260014', '内科', '心血管、呼吸内科诊疗', '2025-07-01 09:00:00');
INSERT INTO `department` VALUES (29, 'D20260015', '全科', '综合诊疗、健康管理', '2025-07-01 09:00:00');

-- ----------------------------
-- Table structure for doctor
-- ----------------------------
DROP TABLE IF EXISTS `doctor`;
CREATE TABLE `doctor`  (
  `doctor_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'doctor',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `birthday` date NULL DEFAULT NULL,
  `gender` enum('男','女') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`doctor_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doctor
-- ----------------------------
INSERT INTO `doctor` VALUES ('D20260001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王浩', 'doctor', '13725468921', '1983-03-12', '男', '2025-07-01 09:30:15');
INSERT INTO `doctor` VALUES ('D20260002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘淑华', 'doctor', '13956217834', '1985-07-25', '女', '2025-07-03 10:15:22');
INSERT INTO `doctor` VALUES ('D20260003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李刚', 'doctor', '13812569742', '1984-11-08', '男', '2025-07-06 08:40:33');
INSERT INTO `doctor` VALUES ('D20260004', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张桂兰', 'doctor', '15023657812', '1986-05-19', '女', '2025-07-08 09:22:10');
INSERT INTO `doctor` VALUES ('D20260005', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈明', 'doctor', '15932651478', '1982-09-03', '男', '2025-07-11 15:10:05');
INSERT INTO `doctor` VALUES ('D20260006', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王丽', 'doctor', '13625417893', '1987-01-27', '女', '2025-07-13 11:33:41');
INSERT INTO `doctor` VALUES ('D20260007', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '黄建国', 'doctor', '15862351479', '1981-06-14', '男', '2025-07-16 14:25:19');
INSERT INTO `doctor` VALUES ('D20260008', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '吴秀琴', 'doctor', '13526478135', '1988-12-09', '女', '2025-07-18 09:08:37');
INSERT INTO `doctor` VALUES ('D20260009', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '赵勇', 'doctor', '15132654782', '1980-04-21', '男', '2025-07-21 16:42:03');
INSERT INTO `doctor` VALUES ('D20260010', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '周敏', 'doctor', '13425678193', '1989-08-16', '女', '2025-07-23 10:51:26');
INSERT INTO `doctor` VALUES ('D20260011', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '徐志远', 'doctor', '18265341792', '1985-02-05', '男', '2025-07-26 08:29:55');
INSERT INTO `doctor` VALUES ('D20260012', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '孙玉梅', 'doctor', '18756243195', '1990-10-30', '女', '2025-07-28 13:14:48');
INSERT INTO `doctor` VALUES ('D20260013', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '马杰', 'doctor', '18832561479', '1982-07-18', '男', '2025-08-02 11:03:32');
INSERT INTO `doctor` VALUES ('D20260014', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '胡晓燕', 'doctor', '18562347192', '1991-03-22', '女', '2025-08-05 09:47:16');
INSERT INTO `doctor` VALUES ('D20260015', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '朱伟', 'doctor', '18625341769', '1979-11-11', '男', '2025-08-07 15:36:09');

-- ----------------------------
-- Table structure for medical_records
-- ----------------------------
DROP TABLE IF EXISTS `medical_records`;
CREATE TABLE `medical_records`  (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `appointment_id` int NULL DEFAULT NULL,
  `diagnosis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `prescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`record_id`) USING BTREE,
  UNIQUE INDEX `appointment_id`(`appointment_id` ASC) USING BTREE,
  INDEX `created_by`(`created_by` ASC) USING BTREE,
  CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `medical_records_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `doctor` (`doctor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 148 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medical_records
-- ----------------------------
INSERT INTO `medical_records` VALUES (1, 1, '上呼吸道感染', '阿莫西林胶囊0.5g tid×5天，复方氨酚烷胺胶囊1粒 bid×3天', '多饮水，注意休息，避免劳累', 'D20260001', '2025-09-03 10:15:00');
INSERT INTO `medical_records` VALUES (2, 2, '过敏性皮炎', '氯雷他定片10mg qd×7天，糠酸莫米松乳膏外用 qd×5天', '避免接触过敏源，忌辛辣刺激食物', 'D20260005', '2025-11-15 15:00:00');
INSERT INTO `medical_records` VALUES (3, 4, '急性肠胃炎', '蒙脱石散3g tid×3天，口服补液盐Ⅲ 1包 tid×2天', '清淡饮食，避免生冷油腻，多休息', 'D20260002', '2025-09-10 11:00:00');
INSERT INTO `medical_records` VALUES (4, 5, '结膜炎', '左氧氟沙星滴眼液 qid×7天', '注意用眼卫生，勤洗手，避免揉眼', 'D20260010', '2025-12-05 09:30:00');
INSERT INTO `medical_records` VALUES (5, 6, '慢性胃炎', '奥美拉唑20mg bid×14天，铝碳酸镁咀嚼片2片 tid×7天', '规律饮食，少食多餐，避免辛辣', 'D20260003', '2025-09-18 14:45:00');
INSERT INTO `medical_records` VALUES (6, 7, '小儿感冒', '小儿氨酚黄那敏颗粒1袋 tid×3天，利巴韦林颗粒50mg tid×3天', '多喝水，注意保暖，监测体温', 'D20260004', '2025-09-22 11:30:00');
INSERT INTO `medical_records` VALUES (7, 8, '急性支气管炎', '氨溴索口服液10ml tid×7天，头孢克肟0.1g bid×5天', '多喝水，避免烟酒刺激，保持室内通风', 'D20260014', '2026-01-08 09:00:00');
INSERT INTO `medical_records` VALUES (8, 10, '近视', '无', '建议配镜矫正，定期复查视力，注意用眼卫生', 'D20260006', '2025-10-08 10:00:00');
INSERT INTO `medical_records` VALUES (9, 11, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐低脂饮食，监测血压，定期复诊', 'D20260001', '2025-12-18 14:30:00');
INSERT INTO `medical_records` VALUES (10, 12, '急性咽炎', '蒲地蓝消炎口服液10ml tid×5天，开喉剑喷雾剂外用 tid×3天', '多喝水，少说话，避免辛辣刺激', 'D20260007', '2025-10-15 15:30:00');
INSERT INTO `medical_records` VALUES (11, 13, '颈椎病', '颈复康颗粒5g tid×14天，洛索洛芬钠60mg bid×5天', '避免长时间低头，多做颈部运动，枕头高度适中', 'D20260013', '2025-10-20 09:15:00');
INSERT INTO `medical_records` VALUES (12, 15, '湿疹', '糠酸莫米松乳膏外用 qd×7天，氯雷他定片10mg qd×7天', '避免搔抓，保持皮肤湿润，穿着棉质衣物', 'D20260008', '2025-10-28 09:40:00');
INSERT INTO `medical_records` VALUES (13, 16, '痤疮', '阿达帕林凝胶外用 qd×14天，夫西地酸乳膏外用 bid×7天', '注意面部清洁，清淡饮食，避免熬夜', 'D20260008', '2025-09-03 09:00:00');
INSERT INTO `medical_records` VALUES (14, 17, '耳鸣', '甲钴胺片0.5mg tid×14天，银杏叶片40mg tid×14天', '避免噪音环境，保证充足睡眠，减少耳机使用', 'D20260007', '2025-12-22 14:00:00');
INSERT INTO `medical_records` VALUES (15, 18, '普通感冒', '酚麻美敏片1粒 tid×3天', '多休息，多饮水，注意保暖', 'D20260013', '2026-02-05 09:20:00');
INSERT INTO `medical_records` VALUES (16, 19, '干眼症', '玻璃酸钠滴眼液 qid×14天，聚乙二醇滴眼液 qid×14天', '减少用眼时间，适当热敷，多眨眼', 'D20260006', '2025-11-10 14:25:00');
INSERT INTO `medical_records` VALUES (17, 20, '功能性消化不良', '莫沙必利5mg tid×7天，复方消化酶胶囊1粒 tid×7天', '规律饮食，避免暴饮暴食，细嚼慢咽', 'D20260003', '2026-01-18 11:30:00');
INSERT INTO `medical_records` VALUES (18, 21, '牙周炎', '甲硝唑片0.2g tid×5天，复方氯己定含漱液 tid×7天', '保持口腔清洁，正确刷牙，使用牙线，定期洁牙', 'D20260009', '2025-11-20 10:00:00');
INSERT INTO `medical_records` VALUES (19, 22, '焦虑症', '舍曲林50mg qd×14天，心理疏导每周1次', '规律作息，避免压力，多与人沟通', 'D20260012', '2025-11-25 15:30:00');
INSERT INTO `medical_records` VALUES (20, 23, '过敏性结膜炎', '色甘酸钠滴眼液 qid×7天，奥洛他定滴眼液 bid×7天', '避免接触花粉等过敏原，注意眼部卫生', 'D20260006', '2026-01-12 09:00:00');
INSERT INTO `medical_records` VALUES (21, 24, '急性肠胃炎', '蒙脱石散3g tid×3天，口服补液盐', '清淡饮食，注意饮食卫生', 'D20260014', '2025-12-01 10:30:00');
INSERT INTO `medical_records` VALUES (22, 25, '抑郁症', '氟西汀20mg qd×21天，认知行为治疗', '家人陪伴，适当运动，定期复诊', 'D20260012', '2025-12-08 11:30:00');
INSERT INTO `medical_records` VALUES (23, 27, '产后康复', '盆底肌康复训练每周2次，益气养血口服液10ml bid×14天', '避免劳累，均衡饮食，注意保暖', 'D20260002', '2025-12-15 15:00:00');
INSERT INTO `medical_records` VALUES (24, 30, '心律失常', '美托洛尔25mg bid×30天', '监测心率，定期复查心电图，避免剧烈运动', 'D20260015', '2025-12-20 09:30:00');
INSERT INTO `medical_records` VALUES (25, 31, '小儿腹泻', '双歧杆菌三联活菌2粒 tid×5天，蒙脱石散3g tid×3天', '清淡饮食，注意补水，避免脱水', 'D20260004', '2026-01-28 15:30:00');
INSERT INTO `medical_records` VALUES (26, 32, '鼻窦炎', '头孢克肟0.1g bid×7天，桉柠蒎肠溶软胶囊0.3g tid×7天', '多喝水，避免用力擤鼻，使用生理盐水洗鼻', 'D20260007', '2026-01-05 11:00:00');
INSERT INTO `medical_records` VALUES (27, 33, '胃食管反流病', '雷贝拉唑20mg qd×28天，莫沙必利5mg tid×14天', '睡前3小时不进食，抬高床头，避免过饱', 'D20260001', '2026-01-10 14:30:00');
INSERT INTO `medical_records` VALUES (28, 35, '肺炎', '阿莫西林克拉维酸钾0.375g tid×7天，氨溴索口服液10ml tid×7天', '充分休息，多饮水，监测体温', 'D20260014', '2026-01-15 09:00:00');
INSERT INTO `medical_records` VALUES (29, 37, '近视散光', '无', '配镜矫正，定期复查，注意用眼卫生', 'D20260006', '2026-01-22 11:30:00');
INSERT INTO `medical_records` VALUES (30, 38, '中耳炎', '氧氟沙星滴耳液 tid×7天，头孢克肟0.1g bid×5天', '保持耳道干燥，避免进水，勿用力擤鼻', 'D20260007', '2026-02-08 10:00:00');
INSERT INTO `medical_records` VALUES (31, 39, '术后康复', '康复训练每日1次，布洛芬0.2g 必要时服用', '循序渐进锻炼，避免过度活动，定期评估', 'D20260011', '2026-02-01 15:00:00');
INSERT INTO `medical_records` VALUES (32, 40, '失眠', '安神补脑液10ml bid×14天，中医针灸每周2次', '规律作息，睡前避免使用电子产品，适当运动', 'D20260010', '2026-02-12 10:30:00');
INSERT INTO `medical_records` VALUES (33, 41, '荨麻疹', '西替利嗪10mg qd×7天', '避免可疑过敏原，穿着棉质衣物', 'D20260008', '2026-03-22 14:00:00');
INSERT INTO `medical_records` VALUES (34, 43, '过敏性鼻炎', '布地奈德鼻喷雾剂 bid×14天，氯雷他定10mg qd×7天', '避免接触过敏原，生理盐水洗鼻', 'D20260007', '2026-02-18 15:30:00');
INSERT INTO `medical_records` VALUES (35, 44, '干眼症', '聚乙二醇滴眼液 qid×14天', '多眨眼，适当休息，减少屏幕使用时间', 'D20260006', '2026-02-22 09:30:00');
INSERT INTO `medical_records` VALUES (36, 45, '急性扁桃体炎', '阿莫西林0.5g tid×5天，蒲地蓝消炎口服液10ml tid×5天', '温盐水漱口，多饮水，注意休息', 'D20260001', '2026-02-25 11:00:00');
INSERT INTO `medical_records` VALUES (37, 47, '牙龈炎', '复方氯己定含漱液 tid×7天', '正确刷牙，使用牙线，定期洁牙', 'D20260009', '2025-09-05 09:00:00');
INSERT INTO `medical_records` VALUES (38, 48, '哮喘', '布地奈德福莫特罗吸入剂 bid，沙丁胺醇气雾剂按需使用', '规律用药，随身携带急救药，避免过敏原', 'D20260014', '2026-01-30 14:00:00');
INSERT INTO `medical_records` VALUES (39, 49, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生，勤洗手', 'D20260006', '2025-09-12 15:30:00');
INSERT INTO `medical_records` VALUES (40, 50, '慢性咽炎', '慢严舒柠颗粒5g tid×14天', '多喝水，少说话，避免烟酒刺激', 'D20260010', '2025-09-25 10:00:00');
INSERT INTO `medical_records` VALUES (41, 52, '脂溢性皮炎', '酮康唑洗剂外用 每周2次，他克莫司软膏外用 bid×14天', '规律作息，清淡饮食，避免熬夜', 'D20260008', '2025-12-28 14:30:00');
INSERT INTO `medical_records` VALUES (42, 53, '肩周炎', '洛索洛芬钠60mg tid×5天，康复训练每日1次', '适当功能锻炼，避免过度活动', 'D20260011', '2025-10-02 11:30:00');
INSERT INTO `medical_records` VALUES (43, 54, '皮肤过敏', '依巴斯汀10mg qd×7天', '避免接触过敏原', 'D20260008', '2026-02-14 09:30:00');
INSERT INTO `medical_records` VALUES (44, 56, '分泌性中耳炎', '桉柠蒎肠溶软胶囊0.3g tid×10天', '避免用力擤鼻，保持鼻腔通畅', 'D20260007', '2025-10-10 15:00:00');
INSERT INTO `medical_records` VALUES (45, 58, '高血压', '厄贝沙坦150mg qd×30天', '低盐饮食，监测血压，定期复诊', 'D20260001', '2025-10-18 09:00:00');
INSERT INTO `medical_records` VALUES (46, 60, '小儿积食', '小儿健脾化积口服液10ml bid×5天，益生菌2袋 tid×5天', '清淡饮食，少食多餐，适当运动', 'D20260004', '2025-10-25 10:30:00');
INSERT INTO `medical_records` VALUES (47, 61, '睑板腺囊肿', '妥布霉素地塞米松眼膏外用 bid×7天', '热敷眼部，注意卫生，避免揉眼', 'D20260006', '2026-01-05 14:30:00');
INSERT INTO `medical_records` VALUES (48, 63, '过敏性皮炎', '地奈德乳膏外用 bid×5天，西替利嗪10mg qd×7天', '避免搔抓，穿着棉质衣物', 'D20260008', '2025-11-02 11:00:00');
INSERT INTO `medical_records` VALUES (49, 64, '慢性支气管炎', '氨茶碱0.1g tid×7天，氨溴索口服液10ml tid×7天', '避免受凉，戒烟，保持室内通风', 'D20260014', '2025-11-08 15:15:00');
INSERT INTO `medical_records` VALUES (50, 66, '角膜炎', '更昔洛韦滴眼液 qid×7天，左氧氟沙星滴眼液 qid×7天', '注意用眼卫生，避免揉眼', 'D20260006', '2026-02-01 10:00:00');
INSERT INTO `medical_records` VALUES (51, 67, '骨折术后康复', '康复训练每日1次，双氯芬酸二乙胺乳胶剂外用 tid×7天', '遵医嘱锻炼，避免负重，定期复查', 'D20260011', '2025-11-12 09:45:00');
INSERT INTO `medical_records` VALUES (52, 68, '毛囊炎', '莫匹罗星软膏外用 tid×5天', '保持皮肤清洁，避免搔抓', 'D20260008', '2025-11-18 16:00:00');
INSERT INTO `medical_records` VALUES (53, 70, '慢性胃炎', '铝碳酸镁咀嚼片2片 tid×14天', '规律饮食，避免刺激性食物', 'D20260001', '2025-11-22 10:30:00');
INSERT INTO `medical_records` VALUES (54, 71, '牙髓炎', '甲硝唑0.2g tid×5天，布洛芬0.2g 必要时服用', '及时口腔科就诊，保持口腔清洁', 'D20260009', '2025-11-28 14:50:00');
INSERT INTO `medical_records` VALUES (55, 73, '手足口病', '利巴韦林颗粒50mg tid×5天，炉甘石洗剂外用 tid', '居家隔离，注意手卫生，清淡饮食', 'D20260004', '2025-12-02 10:15:00');
INSERT INTO `medical_records` VALUES (56, 74, '功能性便秘', '乳果糖口服液15ml qd×7天，双歧杆菌三联活菌2粒 tid×14天', '多饮水，增加膳食纤维，适当运动', 'D20260010', '2025-12-06 11:30:00');
INSERT INTO `medical_records` VALUES (57, 76, '急性中耳炎', '头孢克肟0.1g bid×5天，氧氟沙星滴耳液 tid×5天', '保持耳道干燥，避免进水', 'D20260007', '2025-12-10 15:00:00');
INSERT INTO `medical_records` VALUES (58, 77, '高脂血症', '阿托伐他汀20mg qd×30天', '低脂饮食，适当运动，定期复查血脂', 'D20260015', '2025-12-14 09:30:00');
INSERT INTO `medical_records` VALUES (59, 79, '手部湿疹', '糠酸莫米松乳膏外用 qd×7天，尿素软膏外用 bid', '避免接触洗洁精等刺激物，戴手套', 'D20260008', '2025-12-18 11:00:00');
INSERT INTO `medical_records` VALUES (60, 81, '过敏性鼻炎', '布地奈德鼻喷雾剂 bid×14天', '避免接触过敏原', 'D20260007', '2025-12-22 15:30:00');
INSERT INTO `medical_records` VALUES (61, 82, '口腔溃疡', '西瓜霜喷剂外用 tid×5天，维生素B2片10mg tid×5天', '清淡饮食，避免辛辣，保持口腔卫生', 'D20260009', '2025-12-26 09:00:00');
INSERT INTO `medical_records` VALUES (62, 85, '感冒', '复方氨酚烷胺胶囊1粒 bid×3天', '多饮水，注意休息', 'D20260013', '2025-12-30 11:30:00');
INSERT INTO `medical_records` VALUES (63, 86, '近视', '无', '建议配镜，定期复查', 'D20260006', '2026-01-03 14:30:00');
INSERT INTO `medical_records` VALUES (64, 88, '皮炎', '丁酸氢化可的松乳膏外用 bid×5天', '避免搔抓，保持皮肤清洁', 'D20260008', '2026-01-07 10:00:00');
INSERT INTO `medical_records` VALUES (65, 89, '腰椎间盘突出', '塞来昔布0.2g bid×5天，康复训练每日1次', '腰背肌锻炼，避免久坐', 'D20260011', '2026-02-22 09:30:00');
INSERT INTO `medical_records` VALUES (66, 91, '急性咽炎', '蒲地蓝消炎口服液10ml tid×5天', '多喝水，少说话', 'D20260007', '2026-01-11 15:30:00');
INSERT INTO `medical_records` VALUES (67, 92, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2026-01-15 10:30:00');
INSERT INTO `medical_records` VALUES (68, 94, '干眼症', '玻璃酸钠滴眼液 qid×14天', '减少用眼时间', 'D20260006', '2026-01-23 09:00:00');
INSERT INTO `medical_records` VALUES (69, 95, '急性胃肠炎', '蒙脱石散3g tid×3天，口服补液盐', '清淡饮食，注意饮食卫生', 'D20260014', '2026-01-19 15:00:00');
INSERT INTO `medical_records` VALUES (70, 97, '荨麻疹', '氯雷他定10mg qd×5天', '避免可疑过敏原', 'D20260008', '2026-01-27 12:00:00');
INSERT INTO `medical_records` VALUES (71, 99, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2026-01-31 09:30:00');
INSERT INTO `medical_records` VALUES (72, 100, '牙周炎', '甲硝唑0.2g tid×5天', '保持口腔清洁', 'D20260009', '2026-02-04 15:30:00');
INSERT INTO `medical_records` VALUES (73, 102, '过敏性鼻炎', '氯雷他定10mg qd×7天，布地奈德鼻喷雾剂 bid×14天', '避免接触过敏原', 'D20260007', '2026-02-12 14:30:00');
INSERT INTO `medical_records` VALUES (74, 103, '感冒', '酚麻美敏片1粒 tid×3天', '多喝水，注意休息', 'D20260013', '2026-02-20 13:30:00');
INSERT INTO `medical_records` VALUES (75, 105, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2026-02-24 10:00:00');
INSERT INTO `medical_records` VALUES (76, 107, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓，保持皮肤湿润', 'D20260008', '2026-02-28 16:30:00');
INSERT INTO `medical_records` VALUES (77, 108, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐饮食，监测血压', 'D20260001', '2026-03-04 10:30:00');
INSERT INTO `medical_records` VALUES (78, 110, '小儿腹泻', '蒙脱石散3g tid×3天，口服补液盐', '清淡饮食，避免生冷', 'D20260004', '2025-10-22 15:00:00');
INSERT INTO `medical_records` VALUES (79, 113, '普通感冒', '复方氨酚烷胺胶囊1粒 bid×3天', '多饮水，注意休息', 'D20260015', '2025-11-05 11:30:00');
INSERT INTO `medical_records` VALUES (80, 115, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2026-03-20 16:00:00');
INSERT INTO `medical_records` VALUES (81, 116, '中耳炎', '氧氟沙星滴耳液 tid×5天', '保持耳道干燥', 'D20260007', '2025-11-19 09:30:00');
INSERT INTO `medical_records` VALUES (82, 117, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2025-12-03 15:30:00');
INSERT INTO `medical_records` VALUES (83, 118, '痤疮', '阿达帕林凝胶外用 qd×14天', '注意面部清洁，清淡饮食', 'D20260008', '2026-03-24 09:30:00');
INSERT INTO `medical_records` VALUES (84, 119, '颈椎病', '颈复康颗粒5g tid×14天，康复训练每日1次', '避免长时间低头', 'D20260011', '2026-03-28 14:00:00');
INSERT INTO `medical_records` VALUES (85, 120, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2025-11-09 11:30:00');
INSERT INTO `medical_records` VALUES (86, 121, '过敏性鼻炎', '布地奈德鼻喷雾剂 bid×14天', '避免接触过敏原', 'D20260007', '2026-04-01 10:30:00');
INSERT INTO `medical_records` VALUES (87, 122, '小儿感冒', '小儿氨酚黄那敏颗粒1袋 tid×3天', '多喝水，注意保暖', 'D20260004', '2025-10-05 09:30:00');
INSERT INTO `medical_records` VALUES (88, 124, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意用眼卫生', 'D20260006', '2025-10-12 14:30:00');
INSERT INTO `medical_records` VALUES (89, 125, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2025-10-19 11:00:00');
INSERT INTO `medical_records` VALUES (90, 126, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓', 'D20260008', '2025-11-30 13:30:00');
INSERT INTO `medical_records` VALUES (91, 127, '牙周炎', '甲硝唑0.2g tid×5天', '保持口腔清洁', 'D20260009', '2025-10-26 15:30:00');
INSERT INTO `medical_records` VALUES (92, 128, '普通感冒', '酚麻美敏片1粒 tid×3天', '多喝水，注意休息', 'D20260013', '2025-12-21 08:30:00');
INSERT INTO `medical_records` VALUES (93, 130, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2026-01-11 15:30:00');
INSERT INTO `medical_records` VALUES (94, 131, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2025-11-02 09:00:00');
INSERT INTO `medical_records` VALUES (95, 132, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2025-12-26 09:00:00');
INSERT INTO `medical_records` VALUES (96, 133, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2025-11-09 11:30:00');
INSERT INTO `medical_records` VALUES (97, 134, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐饮食，监测血压', 'D20260015', '2025-11-16 15:00:00');
INSERT INTO `medical_records` VALUES (98, 135, '功能性便秘', '乳果糖口服液15ml qd×7天', '多喝水，增加膳食纤维', 'D20260010', '2025-11-23 09:30:00');
INSERT INTO `medical_records` VALUES (99, 137, '过敏性鼻炎', '氯雷他定10mg qd×7天', '避免接触过敏原', 'D20260007', '2026-01-05 14:30:00');
INSERT INTO `medical_records` VALUES (100, 138, '干眼症', '玻璃酸钠滴眼液 qid×14天', '减少用眼时间', 'D20260006', '2025-11-30 13:30:00');
INSERT INTO `medical_records` VALUES (101, 139, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2026-02-18 15:30:00');
INSERT INTO `medical_records` VALUES (102, 140, '感冒', '复方氨酚烷胺胶囊1粒 bid×3天', '多饮水，注意休息', 'D20260013', '2025-12-07 10:30:00');
INSERT INTO `medical_records` VALUES (103, 141, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓', 'D20260008', '2025-12-14 16:00:00');
INSERT INTO `medical_records` VALUES (104, 142, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2026-01-31 09:30:00');
INSERT INTO `medical_records` VALUES (105, 143, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2025-12-21 08:30:00');
INSERT INTO `medical_records` VALUES (106, 144, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2025-12-28 12:00:00');
INSERT INTO `medical_records` VALUES (107, 146, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2026-02-24 10:00:00');
INSERT INTO `medical_records` VALUES (108, 147, '急性胃肠炎', '蒙脱石散3g tid×3天', '清淡饮食，避免生冷', 'D20260014', '2026-01-11 10:00:00');
INSERT INTO `medical_records` VALUES (109, 149, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐饮食，监测血压', 'D20260001', '2026-02-28 16:30:00');
INSERT INTO `medical_records` VALUES (110, 150, '普通感冒', '酚麻美敏片1粒 tid×3天', '多喝水，注意休息', 'D20260013', '2026-01-25 10:30:00');
INSERT INTO `medical_records` VALUES (111, 152, '牙周炎', '甲硝唑0.2g tid×5天', '保持口腔清洁', 'D20260009', '2026-03-12 09:00:00');
INSERT INTO `medical_records` VALUES (112, 153, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2026-02-01 14:00:00');
INSERT INTO `medical_records` VALUES (113, 154, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2026-02-08 08:30:00');
INSERT INTO `medical_records` VALUES (114, 156, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2026-03-22 14:30:00');
INSERT INTO `medical_records` VALUES (115, 157, '过敏性鼻炎', '氯雷他定10mg qd×7天', '避免接触过敏原', 'D20260008', '2026-02-15 15:00:00');
INSERT INTO `medical_records` VALUES (116, 159, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓', 'D20260008', '2025-10-08 09:30:00');
INSERT INTO `medical_records` VALUES (117, 160, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2026-02-22 09:30:00');
INSERT INTO `medical_records` VALUES (118, 162, '急性胃肠炎', '蒙脱石散3g tid×3天', '清淡饮食，避免生冷', 'D20260014', '2025-12-14 09:30:00');
INSERT INTO `medical_records` VALUES (119, 164, '普通感冒', '复方氨酚烷胺胶囊1粒 bid×3天', '多饮水，注意休息', 'D20260013', '2025-10-08 09:30:00');
INSERT INTO `medical_records` VALUES (120, 165, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2025-11-23 09:30:00');
INSERT INTO `medical_records` VALUES (121, 167, '中耳炎', '氧氟沙星滴耳液 tid×5天', '保持耳道干燥', 'D20260007', '2025-10-22 15:00:00');
INSERT INTO `medical_records` VALUES (122, 168, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2025-11-05 11:30:00');
INSERT INTO `medical_records` VALUES (123, 170, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2025-11-19 09:30:00');
INSERT INTO `medical_records` VALUES (124, 171, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2025-12-03 15:30:00');
INSERT INTO `medical_records` VALUES (125, 172, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐饮食，监测血压', 'D20260015', '2026-01-14 11:00:00');
INSERT INTO `medical_records` VALUES (126, 174, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2026-01-28 15:30:00');
INSERT INTO `medical_records` VALUES (127, 177, '过敏性鼻炎', '氯雷他定10mg qd×7天', '避免接触过敏原', 'D20260008', '2026-02-25 11:00:00');
INSERT INTO `medical_records` VALUES (128, 179, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2026-02-22 09:30:00');
INSERT INTO `medical_records` VALUES (129, 181, '中耳炎', '氧氟沙星滴耳液 tid×5天', '保持耳道干燥', 'D20260007', '2026-02-08 09:30:00');
INSERT INTO `medical_records` VALUES (130, 183, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓', 'D20260008', '2026-03-22 14:00:00');
INSERT INTO `medical_records` VALUES (131, 184, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2026-03-04 10:00:00');
INSERT INTO `medical_records` VALUES (132, 185, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2026-03-16 11:00:00');
INSERT INTO `medical_records` VALUES (133, 186, '急性胃肠炎', '蒙脱石散3g tid×3天', '清淡饮食，避免生冷', 'D20260014', '2026-03-08 14:30:00');
INSERT INTO `medical_records` VALUES (134, 187, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2026-03-28 10:00:00');
INSERT INTO `medical_records` VALUES (135, 188, '普通感冒', '酚麻美敏片1粒 tid×3天', '多喝水，注意休息', 'D20260013', '2026-03-25 09:00:00');
INSERT INTO `medical_records` VALUES (136, 189, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2026-03-04 10:00:00');
INSERT INTO `medical_records` VALUES (137, 190, '颈椎病', '颈复康颗粒5g tid×14天，康复训练每日1次', '避免长时间低头', 'D20260011', '2026-03-18 15:30:00');
INSERT INTO `medical_records` VALUES (138, 191, '高血压', '硝苯地平缓释片30mg qd×30天', '低盐饮食，监测血压', 'D20260015', '2026-03-08 11:00:00');
INSERT INTO `medical_records` VALUES (139, 192, '急性咽炎', '蒲地蓝消炎口服液10ml tid×3天', '多喝水，少说话', 'D20260007', '2026-03-01 11:30:00');
INSERT INTO `medical_records` VALUES (140, 193, '牙周炎', '甲硝唑0.2g tid×5天', '保持口腔清洁', 'D20260009', '2026-02-24 09:30:00');
INSERT INTO `medical_records` VALUES (141, 194, '过敏性鼻炎', '布地奈德鼻喷雾剂 bid×14天', '避免接触过敏原', 'D20260008', '2026-03-15 10:30:00');
INSERT INTO `medical_records` VALUES (142, 195, '湿疹', '糠酸莫米松乳膏外用 qd×7天', '避免搔抓', 'D20260008', '2026-03-29 14:00:00');
INSERT INTO `medical_records` VALUES (143, 196, '上呼吸道感染', '阿莫西林0.5g tid×3天', '多饮水，注意休息', 'D20260001', '2026-03-12 14:00:00');
INSERT INTO `medical_records` VALUES (144, 197, '急性胃肠炎', '蒙脱石散3g tid×3天', '清淡饮食，避免生冷', 'D20260014', '2026-03-20 15:30:00');
INSERT INTO `medical_records` VALUES (145, 198, '偏头痛', '布洛芬0.2g 必要时服用', '规律作息，避免诱因', 'D20260012', '2026-03-05 08:30:00');
INSERT INTO `medical_records` VALUES (146, 199, '结膜炎', '左氧氟沙星滴眼液 qid×5天', '注意眼部卫生', 'D20260006', '2026-03-22 10:00:00');
INSERT INTO `medical_records` VALUES (147, 200, '过敏性皮炎', '氯雷他定10mg qd×5天', '避免接触过敏源', 'D20260008', '2026-03-28 10:00:00');

-- ----------------------------
-- Table structure for medicines
-- ----------------------------
DROP TABLE IF EXISTS `medicines`;
CREATE TABLE `medicines`  (
  `medicines_id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `specification` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `stock` int NULL DEFAULT 0,
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`medicines_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medicines
-- ----------------------------
INSERT INTO `medicines` VALUES (1, '复方氨酚烷胺片', '12片/盒', 400, '盒');
INSERT INTO `medicines` VALUES (2, '盐酸氨溴索口服溶液', '100ml/瓶', 320, '瓶');
INSERT INTO `medicines` VALUES (3, '孟鲁司特钠咀嚼片', '4mg*5片', 260, '盒');
INSERT INTO `medicines` VALUES (4, '布地奈德鼻喷雾剂', '64μg*120喷', 180, '瓶');
INSERT INTO `medicines` VALUES (5, '盐酸左西替利嗪片', '5mg*7片', 300, '盒');
INSERT INTO `medicines` VALUES (6, '枸橼酸莫沙必利片', '5mg*24片', 220, '盒');
INSERT INTO `medicines` VALUES (7, '多潘立酮片', '10mg*30片', 350, '盒');
INSERT INTO `medicines` VALUES (8, '铝碳酸镁咀嚼片', '0.5g*20片', 290, '盒');
INSERT INTO `medicines` VALUES (9, '盐酸二甲双胍缓释片', '0.5g*30片', 210, '盒');
INSERT INTO `medicines` VALUES (10, '格列美脲片', '2mg*15片', 160, '盒');
INSERT INTO `medicines` VALUES (11, '辛伐他汀片', '20mg*14片', 190, '盒');
INSERT INTO `medicines` VALUES (12, '阿托伐他汀钙片', '20mg*7片', 170, '盒');
INSERT INTO `medicines` VALUES (13, '硫酸氢氯吡格雷片', '75mg*7片', 130, '盒');
INSERT INTO `medicines` VALUES (14, '单硝酸异山梨酯片', '20mg*48片', 150, '盒');
INSERT INTO `medicines` VALUES (15, '美托洛尔片', '25mg*20片', 240, '盒');
INSERT INTO `medicines` VALUES (16, '厄贝沙坦片', '75mg*12片', 200, '盒');
INSERT INTO `medicines` VALUES (17, '缬沙坦胶囊', '80mg*7粒', 180, '盒');
INSERT INTO `medicines` VALUES (18, '苯磺酸氨氯地平片', '5mg*14片', 230, '盒');
INSERT INTO `medicines` VALUES (19, '非洛地平缓释片', '5mg*10片', 140, '盒');
INSERT INTO `medicines` VALUES (20, '甲钴胺片', '0.5mg*20片', 310, '盒');
INSERT INTO `medicines` VALUES (21, '维生素B12片', '25μg*100片', 380, '瓶');
INSERT INTO `medicines` VALUES (22, '葡萄糖酸钙口服液', '10ml*10支', 270, '盒');
INSERT INTO `medicines` VALUES (23, '碳酸钙D3咀嚼片', '60片/瓶', 330, '瓶');
INSERT INTO `medicines` VALUES (24, '硫酸亚铁片', '0.3g*60片', 250, '瓶');
INSERT INTO `medicines` VALUES (25, '琥珀酸亚铁片', '0.1g*20片', 200, '盒');
INSERT INTO `medicines` VALUES (26, '叶酸亚铁片', '60片/瓶', 190, '瓶');
INSERT INTO `medicines` VALUES (27, '乳果糖口服溶液', '15ml*6袋', 340, '盒');
INSERT INTO `medicines` VALUES (28, '聚乙二醇4000散', '10g*10袋', 220, '盒');
INSERT INTO `medicines` VALUES (29, '盐酸小檗碱片', '0.1g*24片', 360, '盒');
INSERT INTO `medicines` VALUES (30, '诺氟沙星胶囊', '0.1g*24粒', 280, '盒');
INSERT INTO `medicines` VALUES (31, '阿奇霉素分散片', '0.25g*6片', 170, '盒');
INSERT INTO `medicines` VALUES (32, '罗红霉素胶囊', '0.15g*12粒', 210, '盒');
INSERT INTO `medicines` VALUES (33, '甲硝唑片', '0.2g*21片', 390, '瓶');
INSERT INTO `medicines` VALUES (34, '克霉唑栓', '0.15g*10枚', 260, '盒');
INSERT INTO `medicines` VALUES (35, '硝酸咪康唑栓', '7枚/盒', 240, '盒');
INSERT INTO `medicines` VALUES (36, '甲硝唑氯己定洗剂', '300ml/瓶', 150, '瓶');
INSERT INTO `medicines` VALUES (37, '重组人干扰素α2b凝胶', '10g/支', 120, '支');
INSERT INTO `medicines` VALUES (38, '炉甘石洗剂', '100ml/瓶', 420, '瓶');
INSERT INTO `medicines` VALUES (39, '糠酸莫米松乳膏', '15g/支', 310, '支');
INSERT INTO `medicines` VALUES (40, '盐酸特比萘芬乳膏', '10g/支', 290, '支');
INSERT INTO `medicines` VALUES (41, '莫匹罗星软膏', '5g/支', 370, '支');
INSERT INTO `medicines` VALUES (42, '积雪苷霜软膏', '14g/支', 230, '支');
INSERT INTO `medicines` VALUES (43, '尿素维E乳膏', '20g/支', 350, '支');
INSERT INTO `medicines` VALUES (44, '复方醋酸地塞米松乳膏', '20g/支', 300, '支');
INSERT INTO `medicines` VALUES (45, '氧氟沙星滴眼液', '8ml/支', 410, '支');
INSERT INTO `medicines` VALUES (46, '氯霉素滴眼液', '10ml/支', 380, '支');
INSERT INTO `medicines` VALUES (47, '珍珠明目滴眼液', '15ml/支', 270, '支');
INSERT INTO `medicines` VALUES (48, '盐酸萘甲唑啉滴鼻液', '8ml/支', 250, '支');
INSERT INTO `medicines` VALUES (49, '复方硼砂含漱液', '200ml/瓶', 190, '瓶');
INSERT INTO `medicines` VALUES (50, '丁硼乳膏', '36g/支', 220, '支');
INSERT INTO `medicines` VALUES (51, '阿莫西林胶囊', '0.25g*24粒', 500, '盒');
INSERT INTO `medicines` VALUES (52, '布洛芬缓释片', '0.3g*20片', 300, '盒');
INSERT INTO `medicines` VALUES (53, '连花清瘟胶囊', '0.35g*36粒', 450, '盒');
INSERT INTO `medicines` VALUES (54, '维生素C片', '100mg*100片', 800, '瓶');
INSERT INTO `medicines` VALUES (55, '蒙脱石散', '3g*10袋', 250, '盒');
INSERT INTO `medicines` VALUES (56, '创可贴', '防水型', 1000, '盒');
INSERT INTO `medicines` VALUES (57, '酒精棉片', '100片装', 1500, '盒');
INSERT INTO `medicines` VALUES (58, '碘伏消毒液', '100ml', 600, '瓶');
INSERT INTO `medicines` VALUES (59, '云南白药喷雾', '60g', 400, '瓶');
INSERT INTO `medicines` VALUES (60, '红霉素软膏', '10g', 700, '支');
INSERT INTO `medicines` VALUES (61, '氯雷他定片', '10mg*6片', 350, '盒');
INSERT INTO `medicines` VALUES (62, '头孢克肟胶囊', '0.1g*12粒', 280, '盒');
INSERT INTO `medicines` VALUES (63, '奥美拉唑肠溶胶囊', '20mg*14粒', 320, '盒');
INSERT INTO `medicines` VALUES (64, '硝苯地平控释片', '30mg*7片', 240, '盒');
INSERT INTO `medicines` VALUES (65, '二甲双胍片', '0.5g*20片', 380, '盒');
INSERT INTO `medicines` VALUES (66, '阿司匹林肠溶片', '100mg*30片', 420, '盒');
INSERT INTO `medicines` VALUES (67, '开塞露', '20ml', 800, '支');
INSERT INTO `medicines` VALUES (68, '冰袋', '可重复使用', 400, '个');
INSERT INTO `medicines` VALUES (69, '热水袋', '橡胶', 350, '个');
INSERT INTO `medicines` VALUES (70, '酒精', '75% 500ml', 350, '瓶');
INSERT INTO `medicines` VALUES (71, '碘酊', '2% 100ml', 300, '瓶');
INSERT INTO `medicines` VALUES (72, '双氧水', '3% 100ml', 280, '瓶');
INSERT INTO `medicines` VALUES (73, '生理盐水', '0.9% 500ml', 450, '瓶');
INSERT INTO `medicines` VALUES (74, '葡萄糖注射液', '5% 250ml', 150, '瓶');
INSERT INTO `medicines` VALUES (75, '氯化钠注射液', '0.9% 250ml', 180, '瓶');
INSERT INTO `medicines` VALUES (76, '注射用水', '5ml', 1200, '支');
INSERT INTO `medicines` VALUES (77, '棉签', '200支装', 2500, '包');
INSERT INTO `medicines` VALUES (78, '眼药水', '人工泪液', 600, '支');
INSERT INTO `medicines` VALUES (79, '滴耳液', '氧氟沙星', 400, '支');
INSERT INTO `medicines` VALUES (80, '滴鼻液', '生理海水', 450, '支');
INSERT INTO `medicines` VALUES (81, '润喉片', '西瓜霜', 800, '盒');
INSERT INTO `medicines` VALUES (82, '口腔溃疡贴', '10片装', 500, '盒');
INSERT INTO `medicines` VALUES (83, '洗眼液', '250ml', 300, '瓶');
INSERT INTO `medicines` VALUES (84, '隐形眼镜护理液', '355ml', 350, '瓶');
INSERT INTO `medicines` VALUES (85, '早孕试纸', '5条装', 800, '盒');
INSERT INTO `medicines` VALUES (86, '排卵试纸', '10条装', 700, '盒');
INSERT INTO `medicines` VALUES (87, '妊娠纹霜', '200g', 250, '支');
INSERT INTO `medicines` VALUES (88, '婴儿护臀膏', '50g', 300, '支');
INSERT INTO `medicines` VALUES (89, '退热贴', '6片装', 300, '盒');
INSERT INTO `medicines` VALUES (90, '益生菌', '30袋', 200, '盒');
INSERT INTO `medicines` VALUES (91, '钙片', '600mg*100片', 350, '瓶');
INSERT INTO `medicines` VALUES (92, '维生素D', '1000IU*60粒', 280, '瓶');
INSERT INTO `medicines` VALUES (93, '鱼油', '1000mg*120粒', 180, '瓶');
INSERT INTO `medicines` VALUES (94, '蛋白粉', '500g', 150, '罐');
INSERT INTO `medicines` VALUES (95, '葡萄糖酸锌口服液', '10ml*12支', 250, '盒');
INSERT INTO `medicines` VALUES (96, '叶酸片', '0.4mg*31片', 300, '盒');
INSERT INTO `medicines` VALUES (97, '复合维生素', '60片', 400, '瓶');
INSERT INTO `medicines` VALUES (98, '褪黑素', '3mg*60片', 200, '瓶');
INSERT INTO `medicines` VALUES (99, '安神补脑液', '10ml*10支', 180, '盒');
INSERT INTO `medicines` VALUES (100, '六味地黄丸', '200丸', 220, '瓶');
INSERT INTO `medicines` VALUES (101, '板蓝根颗粒', '10g*20袋', 350, '盒');
INSERT INTO `medicines` VALUES (102, '感冒清热颗粒', '12g*10袋', 300, '盒');
INSERT INTO `medicines` VALUES (103, '藿香正气水', '10ml*10支', 280, '盒');
INSERT INTO `medicines` VALUES (104, '川贝枇杷膏', '150ml', 250, '瓶');
INSERT INTO `medicines` VALUES (105, '止咳糖浆', '120ml', 300, '瓶');
INSERT INTO `medicines` VALUES (106, '急支糖浆', '100ml', 280, '瓶');
INSERT INTO `medicines` VALUES (107, '健胃消食片', '0.8g*32片', 400, '盒');
INSERT INTO `medicines` VALUES (108, '大山楂丸', '9g*10丸', 350, '盒');
INSERT INTO `medicines` VALUES (109, '开胸顺气丸', '6g*10袋', 200, '盒');
INSERT INTO `medicines` VALUES (110, '保和丸', '9g*10丸', 220, '盒');
INSERT INTO `medicines` VALUES (111, '逍遥丸', '200丸', 180, '瓶');
INSERT INTO `medicines` VALUES (112, '乌鸡白凤丸', '9g*10丸', 150, '盒');
INSERT INTO `medicines` VALUES (113, '益母草颗粒', '15g*10袋', 180, '盒');
INSERT INTO `medicines` VALUES (114, '妇科千金片', '0.32g*108片', 120, '盒');
INSERT INTO `medicines` VALUES (115, '洁尔阴洗液', '220ml', 150, '瓶');
INSERT INTO `medicines` VALUES (116, '达克宁乳膏', '15g', 250, '支');
INSERT INTO `medicines` VALUES (117, '复方丹参滴丸', '27mg*180粒', 280, '盒');
INSERT INTO `medicines` VALUES (118, '速效救心丸', '40mg*60粒', 350, '盒');
INSERT INTO `medicines` VALUES (119, '硝酸甘油片', '0.5mg*50片', 200, '瓶');
INSERT INTO `medicines` VALUES (120, '华法林钠片', '2.5mg*60片', 180, '盒');
INSERT INTO `medicines` VALUES (121, '氯沙坦钾片', '50mg*7片', 220, '盒');
INSERT INTO `medicines` VALUES (122, '卡托普利片', '25mg*100片', 160, '瓶');
INSERT INTO `medicines` VALUES (123, '氢氯噻嗪片', '25mg*100片', 120, '瓶');
INSERT INTO `medicines` VALUES (124, '螺内酯片', '20mg*100片', 150, '瓶');
INSERT INTO `medicines` VALUES (125, '呋塞米片', '20mg*100片', 140, '瓶');
INSERT INTO `medicines` VALUES (126, '氨茶碱片', '0.1g*100片', 130, '瓶');
INSERT INTO `medicines` VALUES (127, '沙丁胺醇气雾剂', '100μg*200喷', 280, '瓶');
INSERT INTO `medicines` VALUES (128, '布地奈德福莫特罗粉吸入剂', '160μg*60吸', 450, '支');
INSERT INTO `medicines` VALUES (129, '噻托溴铵粉雾剂', '18μg*30粒', 380, '盒');
INSERT INTO `medicines` VALUES (130, '氨溴特罗口口溶液', '100ml', 250, '瓶');
INSERT INTO `medicines` VALUES (131, '羧甲司坦片', '0.25g*24片', 180, '盒');
INSERT INTO `medicines` VALUES (132, '乙酰半胱氨酸颗粒', '0.2g*10袋', 200, '盒');
INSERT INTO `medicines` VALUES (133, '复方甘草口服液', '100ml', 150, '瓶');
INSERT INTO `medicines` VALUES (134, '右美沙芬片', '15mg*12片', 160, '盒');
INSERT INTO `medicines` VALUES (135, '喷托维林片', '25mg*100片', 140, '瓶');
INSERT INTO `medicines` VALUES (136, '氯苯那敏片', '4mg*100片', 120, '瓶');
INSERT INTO `medicines` VALUES (137, '赛庚啶片', '2mg*100片', 130, '瓶');
INSERT INTO `medicines` VALUES (138, '酮替芬片', '1mg*60片', 150, '瓶');
INSERT INTO `medicines` VALUES (139, '色甘酸钠滴眼液', '8ml', 180, '支');
INSERT INTO `medicines` VALUES (140, '普拉洛芬滴眼液', '5ml', 220, '支');
INSERT INTO `medicines` VALUES (141, '妥布霉素滴眼液', '5ml', 250, '支');
INSERT INTO `medicines` VALUES (142, '阿昔洛韦滴眼液', '8ml', 200, '支');
INSERT INTO `medicines` VALUES (143, '更昔洛韦眼用凝胶', '5g', 280, '支');
INSERT INTO `medicines` VALUES (144, '环孢素滴眼液', '0.5ml*30支', 380, '盒');
INSERT INTO `medicines` VALUES (145, '他克莫司软膏', '0.03% 10g', 350, '支');
INSERT INTO `medicines` VALUES (146, '吡美莫司乳膏', '1% 15g', 320, '支');
INSERT INTO `medicines` VALUES (147, '维A酸乳膏', '0.025% 15g', 180, '支');
INSERT INTO `medicines` VALUES (148, '过氧苯甲酰凝胶', '5% 15g', 200, '支');
INSERT INTO `medicines` VALUES (149, '壬二酸乳膏', '15% 15g', 220, '支');
INSERT INTO `medicines` VALUES (150, '水杨酸软膏', '5% 20g', 150, '支');
INSERT INTO `medicines` VALUES (151, '氧化锌软膏', '15% 20g', 130, '支');
INSERT INTO `medicines` VALUES (152, '鱼石脂软膏', '10% 20g', 140, '支');
INSERT INTO `medicines` VALUES (153, '硼酸软膏', '5% 20g', 120, '支');
INSERT INTO `medicines` VALUES (154, '硫软膏', '10% 20g', 110, '支');
INSERT INTO `medicines` VALUES (155, '克罗米通乳膏', '10% 20g', 160, '支');
INSERT INTO `medicines` VALUES (156, '林旦乳膏', '1% 20g', 100, '支');
INSERT INTO `medicines` VALUES (157, '苯甲酸苄酯乳膏', '10% 20g', 130, '支');
INSERT INTO `medicines` VALUES (158, '氯菊酯乳膏', '5% 20g', 140, '支');
INSERT INTO `medicines` VALUES (159, '丁香罗勒油乳膏', '20g', 120, '支');
INSERT INTO `medicines` VALUES (160, '复方樟脑乳膏', '20g', 110, '支');

-- ----------------------------
-- Table structure for notifications
-- ----------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications`  (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_read` tinyint(1) NULL DEFAULT 0,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_user_type`(`user_id` ASC, `type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 602 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notifications
-- ----------------------------
INSERT INTO `notifications` VALUES (1, 'S20260001', '预约成功通知', '您已成功预约9月3日内科门诊，就诊时间09:00，请提前10分钟签到', 1, 'appointment', '2025-08-28 10:00:00');
INSERT INTO `notifications` VALUES (2, 'S20260001', '取药提醒', '您已成功开具处方，请到药房取药', 1, 'medical', '2025-09-03 10:30:00');
INSERT INTO `notifications` VALUES (3, 'S20260001', '预约取消通知', '您2026年1月20日的预约已成功取消', 1, 'appointment', '2026-01-15 14:20:00');
INSERT INTO `notifications` VALUES (4, 'S20260001', '药品到货通知', '您预约的阿莫西林已到货，请及时领取', 1, 'medical', '2025-09-10 09:00:00');
INSERT INTO `notifications` VALUES (5, 'S20260001', '疫苗提醒', '破伤风疫苗接种提醒', 0, 'medical', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (6, 'S20260002', '预约成功通知', '您已成功预约9月10日皮肤科门诊，就诊时间10:30', 1, 'appointment', '2025-09-05 11:00:00');
INSERT INTO `notifications` VALUES (7, 'S20260002', '体检报告通知', '您的体检报告已生成，请及时查看', 1, 'medical', '2025-12-05 10:00:00');
INSERT INTO `notifications` VALUES (8, 'S20260002', '健康科普', '秋季养生小贴士', 1, 'system', '2025-09-15 08:00:00');
INSERT INTO `notifications` VALUES (9, 'S20260002', '系统通知', '校医院国庆假期门诊安排', 1, 'system', '2025-09-28 10:00:00');
INSERT INTO `notifications` VALUES (10, 'S20260003', '预约成功通知', '您已成功预约9月18日消化内科门诊，就诊时间14:00', 1, 'appointment', '2025-09-13 13:00:00');
INSERT INTO `notifications` VALUES (11, 'S20260003', '药品到货通知', '您预约的奥美拉唑已到货，请及时领取', 0, 'medical', '2025-09-20 09:00:00');
INSERT INTO `notifications` VALUES (12, 'S20260003', '系统通知', '校医院国庆假期门诊安排', 1, 'system', '2025-09-28 10:00:00');
INSERT INTO `notifications` VALUES (13, 'S20260004', '预约成功通知', '您已成功预约9月22日骨科门诊，就诊时间11:00', 1, 'appointment', '2025-09-17 08:00:00');
INSERT INTO `notifications` VALUES (14, 'S20260004', '复诊提醒', '您上次就诊已满7天，如需复诊请及时预约', 0, 'medical', '2025-09-29 08:00:00');
INSERT INTO `notifications` VALUES (15, 'S20260004', '系统维护通知', '系统将于今晚23:00-01:00进行维护，请提前保存数据', 1, 'system', '2025-12-30 16:00:00');
INSERT INTO `notifications` VALUES (16, 'S20260004', '疫苗提醒', '乙肝疫苗第二针接种提醒', 0, 'medical', '2025-10-01 09:00:00');
INSERT INTO `notifications` VALUES (17, 'S20260005', '预约成功通知', '您已成功预约10月8日儿科门诊，就诊时间09:30', 1, 'appointment', '2025-10-03 09:00:00');
INSERT INTO `notifications` VALUES (18, 'S20260005', '缴费提醒', '您有未支付的挂号费15元，请及时缴纳', 1, 'system', '2025-10-08 11:00:00');
INSERT INTO `notifications` VALUES (19, 'S20260005', '健康讲座通知', '本周五下午举办儿童健康讲座，欢迎参加', 0, 'system', '2025-10-20 10:00:00');
INSERT INTO `notifications` VALUES (20, 'S20260005', '预约取消通知', '您10月20日的预约已成功取消', 1, 'appointment', '2025-10-15 10:00:00');
INSERT INTO `notifications` VALUES (21, 'S20260006', '预约成功通知', '您已成功预约10月15日耳鼻喉科门诊，就诊时间15:00', 1, 'appointment', '2025-10-10 10:00:00');
INSERT INTO `notifications` VALUES (22, 'S20260006', '处方过期提醒', '您的处方将于3天后过期，请及时取药', 1, 'medical', '2025-10-18 08:00:00');
INSERT INTO `notifications` VALUES (23, 'S20260006', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2025-10-20 11:00:00');
INSERT INTO `notifications` VALUES (24, 'S20260007', '预约成功通知', '您已成功预约10月20日中医科门诊，就诊时间08:30', 1, 'appointment', '2025-10-15 08:00:00');
INSERT INTO `notifications` VALUES (25, 'S20260007', '中药取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2025-10-20 10:00:00');
INSERT INTO `notifications` VALUES (26, 'S20260007', '健康讲座通知', '心理健康讲座通知', 0, 'system', '2025-10-25 09:00:00');
INSERT INTO `notifications` VALUES (27, 'S20260008', '预约成功通知', '您已成功预约10月28日骨科门诊，就诊时间09:00', 1, 'appointment', '2025-10-23 14:00:00');
INSERT INTO `notifications` VALUES (28, 'S20260008', '疫苗提醒', '流感疫苗已到货，请有需要的师生预约接种', 0, 'medical', '2025-11-01 09:00:00');
INSERT INTO `notifications` VALUES (29, 'S20260008', '缴费成功通知', '您已成功支付药品费35元', 1, 'system', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (30, 'S20260009', '预约成功通知', '您已成功预约9月3日急诊科门诊，就诊时间08:30', 1, 'appointment', '2025-08-29 09:00:00');
INSERT INTO `notifications` VALUES (31, 'S20260009', '预约成功通知', '您已成功预约12月22日妇产科门诊，就诊时间13:30', 1, 'appointment', '2025-12-17 09:30:00');
INSERT INTO `notifications` VALUES (32, 'S20260009', '健康科普', '冬季流感高发期，请注意预防，勤洗手戴口罩', 1, 'system', '2025-12-01 08:00:00');
INSERT INTO `notifications` VALUES (33, 'S20260009', '体检报告通知', '您的血常规报告已出', 1, 'medical', '2025-11-05 14:00:00');
INSERT INTO `notifications` VALUES (34, 'S20260010', '预约成功通知', '您已成功预约11月10日外科门诊，就诊时间14:00', 1, 'appointment', '2025-11-05 10:00:00');
INSERT INTO `notifications` VALUES (35, 'S20260010', '检查报告通知', '您的血常规报告已出，请查看详情', 1, 'medical', '2025-11-10 15:00:00');
INSERT INTO `notifications` VALUES (36, 'S20260010', '药品缺货通知', '您开具的布洛芬暂时缺货', 1, 'medical', '2025-11-10 09:00:00');
INSERT INTO `notifications` VALUES (37, 'S20260011', '预约成功通知', '您已成功预约11月20日五官科门诊，就诊时间09:30', 1, 'appointment', '2025-11-15 08:00:00');
INSERT INTO `notifications` VALUES (38, 'S20260011', '药品缺货通知', '您开具的阿莫西林暂时缺货，预计3天后到', 1, 'medical', '2025-11-20 10:00:00');
INSERT INTO `notifications` VALUES (39, 'S20260011', '复诊提醒', '您上次就诊已满7天，建议复诊', 0, 'medical', '2025-11-15 08:00:00');
INSERT INTO `notifications` VALUES (40, 'S20260012', '预约成功通知', '您已成功预约11月25日儿科门诊，就诊时间15:00', 1, 'appointment', '2025-11-20 11:00:00');
INSERT INTO `notifications` VALUES (41, 'S20260012', '系统通知', '校医院APP新版本已发布，请及时更新', 1, 'system', '2025-12-01 10:00:00');
INSERT INTO `notifications` VALUES (42, 'S20260012', '预约成功通知', '您已成功预约1月12日儿科门诊，就诊时间08:30', 1, 'appointment', '2026-01-07 09:00:00');
INSERT INTO `notifications` VALUES (43, 'S20260012', '系统通知', '校医院冬季门诊时间调整', 1, 'system', '2025-11-20 10:00:00');
INSERT INTO `notifications` VALUES (44, 'S20260013', '预约成功通知', '您已成功预约12月1日内科门诊，就诊时间10:00', 1, 'appointment', '2025-11-26 08:00:00');
INSERT INTO `notifications` VALUES (45, 'S20260013', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2025-12-01 11:00:00');
INSERT INTO `notifications` VALUES (46, 'S20260013', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2025-11-25 11:00:00');
INSERT INTO `notifications` VALUES (47, 'S20260014', '预约成功通知', '您已成功预约12月8日皮肤科门诊，就诊时间11:00', 1, 'appointment', '2025-12-03 13:00:00');
INSERT INTO `notifications` VALUES (48, 'S20260014', '药品到货通知', '您预约的氯雷他定已到货', 1, 'medical', '2025-12-10 14:00:00');
INSERT INTO `notifications` VALUES (49, 'S20260014', '健康科普', '冬季护肤小常识', 1, 'system', '2025-12-01 08:00:00');
INSERT INTO `notifications` VALUES (50, 'S20260015', '预约成功通知', '您已成功预约12月15日妇产科门诊，就诊时间14:30', 1, 'appointment', '2025-12-10 08:30:00');
INSERT INTO `notifications` VALUES (51, 'S20260015', '体检预约提醒', '您已预约12月20日体检，请空腹前往', 1, 'medical', '2025-12-15 08:00:00');
INSERT INTO `notifications` VALUES (52, 'S20260015', '预约成功通知', '您已成功预约12月20日体检', 1, 'appointment', '2025-12-10 09:00:00');
INSERT INTO `notifications` VALUES (53, 'S20260016', '预约成功通知', '您已成功预约12月20日外科门诊，就诊时间09:00', 1, 'appointment', '2025-12-15 10:00:00');
INSERT INTO `notifications` VALUES (54, 'S20260016', '系统维护通知', '系统将于明日凌晨01:00-03:00维护', 1, 'system', '2025-12-19 16:00:00');
INSERT INTO `notifications` VALUES (55, 'S20260016', '疫苗提醒', '流感疫苗第二针接种提醒', 0, 'medical', '2025-12-15 10:00:00');
INSERT INTO `notifications` VALUES (56, 'S20260017', '预约成功通知', '您已成功预约1月5日妇产科门诊，就诊时间10:30', 1, 'appointment', '2025-12-31 08:00:00');
INSERT INTO `notifications` VALUES (57, 'S20260017', '预约取消通知', '您2026年2月28日的预约已成功取消', 1, 'appointment', '2026-02-23 15:30:00');
INSERT INTO `notifications` VALUES (58, 'S20260017', '系统维护通知', '系统将于12月25日02:00-04:00维护', 1, 'system', '2025-12-24 16:00:00');
INSERT INTO `notifications` VALUES (59, 'S20260018', '预约成功通知', '您已成功预约1月10日消化内科门诊，就诊时间14:00', 1, 'appointment', '2026-01-05 09:00:00');
INSERT INTO `notifications` VALUES (60, 'S20260018', '健康讲座通知', '下周三举办高血压防治健康讲座', 0, 'system', '2026-01-20 10:00:00');
INSERT INTO `notifications` VALUES (61, 'S20260018', '处方过期提醒', '您的处方将于明天过期', 1, 'medical', '2025-12-28 08:00:00');
INSERT INTO `notifications` VALUES (62, 'S20260019', '预约成功通知', '您已成功预约1月15日儿科门诊，就诊时间08:30', 1, 'appointment', '2026-01-10 11:00:00');
INSERT INTO `notifications` VALUES (63, 'S20260019', '疫苗提醒', 'HPV疫苗第二针接种时间提醒', 0, 'medical', '2026-01-20 09:00:00');
INSERT INTO `notifications` VALUES (64, 'S20260019', '缴费提醒', '您有未支付的检查费用', 0, 'system', '2026-01-05 09:00:00');
INSERT INTO `notifications` VALUES (65, 'S20260020', '预约成功通知', '您已成功预约1月22日儿科门诊，就诊时间11:00', 1, 'appointment', '2026-01-17 14:00:00');
INSERT INTO `notifications` VALUES (66, 'S20260020', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2026-01-22 12:00:00');
INSERT INTO `notifications` VALUES (67, 'S20260020', '系统通知', '校医院开通夜间门诊（17:00-20:00）', 1, 'system', '2026-02-01 09:00:00');
INSERT INTO `notifications` VALUES (68, 'S20260020', '药品到货通知', '您预约的头孢克肟已到货', 1, 'medical', '2026-01-10 10:00:00');
INSERT INTO `notifications` VALUES (69, 'S20260021', '预约成功通知', '您已成功预约2月1日皮肤科门诊，就诊时间14:30', 1, 'appointment', '2026-01-27 09:00:00');
INSERT INTO `notifications` VALUES (70, 'S20260021', '预约取消通知', '您2026年3月12日的预约已取消', 1, 'appointment', '2026-03-07 15:00:00');
INSERT INTO `notifications` VALUES (71, 'S20260021', '健康讲座通知', '寒假健康安全讲座', 0, 'system', '2026-01-15 09:00:00');
INSERT INTO `notifications` VALUES (72, 'S20260022', '预约成功通知', '您已成功预约2月12日外科门诊，就诊时间10:00', 1, 'appointment', '2026-02-07 10:30:00');
INSERT INTO `notifications` VALUES (73, 'S20260022', '健康科普', '春季过敏高发期，注意防护，佩戴口罩', 0, 'system', '2026-03-01 08:00:00');
INSERT INTO `notifications` VALUES (74, 'S20260022', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2026-01-20 11:00:00');
INSERT INTO `notifications` VALUES (75, 'S20260023', '预约成功通知', '您已成功预约2月18日急诊科门诊，就诊时间15:00', 1, 'appointment', '2026-02-13 11:00:00');
INSERT INTO `notifications` VALUES (76, 'S20260023', '药品到货通知', '您预约的头孢克肟已到货', 1, 'medical', '2026-02-20 10:00:00');
INSERT INTO `notifications` VALUES (77, 'S20260023', '系统通知', '校医院春节假期停诊通知', 1, 'system', '2026-01-25 10:00:00');
INSERT INTO `notifications` VALUES (78, 'S20260024', '预约成功通知', '您已成功预约2月22日妇产科门诊，就诊时间09:00', 1, 'appointment', '2026-02-17 09:00:00');
INSERT INTO `notifications` VALUES (79, 'S20260024', '复诊提醒', '您上次就诊已满14天，建议复诊', 0, 'medical', '2026-03-08 08:00:00');
INSERT INTO `notifications` VALUES (80, 'S20260024', '体检报告通知', '您的肝功能报告已生成', 1, 'medical', '2026-02-01 14:00:00');
INSERT INTO `notifications` VALUES (81, 'S20260025', '预约成功通知', '您已成功预约2月25日外科门诊，就诊时间10:30', 1, 'appointment', '2026-02-20 13:00:00');
INSERT INTO `notifications` VALUES (82, 'S20260025', '缴费提醒', '您有未支付的检查费用80元，请及时缴纳', 0, 'system', '2026-02-25 12:00:00');
INSERT INTO `notifications` VALUES (83, 'S20260025', '疫苗提醒', 'HPV疫苗第一针接种提醒', 0, 'medical', '2026-02-05 09:00:00');
INSERT INTO `notifications` VALUES (84, 'S20260026', '预约成功通知', '您已成功预约9月5日内科门诊，就诊时间08:30', 1, 'appointment', '2025-08-31 14:00:00');
INSERT INTO `notifications` VALUES (85, 'S20260026', '预约成功通知', '您已成功预约1月30日五官科门诊，就诊时间13:30', 1, 'appointment', '2026-01-25 08:30:00');
INSERT INTO `notifications` VALUES (86, 'S20260026', '复诊提醒', '您上次就诊已满14天，建议复诊', 0, 'medical', '2026-02-10 08:00:00');
INSERT INTO `notifications` VALUES (87, 'S20260027', '预约成功通知', '您已成功预约9月12日儿科门诊，就诊时间15:00', 1, 'appointment', '2025-09-07 09:00:00');
INSERT INTO `notifications` VALUES (88, 'S20260027', '处方过期提醒', '您的处方将于明天过期，请尽快取药', 1, 'medical', '2025-09-15 08:00:00');
INSERT INTO `notifications` VALUES (89, 'S20260027', '药品缺货通知', '您开具的阿奇霉素暂时缺货', 1, 'medical', '2026-02-15 09:00:00');
INSERT INTO `notifications` VALUES (90, 'S20260028', '预约成功通知', '您已成功预约9月25日儿科门诊，就诊时间09:30', 1, 'appointment', '2025-09-20 11:00:00');
INSERT INTO `notifications` VALUES (91, 'S20260028', '预约成功通知', '您已成功预约12月28日耳鼻喉科门诊，就诊时间14:00', 1, 'appointment', '2025-12-23 10:00:00');
INSERT INTO `notifications` VALUES (92, 'S20260028', '健康科普', '春季运动注意事项', 1, 'system', '2026-02-20 08:00:00');
INSERT INTO `notifications` VALUES (93, 'S20260029', '预约成功通知', '您已成功预约10月2日皮肤科门诊，就诊时间11:00', 1, 'appointment', '2025-09-27 08:00:00');
INSERT INTO `notifications` VALUES (94, 'S20260029', '检查报告通知', '您的肝功能报告已生成', 1, 'medical', '2025-10-05 09:00:00');
INSERT INTO `notifications` VALUES (95, 'S20260029', '预约成功通知', '您已成功预约3月5日体检', 0, 'appointment', '2026-02-25 09:00:00');
INSERT INTO `notifications` VALUES (96, 'S20260030', '预约成功通知', '您已成功预约10月10日妇产科门诊，就诊时间14:30', 1, 'appointment', '2025-10-05 09:00:00');
INSERT INTO `notifications` VALUES (97, 'S20260030', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2025-10-10 16:00:00');
INSERT INTO `notifications` VALUES (98, 'S20260030', '系统通知', '校医院三八妇女节义诊活动', 1, 'system', '2026-03-01 10:00:00');
INSERT INTO `notifications` VALUES (99, 'S20260031', '预约成功通知', '您已成功预约10月18日耳鼻喉科门诊，就诊时间08:30', 1, 'appointment', '2025-10-13 10:00:00');
INSERT INTO `notifications` VALUES (100, 'S20260031', '系统通知', '校医院APP新增在线问诊功能', 1, 'system', '2025-10-25 10:00:00');
INSERT INTO `notifications` VALUES (101, 'S20260031', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-03-05 11:00:00');
INSERT INTO `notifications` VALUES (102, 'S20260032', '预约成功通知', '您已成功预约10月25日外科门诊，就诊时间10:00', 1, 'appointment', '2025-10-20 08:30:00');
INSERT INTO `notifications` VALUES (103, 'S20260032', '体检报告通知', '您的年度体检报告已生成', 1, 'medical', '2025-12-20 10:00:00');
INSERT INTO `notifications` VALUES (104, 'S20260032', '预约成功通知', '您已成功预约1月5日外科门诊，就诊时间14:00', 1, 'appointment', '2025-12-31 14:00:00');
INSERT INTO `notifications` VALUES (105, 'S20260032', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2026-03-10 10:00:00');
INSERT INTO `notifications` VALUES (106, 'S20260033', '预约成功通知', '您已成功预约11月2日消化内科门诊，就诊时间10:30', 1, 'appointment', '2025-10-28 14:00:00');
INSERT INTO `notifications` VALUES (107, 'S20260033', '药品到货通知', '您预约的蒙脱石散已到货', 1, 'medical', '2025-11-05 09:00:00');
INSERT INTO `notifications` VALUES (108, 'S20260033', '药品到货通知', '您预约的氯雷他定已到货', 1, 'medical', '2026-03-12 09:00:00');
INSERT INTO `notifications` VALUES (109, 'S20260034', '预约成功通知', '您已成功预约11月8日儿科门诊，就诊时间14:45', 1, 'appointment', '2025-11-03 09:00:00');
INSERT INTO `notifications` VALUES (110, 'S20260034', '健康讲座通知', '本周四举办儿童营养健康讲座', 0, 'system', '2025-11-10 10:00:00');
INSERT INTO `notifications` VALUES (111, 'S20260034', '健康讲座通知', '世界睡眠日健康讲座', 0, 'system', '2026-03-15 09:00:00');
INSERT INTO `notifications` VALUES (112, 'S20260035', '预约成功通知', '您已成功预约11月12日急诊科门诊，就诊时间09:15', 1, 'appointment', '2025-11-07 11:00:00');
INSERT INTO `notifications` VALUES (113, 'S20260035', '疫苗提醒', '乙肝疫苗第三针接种时间提醒', 0, 'medical', '2025-11-20 09:00:00');
INSERT INTO `notifications` VALUES (114, 'S20260035', '预约取消通知', '您3月25日的预约已成功取消', 0, 'appointment', '2026-03-20 10:00:00');
INSERT INTO `notifications` VALUES (115, 'S20260036', '预约成功通知', '您已成功预约11月18日儿科门诊，就诊时间15:30', 1, 'appointment', '2025-11-13 10:00:00');
INSERT INTO `notifications` VALUES (116, 'S20260036', '系统维护通知', '系统将于本周日凌晨02:00-04:00维护', 1, 'system', '2025-11-21 16:00:00');
INSERT INTO `notifications` VALUES (117, 'S20260036', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-03-22 08:00:00');
INSERT INTO `notifications` VALUES (118, 'S20260037', '预约成功通知', '您已成功预约11月22日外科门诊，就诊时间10:00', 1, 'appointment', '2025-11-17 14:30:00');
INSERT INTO `notifications` VALUES (119, 'S20260037', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2025-11-22 11:30:00');
INSERT INTO `notifications` VALUES (120, 'S20260037', '系统通知', '校医院清明节假期门诊安排', 1, 'system', '2026-03-28 10:00:00');
INSERT INTO `notifications` VALUES (121, 'S20260038', '预约成功通知', '您已成功预约11月28日骨科门诊，就诊时间14:20', 1, 'appointment', '2025-11-23 09:00:00');
INSERT INTO `notifications` VALUES (122, 'S20260038', '缴费成功通知', '您已成功支付检查费80元', 1, 'system', '2025-11-28 15:30:00');
INSERT INTO `notifications` VALUES (123, 'S20260038', '体检报告通知', '您的尿常规报告已出', 1, 'medical', '2025-12-01 14:00:00');
INSERT INTO `notifications` VALUES (124, 'S20260039', '预约成功通知', '您已成功预约12月2日皮肤科门诊，就诊时间09:45', 1, 'appointment', '2025-11-27 11:00:00');
INSERT INTO `notifications` VALUES (125, 'S20260039', '药品缺货通知', '您开具的阿奇霉素暂时缺货', 1, 'medical', '2025-12-05 09:00:00');
INSERT INTO `notifications` VALUES (126, 'S20260039', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2025-12-10 11:00:00');
INSERT INTO `notifications` VALUES (127, 'S20260040', '预约成功通知', '您已成功预约12月6日消化内科门诊，就诊时间11:00', 1, 'appointment', '2025-12-01 10:30:00');
INSERT INTO `notifications` VALUES (128, 'S20260040', '复诊提醒', '您上次就诊已满7天，如需复诊请及时预约', 0, 'medical', '2025-12-13 08:00:00');
INSERT INTO `notifications` VALUES (129, 'S20260040', '疫苗提醒', '破伤风疫苗接种提醒', 0, 'medical', '2025-12-15 09:00:00');
INSERT INTO `notifications` VALUES (130, 'S20260041', '预约成功通知', '您已成功预约12月10日耳鼻喉科门诊，就诊时间14:30', 1, 'appointment', '2025-12-05 13:00:00');
INSERT INTO `notifications` VALUES (131, 'S20260041', '系统通知', '校医院开通线上支付功能', 1, 'system', '2025-12-15 10:00:00');
INSERT INTO `notifications` VALUES (132, 'S20260041', '健康科普', '冬季预防感冒小妙招', 1, 'system', '2025-12-20 08:00:00');
INSERT INTO `notifications` VALUES (133, 'S20260042', '预约成功通知', '您已成功预约12月14日外科门诊，就诊时间09:00', 1, 'appointment', '2025-12-09 08:00:00');
INSERT INTO `notifications` VALUES (134, 'S20260042', '健康科普', '冬季运动注意事项，避免受伤', 0, 'system', '2025-12-20 08:00:00');
INSERT INTO `notifications` VALUES (135, 'S20260042', '系统通知', '校医院元旦假期值班安排', 1, 'system', '2025-12-28 10:00:00');
INSERT INTO `notifications` VALUES (136, 'S20260043', '预约成功通知', '您已成功预约12月18日妇产科门诊，就诊时间10:30', 1, 'appointment', '2025-12-13 15:00:00');
INSERT INTO `notifications` VALUES (137, 'S20260043', '药品到货通知', '您预约的布洛芬已到货', 1, 'medical', '2025-12-20 14:00:00');
INSERT INTO `notifications` VALUES (138, 'S20260043', '药品到货通知', '您预约的蒙脱石散已到货', 1, 'medical', '2026-01-05 09:00:00');
INSERT INTO `notifications` VALUES (139, 'S20260044', '预约成功通知', '您已成功预约12月22日耳鼻喉科门诊，就诊时间15:00', 1, 'appointment', '2025-12-17 09:30:00');
INSERT INTO `notifications` VALUES (140, 'S20260044', '预约取消通知', '您2026年2月25日的预约已成功取消', 1, 'appointment', '2026-02-20 13:00:00');
INSERT INTO `notifications` VALUES (141, 'S20260044', '复诊提醒', '您上次就诊已满30天，建议复诊', 0, 'medical', '2026-01-10 08:00:00');
INSERT INTO `notifications` VALUES (142, 'S20260045', '预约成功通知', '您已成功预约12月26日五官科门诊，就诊时间08:30', 1, 'appointment', '2025-12-21 14:00:00');
INSERT INTO `notifications` VALUES (143, 'S20260045', '体检预约提醒', '您已预约1月10日体检，请空腹', 1, 'medical', '2026-01-05 08:00:00');
INSERT INTO `notifications` VALUES (144, 'S20260045', '缴费提醒', '您有未支付的药品费用', 0, 'system', '2026-01-15 09:00:00');
INSERT INTO `notifications` VALUES (145, 'S20260046', '预约成功通知', '您已成功预约12月30日内科门诊，就诊时间11:00', 1, 'appointment', '2025-12-25 10:00:00');
INSERT INTO `notifications` VALUES (146, 'S20260046', '疫苗提醒', '流感疫苗接种截止日期为12月底', 0, 'medical', '2025-12-20 09:00:00');
INSERT INTO `notifications` VALUES (147, 'S20260046', '健康讲座通知', '寒假近视防控讲座', 0, 'system', '2026-01-20 10:00:00');
INSERT INTO `notifications` VALUES (148, 'S20260047', '预约成功通知', '您已成功预约1月3日儿科门诊，就诊时间14:00', 1, 'appointment', '2025-12-29 13:30:00');
INSERT INTO `notifications` VALUES (149, 'S20260047', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2026-01-03 15:30:00');
INSERT INTO `notifications` VALUES (150, 'S20260047', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2026-01-25 11:00:00');
INSERT INTO `notifications` VALUES (151, 'S20260048', '预约成功通知', '您已成功预约1月7日皮肤科门诊，就诊时间09:30', 1, 'appointment', '2026-01-02 08:00:00');
INSERT INTO `notifications` VALUES (152, 'S20260048', '系统通知', '校医院元旦假期门诊安排通知', 1, 'system', '2025-12-30 10:00:00');
INSERT INTO `notifications` VALUES (153, 'S20260048', '药品缺货通知', '您开具的奥司他韦暂时缺货', 1, 'medical', '2026-01-30 09:00:00');
INSERT INTO `notifications` VALUES (154, 'S20260049', '预约成功通知', '您已成功预约1月11日外科门诊，就诊时间15:00', 1, 'appointment', '2026-01-06 11:00:00');
INSERT INTO `notifications` VALUES (155, 'S20260049', '健康讲座通知', '下周一举办冬季养生健康讲座', 0, 'system', '2026-01-15 10:00:00');
INSERT INTO `notifications` VALUES (156, 'S20260049', '系统通知', '校医院春节后门诊恢复正常', 1, 'system', '2026-02-05 10:00:00');
INSERT INTO `notifications` VALUES (157, 'S20260050', '预约成功通知', '您已成功预约1月15日急诊科门诊，就诊时间10:00', 1, 'appointment', '2026-01-10 09:00:00');
INSERT INTO `notifications` VALUES (158, 'S20260050', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-01-18 08:00:00');
INSERT INTO `notifications` VALUES (159, 'S20260050', '体检报告通知', '您的视力检查报告已生成', 1, 'medical', '2026-02-10 14:00:00');
INSERT INTO `notifications` VALUES (160, 'S20260051', '预约成功通知', '您已成功预约1月19日外科门诊，就诊时间14:30', 1, 'appointment', '2026-01-14 15:30:00');
INSERT INTO `notifications` VALUES (161, 'S20260051', '检查报告通知', '您的CT报告已出，请查看', 1, 'medical', '2026-01-19 16:00:00');
INSERT INTO `notifications` VALUES (162, 'S20260051', '疫苗提醒', '乙肝疫苗第三针接种提醒', 0, 'medical', '2026-02-15 09:00:00');
INSERT INTO `notifications` VALUES (163, 'S20260052', '预约成功通知', '您已成功预约1月23日妇产科门诊，就诊时间08:30', 1, 'appointment', '2026-01-18 10:00:00');
INSERT INTO `notifications` VALUES (164, 'S20260052', '缴费提醒', '您有未支付的药品费用45元', 0, 'system', '2026-01-23 10:00:00');
INSERT INTO `notifications` VALUES (165, 'S20260052', '健康科普', '春季防过敏小贴士', 1, 'system', '2026-02-20 08:00:00');
INSERT INTO `notifications` VALUES (166, 'S20260053', '预约成功通知', '您已成功预约1月27日儿科门诊，就诊时间11:30', 1, 'appointment', '2026-01-22 13:00:00');
INSERT INTO `notifications` VALUES (167, 'S20260053', '药品到货通知', '您预约的布地奈德已到货', 1, 'medical', '2026-02-01 09:00:00');
INSERT INTO `notifications` VALUES (168, 'S20260053', '预约成功通知', '您已成功预约3月10日体检', 0, 'appointment', '2026-02-25 09:00:00');
INSERT INTO `notifications` VALUES (169, 'S20260054', '预约成功通知', '您已成功预约1月31日妇产科门诊，就诊时间09:00', 1, 'appointment', '2026-01-26 08:30:00');
INSERT INTO `notifications` VALUES (170, 'S20260054', '系统维护通知', '系统将于2月1日02:00-04:00维护', 1, 'system', '2026-01-30 16:00:00');
INSERT INTO `notifications` VALUES (171, 'S20260054', '处方过期提醒', '您的处方将于明天过期', 0, 'medical', '2026-03-01 08:00:00');
INSERT INTO `notifications` VALUES (172, 'S20260055', '预约成功通知', '您已成功预约2月4日骨科门诊，就诊时间15:00', 1, 'appointment', '2026-01-30 14:00:00');
INSERT INTO `notifications` VALUES (173, 'S20260055', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2026-02-04 16:30:00');
INSERT INTO `notifications` VALUES (174, 'S20260055', '系统通知', '校医院三八妇女节优惠活动', 1, 'system', '2026-03-05 10:00:00');
INSERT INTO `notifications` VALUES (175, 'S20260056', '预约成功通知', '您已成功预约2月8日皮肤科门诊，就诊时间10:30', 1, 'appointment', '2026-02-03 09:00:00');
INSERT INTO `notifications` VALUES (176, 'S20260056', '疫苗提醒', 'HPV疫苗第三针接种时间提醒', 0, 'medical', '2026-02-15 09:00:00');
INSERT INTO `notifications` VALUES (177, 'S20260056', '取药提醒', '您的处方已配好，请到药房取药', 0, 'medical', '2026-03-10 11:00:00');
INSERT INTO `notifications` VALUES (178, 'S20260057', '预约成功通知', '您已成功预约2月12日耳鼻喉科门诊，就诊时间14:00', 1, 'appointment', '2026-02-07 11:30:00');
INSERT INTO `notifications` VALUES (179, 'S20260057', '健康科普', '春季流感高发期，请注意预防', 0, 'system', '2026-02-20 08:00:00');
INSERT INTO `notifications` VALUES (180, 'S20260057', '药品到货通知', '您预约的布地奈德已到货', 1, 'medical', '2026-03-12 09:00:00');
INSERT INTO `notifications` VALUES (181, 'S20260058', '预约成功通知', '您已成功预约2月16日外科门诊，就诊时间08:00', 1, 'appointment', '2026-02-11 10:00:00');
INSERT INTO `notifications` VALUES (182, 'S20260058', '体检报告通知', '您的血常规报告已出', 1, 'medical', '2026-02-16 10:00:00');
INSERT INTO `notifications` VALUES (183, 'S20260058', '缴费成功通知', '您已成功支付检查费80元', 1, 'system', '2026-03-15 10:00:00');
INSERT INTO `notifications` VALUES (184, 'S20260059', '预约成功通知', '您已成功预约2月20日内科门诊，就诊时间13:00', 1, 'appointment', '2026-02-15 15:00:00');
INSERT INTO `notifications` VALUES (185, 'S20260059', '系统通知', '校医院春节假期门诊安排通知', 1, 'system', '2026-02-10 10:00:00');
INSERT INTO `notifications` VALUES (186, 'S20260059', '健康讲座通知', '世界防治结核病日讲座', 0, 'system', '2026-03-20 09:00:00');
INSERT INTO `notifications` VALUES (187, 'S20260060', '预约成功通知', '您已成功预约2月24日消化内科门诊，就诊时间09:30', 1, 'appointment', '2026-02-19 08:00:00');
INSERT INTO `notifications` VALUES (188, 'S20260060', '药品缺货通知', '您开具的奥司他韦暂时缺货', 1, 'medical', '2026-02-24 11:00:00');
INSERT INTO `notifications` VALUES (189, 'S20260060', '预约取消通知', '您3月28日的预约已成功取消', 0, 'appointment', '2026-03-23 10:00:00');
INSERT INTO `notifications` VALUES (190, 'S20260061', '预约成功通知', '您已成功预约2月28日五官科门诊，就诊时间16:00', 0, 'appointment', '2026-02-23 13:30:00');
INSERT INTO `notifications` VALUES (191, 'S20260061', '复诊提醒', '您上次就诊已满7天，建议复诊', 0, 'medical', '2026-03-07 08:00:00');
INSERT INTO `notifications` VALUES (192, 'S20260061', '体检报告通知', '您的血脂血糖报告已生成', 0, 'medical', '2026-03-01 14:00:00');
INSERT INTO `notifications` VALUES (193, 'S20260062', '预约成功通知', '您已成功预约3月4日儿科门诊，就诊时间10:00', 0, 'appointment', '2026-02-27 09:00:00');
INSERT INTO `notifications` VALUES (194, 'S20260062', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2026-03-04 11:30:00');
INSERT INTO `notifications` VALUES (195, 'S20260062', '复诊提醒', '您上次就诊已满7天，建议复诊', 0, 'medical', '2026-03-10 08:00:00');
INSERT INTO `notifications` VALUES (196, 'S20260063', '预约成功通知', '您已成功预约3月8日皮肤科门诊，就诊时间14:30', 0, 'appointment', '2026-03-03 11:00:00');
INSERT INTO `notifications` VALUES (197, 'S20260063', '健康讲座通知', '本周五举办春季传染病预防讲座', 0, 'system', '2026-03-10 10:00:00');
INSERT INTO `notifications` VALUES (198, 'S20260063', '系统通知', '校医院清明节假期值班安排', 1, 'system', '2026-03-28 10:00:00');
INSERT INTO `notifications` VALUES (199, 'S20260064', '预约成功通知', '您已成功预约3月12日急诊科门诊，就诊时间08:30', 0, 'appointment', '2026-03-07 14:30:00');
INSERT INTO `notifications` VALUES (200, 'S20260064', '检查报告通知', '您的超声检查报告已出', 1, 'medical', '2026-03-12 10:00:00');
INSERT INTO `notifications` VALUES (201, 'S20260064', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-03-15 11:00:00');
INSERT INTO `notifications` VALUES (202, 'S20260065', '预约成功通知', '您已成功预约3月16日外科门诊，就诊时间11:00', 0, 'appointment', '2026-03-11 09:00:00');
INSERT INTO `notifications` VALUES (203, 'S20260065', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2026-03-16 12:00:00');
INSERT INTO `notifications` VALUES (204, 'S20260065', '疫苗提醒', '麻疹疫苗接种提醒', 0, 'medical', '2026-03-20 09:00:00');
INSERT INTO `notifications` VALUES (205, 'S20260066', '预约成功通知', '您已成功预约3月20日妇产科门诊，就诊时间15:30', 0, 'appointment', '2026-03-15 10:30:00');
INSERT INTO `notifications` VALUES (206, 'S20260066', '疫苗提醒', '新冠疫苗加强针已开放预约', 0, 'medical', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (207, 'S20260066', '健康科普', '春季饮食注意事项', 0, 'system', '2026-03-22 08:00:00');
INSERT INTO `notifications` VALUES (208, 'S20260067', '预约成功通知', '您已成功预约3月24日外科门诊，就诊时间09:00', 0, 'appointment', '2026-03-19 13:00:00');
INSERT INTO `notifications` VALUES (209, 'S20260067', '药品到货通知', '您预约的氯吡格雷已到货', 1, 'medical', '2026-03-24 10:30:00');
INSERT INTO `notifications` VALUES (210, 'S20260067', '药品缺货通知', '您开具的阿莫西林暂时缺货', 0, 'medical', '2026-03-25 09:00:00');
INSERT INTO `notifications` VALUES (211, 'S20260068', '预约成功通知', '您已成功预约3月28日儿科门诊，就诊时间13:30', 0, 'appointment', '2026-03-23 08:30:00');
INSERT INTO `notifications` VALUES (212, 'S20260068', '系统通知', '校医院清明假期门诊安排通知', 1, 'system', '2026-03-25 10:00:00');
INSERT INTO `notifications` VALUES (213, 'S20260068', '缴费提醒', '您有未支付的药品费用', 0, 'system', '2026-03-28 09:00:00');
INSERT INTO `notifications` VALUES (214, 'S20260069', '预约成功通知', '您已成功预约4月1日妇产科门诊，就诊时间10:00', 0, 'appointment', '2026-03-27 15:00:00');
INSERT INTO `notifications` VALUES (215, 'S20260069', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2026-04-01 11:30:00');
INSERT INTO `notifications` VALUES (216, 'S20260069', '系统通知', '校医院APP新功能上线通知', 0, 'system', '2026-03-30 10:00:00');
INSERT INTO `notifications` VALUES (217, 'S20260070', '预约成功通知', '您已成功预约10月5日骨科门诊，就诊时间09:00', 1, 'appointment', '2025-09-30 10:00:00');
INSERT INTO `notifications` VALUES (218, 'S20260070', '处方过期提醒', '您的处方将于明天过期', 1, 'medical', '2025-10-10 08:00:00');
INSERT INTO `notifications` VALUES (219, 'S20260070', '预约成功通知', '您已成功预约4月5日体检', 0, 'appointment', '2026-03-28 09:00:00');
INSERT INTO `notifications` VALUES (220, 'S20260071', '预约成功通知', '您已成功预约10月12日皮肤科门诊，就诊时间14:00', 1, 'appointment', '2025-10-07 08:30:00');
INSERT INTO `notifications` VALUES (221, 'S20260071', '体检报告通知', '您的视力检查报告已生成', 1, 'medical', '2025-10-15 09:00:00');
INSERT INTO `notifications` VALUES (222, 'S20260071', '取药提醒', '您的处方已配好，请及时取药', 0, 'medical', '2025-10-15 11:00:00');
INSERT INTO `notifications` VALUES (223, 'S20260072', '预约成功通知', '您已成功预约10月19日外科门诊，就诊时间10:30', 1, 'appointment', '2025-10-14 13:00:00');
INSERT INTO `notifications` VALUES (224, 'S20260072', '健康科普', '换季时节注意保暖，预防感冒', 1, 'system', '2025-10-25 08:00:00');
INSERT INTO `notifications` VALUES (225, 'S20260072', '健康讲座通知', '儿童心理健康讲座', 0, 'system', '2025-10-20 09:00:00');
INSERT INTO `notifications` VALUES (226, 'S20260073', '预约成功通知', '您已成功预约10月26日耳鼻喉科门诊，就诊时间15:00', 1, 'appointment', '2025-10-21 09:00:00');
INSERT INTO `notifications` VALUES (227, 'S20260073', '药品到货通知', '您预约的孟鲁司特钠已到货', 1, 'medical', '2025-10-28 14:00:00');
INSERT INTO `notifications` VALUES (228, 'S20260073', '药品到货通知', '您预约的孟鲁司特钠已到货', 1, 'medical', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (229, 'S20260074', '预约成功通知', '您已成功预约11月2日内科门诊，就诊时间08:30', 1, 'appointment', '2025-10-28 14:30:00');
INSERT INTO `notifications` VALUES (230, 'S20260074', '系统维护通知', '系统将于11月5日02:00-04:00维护', 1, 'system', '2025-11-04 16:00:00');
INSERT INTO `notifications` VALUES (231, 'S20260074', '复诊提醒', '您上次就诊已满30天，建议复诊', 0, 'medical', '2025-11-10 08:00:00');
INSERT INTO `notifications` VALUES (232, 'S20260075', '预约成功通知', '您已成功预约11月9日消化内科门诊，就诊时间11:00', 1, 'appointment', '2025-11-04 10:00:00');
INSERT INTO `notifications` VALUES (233, 'S20260075', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2025-11-09 12:30:00');
INSERT INTO `notifications` VALUES (234, 'S20260075', '系统通知', '校医院冬季义诊活动通知', 1, 'system', '2025-11-15 09:00:00');
INSERT INTO `notifications` VALUES (235, 'S20260076', '预约成功通知', '您已成功预约11月16日五官科门诊，就诊时间14:30', 1, 'appointment', '2025-11-11 08:00:00');
INSERT INTO `notifications` VALUES (236, 'S20260076', '预约取消通知', '您11月30日的预约已成功取消', 1, 'appointment', '2025-11-25 09:00:00');
INSERT INTO `notifications` VALUES (237, 'S20260076', '体检报告通知', '您的骨密度报告已生成', 1, 'medical', '2025-11-20 14:00:00');
INSERT INTO `notifications` VALUES (238, 'S20260077', '预约成功通知', '您已成功预约11月23日儿科门诊，就诊时间09:00', 1, 'appointment', '2025-11-18 15:00:00');
INSERT INTO `notifications` VALUES (239, 'S20260077', '疫苗提醒', '流感疫苗接种通知', 0, 'medical', '2025-11-25 09:00:00');
INSERT INTO `notifications` VALUES (240, 'S20260077', '疫苗提醒', '肺炎疫苗接种提醒', 0, 'medical', '2025-11-25 09:00:00');
INSERT INTO `notifications` VALUES (241, 'S20260078', '预约成功通知', '您已成功预约11月30日皮肤科门诊，就诊时间13:00', 1, 'appointment', '2025-11-25 11:30:00');
INSERT INTO `notifications` VALUES (242, 'S20260078', '检查报告通知', '您的过敏原检测报告已出', 1, 'medical', '2025-11-30 14:30:00');
INSERT INTO `notifications` VALUES (243, 'S20260078', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2025-12-01 10:00:00');
INSERT INTO `notifications` VALUES (244, 'S20260079', '预约成功通知', '您已成功预约12月7日急诊科门诊，就诊时间10:00', 1, 'appointment', '2025-12-02 09:00:00');
INSERT INTO `notifications` VALUES (245, 'S20260079', '健康讲座通知', '本周三举办糖尿病防治健康讲座', 0, 'system', '2025-12-10 10:00:00');
INSERT INTO `notifications` VALUES (246, 'S20260079', '健康科普', '冬季心脑血管疾病预防', 1, 'system', '2025-12-05 08:00:00');
INSERT INTO `notifications` VALUES (247, 'S20260080', '预约成功通知', '您已成功预约12月14日外科门诊，就诊时间15:30', 1, 'appointment', '2025-12-09 14:00:00');
INSERT INTO `notifications` VALUES (248, 'S20260080', '药品缺货通知', '您开具的胰岛素暂时缺货', 1, 'medical', '2025-12-14 16:30:00');
INSERT INTO `notifications` VALUES (249, 'S20260080', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2025-12-10 11:00:00');
INSERT INTO `notifications` VALUES (250, 'S20260081', '预约成功通知', '您已成功预约12月21日妇产科门诊，就诊时间08:00', 1, 'appointment', '2025-12-16 10:30:00');
INSERT INTO `notifications` VALUES (251, 'S20260081', '缴费提醒', '您有未支付的药品费用', 0, 'system', '2025-12-21 09:30:00');
INSERT INTO `notifications` VALUES (252, 'S20260081', '药品缺货通知', '您开具的胰岛素暂时缺货', 1, 'medical', '2025-12-15 09:00:00');
INSERT INTO `notifications` VALUES (253, 'S20260082', '预约成功通知', '您已成功预约12月28日外科门诊，就诊时间11:30', 1, 'appointment', '2025-12-23 08:00:00');
INSERT INTO `notifications` VALUES (254, 'S20260082', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2025-12-28 13:00:00');
INSERT INTO `notifications` VALUES (255, 'S20260082', '系统通知', '校医院元旦假期门诊安排', 1, 'system', '2025-12-28 10:00:00');
INSERT INTO `notifications` VALUES (256, 'S20260083', '预约成功通知', '您已成功预约1月4日儿科门诊，就诊时间14:00', 1, 'appointment', '2025-12-30 13:30:00');
INSERT INTO `notifications` VALUES (257, 'S20260083', '系统通知', '校医院APP版本更新通知', 1, 'system', '2026-01-05 10:00:00');
INSERT INTO `notifications` VALUES (258, 'S20260083', '预约成功通知', '您已成功预约1月15日体检', 1, 'appointment', '2026-01-05 09:00:00');
INSERT INTO `notifications` VALUES (259, 'S20260084', '预约成功通知', '您已成功预约1月11日妇产科门诊，就诊时间09:30', 1, 'appointment', '2026-01-06 10:00:00');
INSERT INTO `notifications` VALUES (260, 'S20260084', '体检预约提醒', '您已预约1月20日体检，请空腹', 1, 'medical', '2026-01-15 08:00:00');
INSERT INTO `notifications` VALUES (261, 'S20260084', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-01-10 08:00:00');
INSERT INTO `notifications` VALUES (262, 'S20260085', '预约成功通知', '您已成功预约1月18日骨科门诊，就诊时间15:00', 1, 'appointment', '2026-01-13 08:30:00');
INSERT INTO `notifications` VALUES (263, 'S20260085', '复诊提醒', '您上次就诊已满14天，建议复诊', 0, 'medical', '2026-02-01 08:00:00');
INSERT INTO `notifications` VALUES (264, 'S20260085', '健康讲座通知', '寒假健康安全讲座', 0, 'system', '2026-01-15 09:00:00');
INSERT INTO `notifications` VALUES (265, 'S20260086', '预约成功通知', '您已成功预约1月25日皮肤科门诊，就诊时间10:00', 1, 'appointment', '2026-01-20 14:00:00');
INSERT INTO `notifications` VALUES (266, 'S20260086', '药品到货通知', '您预约的阿莫西林已到货', 1, 'medical', '2026-01-28 09:00:00');
INSERT INTO `notifications` VALUES (267, 'S20260086', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2026-01-20 11:00:00');
INSERT INTO `notifications` VALUES (268, 'S20260087', '预约成功通知', '您已成功预约2月1日外科门诊，就诊时间13:30', 1, 'appointment', '2026-01-27 09:00:00');
INSERT INTO `notifications` VALUES (269, 'S20260087', '健康科普', '冬季预防心脑血管疾病注意事项', 1, 'system', '2026-02-05 08:00:00');
INSERT INTO `notifications` VALUES (270, 'S20260087', '药品到货通知', '您预约的沙丁胺醇已到货', 1, 'medical', '2026-01-25 09:00:00');
INSERT INTO `notifications` VALUES (271, 'S20260088', '预约成功通知', '您已成功预约2月8日耳鼻喉科门诊，就诊时间08:00', 1, 'appointment', '2026-02-03 11:30:00');
INSERT INTO `notifications` VALUES (272, 'S20260088', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-02-15 08:00:00');
INSERT INTO `notifications` VALUES (273, 'S20260088', '系统通知', '校医院春节假期停诊通知', 1, 'system', '2026-01-28 10:00:00');
INSERT INTO `notifications` VALUES (274, 'S20260089', '预约成功通知', '您已成功预约2月15日内科门诊，就诊时间14:30', 1, 'appointment', '2026-02-10 10:00:00');
INSERT INTO `notifications` VALUES (275, 'S20260089', '取药提醒', '您的处方已配好，请及时取药', 1, 'medical', '2026-02-15 16:00:00');
INSERT INTO `notifications` VALUES (276, 'S20260089', '体检报告通知', '您的肝功能报告已生成', 1, 'medical', '2026-02-01 14:00:00');
INSERT INTO `notifications` VALUES (277, 'S20260090', '预约成功通知', '您已成功预约2月22日消化内科门诊，就诊时间09:00', 1, 'appointment', '2026-02-17 15:00:00');
INSERT INTO `notifications` VALUES (278, 'S20260090', '系统维护通知', '系统将于2月25日02:00-04:00维护', 1, 'system', '2026-02-24 16:00:00');
INSERT INTO `notifications` VALUES (279, 'S20260090', '复诊提醒', '您上次就诊已满14天，建议复诊', 0, 'medical', '2026-02-05 08:00:00');
INSERT INTO `notifications` VALUES (280, 'S20260091', '预约成功通知', '您已成功预约3月1日五官科门诊，就诊时间11:30', 0, 'appointment', '2026-02-24 08:30:00');
INSERT INTO `notifications` VALUES (281, 'S20260091', '疫苗提醒', '春季流感疫苗接种通知', 0, 'medical', '2026-03-05 09:00:00');
INSERT INTO `notifications` VALUES (282, 'S20260091', '疫苗提醒', 'HPV疫苗第二针接种提醒', 0, 'medical', '2026-02-10 09:00:00');
INSERT INTO `notifications` VALUES (283, 'S20260092', '预约成功通知', '您已成功预约3月8日儿科门诊，就诊时间15:00', 0, 'appointment', '2026-03-03 13:00:00');
INSERT INTO `notifications` VALUES (284, 'S20260092', '检查报告通知', '您的骨密度报告已生成', 1, 'medical', '2026-03-08 16:30:00');
INSERT INTO `notifications` VALUES (285, 'S20260092', '缴费提醒', '您有未支付的检查费用', 0, 'system', '2026-02-15 09:00:00');
INSERT INTO `notifications` VALUES (286, 'S20260093', '预约成功通知', '您已成功预约3月15日皮肤科门诊，就诊时间08:30', 0, 'appointment', '2026-03-10 10:30:00');
INSERT INTO `notifications` VALUES (287, 'S20260093', '健康讲座通知', '下周一举办高血压防治健康讲座', 0, 'system', '2026-03-18 10:00:00');
INSERT INTO `notifications` VALUES (288, 'S20260093', '健康科普', '春季过敏防护知识', 0, 'system', '2026-02-20 08:00:00');
INSERT INTO `notifications` VALUES (289, 'S20260094', '预约成功通知', '您已成功预约3月22日急诊科门诊，就诊时间10:00', 0, 'appointment', '2026-03-17 09:00:00');
INSERT INTO `notifications` VALUES (290, 'S20260094', '药品到货通知', '您预约的沙丁胺醇已到货', 1, 'medical', '2026-03-22 11:30:00');
INSERT INTO `notifications` VALUES (291, 'S20260094', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-02-25 11:00:00');
INSERT INTO `notifications` VALUES (292, 'S20260095', '预约成功通知', '您已成功预约3月29日外科门诊，就诊时间14:00', 0, 'appointment', '2026-03-24 14:30:00');
INSERT INTO `notifications` VALUES (293, 'S20260095', '缴费成功通知', '您已成功支付检查费120元', 1, 'system', '2026-03-29 15:30:00');
INSERT INTO `notifications` VALUES (294, 'S20260095', '系统通知', '校医院三八妇女节义诊活动', 1, 'system', '2026-03-01 10:00:00');
INSERT INTO `notifications` VALUES (295, 'S20260096', '预约成功通知', '您已成功预约10月8日妇产科门诊，就诊时间09:00', 1, 'appointment', '2025-10-03 10:00:00');
INSERT INTO `notifications` VALUES (296, 'S20260096', '预约成功通知', '您已成功预约11月23日外科门诊，就诊时间09:00', 1, 'appointment', '2025-11-18 15:00:00');
INSERT INTO `notifications` VALUES (297, 'S20260096', '预约成功通知', '您已成功预约1月15日耳鼻喉科门诊，就诊时间08:30', 1, 'appointment', '2026-01-10 11:00:00');
INSERT INTO `notifications` VALUES (298, 'S20260096', '药品缺货通知', '您开具的阿奇霉素暂时缺货', 0, 'medical', '2026-03-05 09:00:00');
INSERT INTO `notifications` VALUES (299, 'S20260097', '预约成功通知', '您已成功预约10月22日外科门诊，就诊时间14:30', 1, 'appointment', '2025-10-17 08:00:00');
INSERT INTO `notifications` VALUES (300, 'S20260097', '取药提醒', '您的处方已配好，请到药房取药', 1, 'medical', '2025-10-22 16:00:00');
INSERT INTO `notifications` VALUES (301, 'S20260097', '预约成功通知', '您已成功预约3月20日体检', 0, 'appointment', '2026-03-10 09:00:00');
INSERT INTO `notifications` VALUES (302, 'S20260098', '预约成功通知', '您已成功预约11月5日儿科门诊，就诊时间11:00', 1, 'appointment', '2025-10-31 13:30:00');
INSERT INTO `notifications` VALUES (303, 'S20260098', '系统通知', '校医院开通线上复诊功能', 1, 'system', '2025-11-10 10:00:00');
INSERT INTO `notifications` VALUES (304, 'S20260098', '处方过期提醒', '您的处方将于明天过期', 0, 'medical', '2026-03-15 08:00:00');
INSERT INTO `notifications` VALUES (305, 'S20260099', '预约成功通知', '您已成功预约11月19日妇产科门诊，就诊时间09:00', 1, 'appointment', '2025-11-14 10:00:00');
INSERT INTO `notifications` VALUES (306, 'S20260099', '体检报告通知', '您的血脂血糖报告已生成', 1, 'medical', '2025-11-19 10:30:00');
INSERT INTO `notifications` VALUES (307, 'S20260099', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2026-03-20 10:00:00');
INSERT INTO `notifications` VALUES (308, 'S20260100', '预约成功通知', '您已成功预约12月3日骨科门诊，就诊时间15:00', 1, 'appointment', '2025-11-28 09:30:00');
INSERT INTO `notifications` VALUES (309, 'S20260100', '预约成功通知', '您已成功预约1月14日皮肤科门诊，就诊时间10:30', 1, 'appointment', '2026-01-09 14:00:00');
INSERT INTO `notifications` VALUES (310, 'S20260100', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2026-01-14 12:00:00');
INSERT INTO `notifications` VALUES (311, 'S20260100', '健康讲座通知', '世界防治结核病日讲座', 0, 'system', '2026-03-22 09:00:00');
INSERT INTO `notifications` VALUES (312, 'S20260001', '系统通知', '校医院清明节假期值班安排', 1, 'system', '2026-03-28 10:00:00');
INSERT INTO `notifications` VALUES (313, 'S20260002', '取药提醒', '您的处方已配好，请及时取药', 0, 'medical', '2026-03-15 11:00:00');
INSERT INTO `notifications` VALUES (314, 'S20260003', '健康科普', '春季运动注意事项', 0, 'system', '2026-03-18 08:00:00');
INSERT INTO `notifications` VALUES (315, 'S20260004', '药品到货通知', '您预约的氯雷他定已到货', 1, 'medical', '2026-03-20 09:00:00');
INSERT INTO `notifications` VALUES (316, 'S20260005', '复诊提醒', '您上次就诊已满7天，建议复诊', 0, 'medical', '2026-03-22 08:00:00');
INSERT INTO `notifications` VALUES (317, 'S20260006', '缴费提醒', '您有未支付的药品费用', 0, 'system', '2026-03-25 09:00:00');
INSERT INTO `notifications` VALUES (318, 'S20260007', '体检报告通知', '您的血常规报告已出', 1, 'medical', '2026-03-26 14:00:00');
INSERT INTO `notifications` VALUES (319, 'S20260008', '系统通知', '校医院APP新版本已发布', 1, 'system', '2026-03-28 10:00:00');
INSERT INTO `notifications` VALUES (320, 'S20260009', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-03-29 11:00:00');
INSERT INTO `notifications` VALUES (321, 'S20260010', '预约取消通知', '您4月5日的预约已成功取消', 0, 'appointment', '2026-03-30 10:00:00');
INSERT INTO `notifications` VALUES (322, 'S20260011', '疫苗提醒', '流感疫苗接种通知', 0, 'medical', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (323, 'S20260012', '健康讲座通知', '春季养生健康讲座', 0, 'system', '2026-03-05 09:00:00');
INSERT INTO `notifications` VALUES (324, 'S20260013', '药品缺货通知', '您开具的头孢克肟暂时缺货', 0, 'medical', '2026-03-08 09:00:00');
INSERT INTO `notifications` VALUES (325, 'S20260014', '系统通知', '校医院世界睡眠日义诊活动', 1, 'system', '2026-03-10 10:00:00');
INSERT INTO `notifications` VALUES (326, 'S20260015', '取药提醒', '您的处方已配好，请到药房取药', 0, 'medical', '2026-03-12 11:00:00');
INSERT INTO `notifications` VALUES (327, 'S20260016', '缴费成功通知', '您已成功支付检查费120元', 1, 'system', '2026-03-15 10:00:00');
INSERT INTO `notifications` VALUES (328, 'S20260017', '健康科普', '春季饮食注意事项', 0, 'system', '2026-03-18 08:00:00');
INSERT INTO `notifications` VALUES (329, 'S20260018', '药品到货通知', '您预约的阿莫西林已到货', 0, 'medical', '2026-03-20 09:00:00');
INSERT INTO `notifications` VALUES (330, 'S20260019', '复诊提醒', '您上次就诊已满30天，建议复诊', 0, 'medical', '2026-03-22 08:00:00');
INSERT INTO `notifications` VALUES (331, 'S20260020', '系统通知', '校医院清明节假期门诊安排', 1, 'system', '2026-03-25 10:00:00');
INSERT INTO `notifications` VALUES (332, 'S20260021', '体检报告通知', '您的视力检查报告已生成', 0, 'medical', '2026-03-26 14:00:00');
INSERT INTO `notifications` VALUES (333, 'S20260022', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-03-27 11:00:00');
INSERT INTO `notifications` VALUES (334, 'S20260023', '疫苗提醒', '乙肝疫苗第一针接种提醒', 0, 'medical', '2026-03-28 09:00:00');
INSERT INTO `notifications` VALUES (335, 'S20260024', '健康讲座通知', '世界防治结核病日讲座', 0, 'system', '2026-03-29 09:00:00');
INSERT INTO `notifications` VALUES (336, 'S20260025', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-03-30 08:00:00');
INSERT INTO `notifications` VALUES (337, 'S20260026', '系统通知', '校医院APP新功能上线通知', 0, 'system', '2026-03-31 10:00:00');
INSERT INTO `notifications` VALUES (338, 'S20260027', '缴费提醒', '您有未支付的挂号费', 0, 'system', '2026-04-01 09:00:00');
INSERT INTO `notifications` VALUES (339, 'S20260028', '取药提醒', '您的处方已配好，请及时取药', 0, 'medical', '2026-04-01 11:00:00');
INSERT INTO `notifications` VALUES (340, 'S20260029', '药品到货通知', '您预约的布洛芬已到货', 0, 'medical', '2026-04-01 14:00:00');
INSERT INTO `notifications` VALUES (341, 'S20260030', '健康科普', '春季防过敏小贴士', 0, 'system', '2026-04-01 08:00:00');
INSERT INTO `notifications` VALUES (342, 'S20260031', '复诊提醒', '您上次就诊已满14天，建议复诊', 0, 'medical', '2026-04-01 08:00:00');
INSERT INTO `notifications` VALUES (343, 'S20260032', '系统通知', '校医院清明节假期停诊通知', 1, 'system', '2026-04-01 10:00:00');
INSERT INTO `notifications` VALUES (344, 'S20260033', '体检报告通知', '您的血脂血糖报告已生成', 0, 'medical', '2026-04-01 14:00:00');
INSERT INTO `notifications` VALUES (345, 'S20260034', '疫苗提醒', 'HPV疫苗第三针接种提醒', 0, 'medical', '2026-04-01 09:00:00');
INSERT INTO `notifications` VALUES (346, 'S20260035', '取药提醒', '您的中药已煎好，请及时领取', 0, 'medical', '2026-04-01 11:00:00');
INSERT INTO `notifications` VALUES (347, 'S20260036', '健康讲座通知', '春季传染病预防讲座', 0, 'system', '2026-04-01 09:00:00');
INSERT INTO `notifications` VALUES (348, 'S20260037', '缴费成功通知', '您已成功支付挂号费15元', 1, 'system', '2026-04-01 10:00:00');
INSERT INTO `notifications` VALUES (349, 'S20260038', '药品缺货通知', '您开具的奥美拉唑暂时缺货', 0, 'medical', '2026-04-01 09:00:00');
INSERT INTO `notifications` VALUES (350, 'T20260001', '系统通知', '校医院教职工体检通知，请按时参加', 1, 'system', '2025-09-15 09:00:00');
INSERT INTO `notifications` VALUES (351, 'T20260001', '健康讲座通知', '本周五举办教职工健康讲座', 0, 'system', '2025-10-10 10:00:00');
INSERT INTO `notifications` VALUES (352, 'T20260002', '预约成功通知', '您已成功预约10月20日体检', 1, 'appointment', '2025-10-10 08:00:00');
INSERT INTO `notifications` VALUES (353, 'T20260002', '体检报告通知', '您的体检报告已生成，请及时查看', 1, 'medical', '2025-10-25 14:00:00');
INSERT INTO `notifications` VALUES (354, 'T20260003', '系统通知', '教职工医保政策宣讲会通知', 1, 'system', '2025-11-05 09:00:00');
INSERT INTO `notifications` VALUES (355, 'T20260003', '疫苗提醒', '流感疫苗接种通知，请教职工及时接种', 0, 'medical', '2025-11-15 10:00:00');
INSERT INTO `notifications` VALUES (356, 'T20260004', '预约成功通知', '您已成功预约11月18日中医科门诊', 1, 'appointment', '2025-11-13 09:00:00');
INSERT INTO `notifications` VALUES (357, 'T20260004', '取药提醒', '您的中药已煎好，请及时领取', 1, 'medical', '2025-11-18 11:00:00');
INSERT INTO `notifications` VALUES (358, 'T20260005', '系统通知', '教职工年度体检预约通道已开启', 1, 'system', '2025-12-01 10:00:00');
INSERT INTO `notifications` VALUES (359, 'T20260005', '健康科普', '冬季预防呼吸道疾病注意事项', 0, 'system', '2025-12-10 08:00:00');
INSERT INTO `notifications` VALUES (360, 'T20260006', '预约成功通知', '您已成功预约12月15日眼科门诊', 1, 'appointment', '2025-12-10 09:00:00');
INSERT INTO `notifications` VALUES (361, 'T20260006', '检查报告通知', '您的视力检查报告已生成', 1, 'medical', '2025-12-15 10:30:00');
INSERT INTO `notifications` VALUES (362, 'T20260007', '系统通知', '校医院开通教职工绿色通道', 1, 'system', '2026-01-05 09:00:00');
INSERT INTO `notifications` VALUES (363, 'T20260007', '药品到货通知', '您预约的降压药已到货', 1, 'medical', '2026-01-10 10:00:00');
INSERT INTO `notifications` VALUES (364, 'T20260008', '预约成功通知', '您已成功预约1月20日皮肤科门诊', 1, 'appointment', '2026-01-15 08:00:00');
INSERT INTO `notifications` VALUES (365, 'T20260008', '缴费提醒', '您有未支付的挂号费，请及时缴纳', 1, 'system', '2026-01-20 11:00:00');
INSERT INTO `notifications` VALUES (366, 'T20260009', '系统通知', '教职工健康档案更新通知', 1, 'system', '2026-02-01 10:00:00');
INSERT INTO `notifications` VALUES (367, 'T20260009', '健康讲座通知', '春季养生健康讲座，欢迎参加', 0, 'system', '2026-02-15 09:00:00');
INSERT INTO `notifications` VALUES (368, 'T20260010', '预约成功通知', '您已成功预约2月25日骨科门诊', 1, 'appointment', '2026-02-20 10:00:00');
INSERT INTO `notifications` VALUES (369, 'T20260010', '复诊提醒', '您上次就诊已满30天，建议复诊', 0, 'medical', '2026-03-01 08:00:00');
INSERT INTO `notifications` VALUES (370, 'T20260011', '系统通知', '教职工体检补检通知', 1, 'system', '2026-03-05 09:00:00');
INSERT INTO `notifications` VALUES (371, 'T20260011', '疫苗提醒', 'HPV疫苗接种通知', 0, 'medical', '2026-03-10 10:00:00');
INSERT INTO `notifications` VALUES (372, 'T20260012', '预约成功通知', '您已成功预约3月15日耳鼻喉科门诊', 0, 'appointment', '2026-03-10 09:00:00');
INSERT INTO `notifications` VALUES (373, 'T20260012', '处方过期提醒', '您的处方将于3天后过期', 0, 'medical', '2026-03-18 08:00:00');
INSERT INTO `notifications` VALUES (374, 'T20260013', '系统通知', '校医院春季义诊活动通知', 1, 'system', '2026-03-20 10:00:00');
INSERT INTO `notifications` VALUES (375, 'T20260013', '健康科普', '春季过敏防护知识', 0, 'system', '2026-03-25 08:00:00');
INSERT INTO `notifications` VALUES (376, 'T20260014', '预约成功通知', '您已成功预约4月1日消化内科门诊', 0, 'appointment', '2026-03-27 09:00:00');
INSERT INTO `notifications` VALUES (377, 'T20260014', '取药提醒', '您的处方已配好，请到药房取药', 0, 'medical', '2026-04-01 11:00:00');
INSERT INTO `notifications` VALUES (378, 'T20260015', '系统通知', '教职工心理健康讲座通知', 1, 'system', '2025-09-20 10:00:00');
INSERT INTO `notifications` VALUES (379, 'T20260016', '预约成功通知', '您已成功预约10月10日心血管内科', 1, 'appointment', '2025-10-05 09:00:00');
INSERT INTO `notifications` VALUES (380, 'T20260017', '体检报告通知', '您的年度体检报告已生成', 1, 'medical', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (381, 'T20260018', '系统通知', '校医院冬季养生讲座通知', 1, 'system', '2025-12-05 09:00:00');
INSERT INTO `notifications` VALUES (382, 'T20260019', '预约成功通知', '您已成功预约1月5日呼吸内科门诊', 1, 'appointment', '2025-12-31 10:00:00');
INSERT INTO `notifications` VALUES (383, 'T20260020', '药品到货通知', '您预约的阿托伐他汀已到货', 1, 'medical', '2026-01-15 09:00:00');
INSERT INTO `notifications` VALUES (384, 'T20260021', '系统通知', '教职工春节假期健康提示', 1, 'system', '2026-02-05 10:00:00');
INSERT INTO `notifications` VALUES (385, 'T20260022', '预约成功通知', '您已成功预约2月10日神经内科门诊', 1, 'appointment', '2026-02-05 09:00:00');
INSERT INTO `notifications` VALUES (386, 'T20260023', '健康讲座通知', '心脑血管疾病预防讲座', 0, 'system', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (387, 'T20260024', '预约成功通知', '您已成功预约3月20日中医科门诊', 0, 'appointment', '2026-03-15 10:00:00');
INSERT INTO `notifications` VALUES (388, 'T20260025', '系统通知', '教职工健康体检结果解读会', 1, 'system', '2026-03-28 09:00:00');
INSERT INTO `notifications` VALUES (389, 'D20260001', '排班提醒', '您今日有5位患者预约，请提前到岗', 1, 'system', '2025-09-03 07:30:00');
INSERT INTO `notifications` VALUES (390, 'D20260001', '患者评价通知', '您收到一条新的患者评价，5星好评', 1, 'system', '2025-09-04 10:00:00');
INSERT INTO `notifications` VALUES (391, 'D20260001', '排班变更通知', '您下周三的排班已调整，请查看', 1, 'system', '2025-09-10 14:00:00');
INSERT INTO `notifications` VALUES (392, 'D20260001', '患者咨询通知', '您有2条新的患者在线咨询，请回复', 1, 'system', '2025-09-15 09:00:00');
INSERT INTO `notifications` VALUES (393, 'D20260001', '系统通知', '本月就诊数据统计已生成，请查阅', 1, 'system', '2025-10-01 10:00:00');
INSERT INTO `notifications` VALUES (394, 'D20260001', '排班提醒', '您今日有专家门诊，请提前准备', 1, 'system', '2025-10-15 07:30:00');
INSERT INTO `notifications` VALUES (395, 'D20260001', '药品库存提醒', '您常用的阿莫西林库存不足，请关注', 1, 'system', '2025-11-01 09:00:00');
INSERT INTO `notifications` VALUES (396, 'D20260001', '患者评价通知', '您本周收到5条好评，继续保持', 1, 'system', '2025-11-20 15:00:00');
INSERT INTO `notifications` VALUES (397, 'D20260001', '排班变更通知', '您下周五的专家门诊已调整为普通门诊', 1, 'system', '2025-12-05 11:00:00');
INSERT INTO `notifications` VALUES (398, 'D20260001', '系统维护通知', '系统将于今晚23:00-01:00维护', 1, 'system', '2025-12-20 16:00:00');
INSERT INTO `notifications` VALUES (399, 'D20260002', '排班提醒', '您今日有3位患者预约', 1, 'system', '2025-09-05 07:30:00');
INSERT INTO `notifications` VALUES (400, 'D20260002', '患者咨询通知', '您有1条新的患者咨询', 1, 'system', '2025-09-12 10:00:00');
INSERT INTO `notifications` VALUES (401, 'D20260002', '药品到货通知', '您常用的氯雷他定已到货', 1, 'system', '2025-09-20 09:00:00');
INSERT INTO `notifications` VALUES (402, 'D20260002', '排班提醒', '您今日门诊患者较多，请注意休息', 1, 'system', '2025-10-10 07:30:00');
INSERT INTO `notifications` VALUES (403, 'D20260002', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-10-25 14:00:00');
INSERT INTO `notifications` VALUES (404, 'D20260002', '系统通知', '年度继续教育学时统计通知', 1, 'system', '2025-11-15 10:00:00');
INSERT INTO `notifications` VALUES (405, 'D20260002', '排班变更通知', '您下周二上午的排班已取消', 1, 'system', '2025-12-01 09:00:00');
INSERT INTO `notifications` VALUES (406, 'D20260003', '排班提醒', '您今日有4位患者预约', 1, 'system', '2025-09-08 07:30:00');
INSERT INTO `notifications` VALUES (407, 'D20260003', '患者评价通知', '您收到一条新的患者评价，4星', 1, 'system', '2025-09-18 11:00:00');
INSERT INTO `notifications` VALUES (408, 'D20260003', '药品缺货提醒', '您开具的奥美拉唑暂时缺货', 1, 'system', '2025-10-05 09:00:00');
INSERT INTO `notifications` VALUES (409, 'D20260003', '排班提醒', '您今日有专家门诊', 1, 'system', '2025-10-22 07:30:00');
INSERT INTO `notifications` VALUES (410, 'D20260003', '患者咨询通知', '您有3条新的患者咨询待回复', 1, 'system', '2025-11-08 10:00:00');
INSERT INTO `notifications` VALUES (411, 'D20260003', '系统通知', '科室会议通知：本周五下午3点', 1, 'system', '2025-11-20 09:00:00');
INSERT INTO `notifications` VALUES (412, 'D20260004', '排班提醒', '您今日有6位患者预约', 1, 'system', '2025-09-10 07:30:00');
INSERT INTO `notifications` VALUES (413, 'D20260004', '患者评价通知', '您本周收到8条好评', 1, 'system', '2025-09-25 15:00:00');
INSERT INTO `notifications` VALUES (414, 'D20260004', '排班变更通知', '您下周四的排班已调整', 1, 'system', '2025-10-15 14:00:00');
INSERT INTO `notifications` VALUES (415, 'D20260004', '系统通知', '医疗质量安全会议通知', 1, 'system', '2025-11-05 10:00:00');
INSERT INTO `notifications` VALUES (416, 'D20260004', '患者咨询通知', '您有2条新的患者咨询', 1, 'system', '2025-11-22 09:00:00');
INSERT INTO `notifications` VALUES (417, 'D20260005', '排班提醒', '您今日有8位患者预约', 1, 'system', '2025-09-12 07:30:00');
INSERT INTO `notifications` VALUES (418, 'D20260005', '药品库存提醒', '急救药品库存需补充', 1, 'system', '2025-10-01 10:00:00');
INSERT INTO `notifications` VALUES (419, 'D20260005', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-10-18 11:00:00');
INSERT INTO `notifications` VALUES (420, 'D20260005', '排班提醒', '您今日夜班，请做好准备', 1, 'system', '2025-11-10 16:00:00');
INSERT INTO `notifications` VALUES (421, 'D20260005', '系统通知', '急诊科设备维护通知', 1, 'system', '2025-12-05 09:00:00');
INSERT INTO `notifications` VALUES (422, 'D20260006', '排班提醒', '您今日有4位患者预约', 1, 'system', '2025-09-15 07:30:00');
INSERT INTO `notifications` VALUES (423, 'D20260006', '患者咨询通知', '您有1条新的患者咨询', 1, 'system', '2025-09-28 10:00:00');
INSERT INTO `notifications` VALUES (424, 'D20260006', '疫苗库存提醒', '流感疫苗库存充足，可预约接种', 1, 'system', '2025-10-15 09:00:00');
INSERT INTO `notifications` VALUES (425, 'D20260006', '排班变更通知', '您下周一上午的排班已调整', 1, 'system', '2025-11-08 14:00:00');
INSERT INTO `notifications` VALUES (426, 'D20260006', '患者评价通知', '您本周收到6条好评', 1, 'system', '2025-11-25 15:00:00');
INSERT INTO `notifications` VALUES (427, 'D20260007', '排班提醒', '您今日有5位患者预约', 1, 'system', '2025-09-18 07:30:00');
INSERT INTO `notifications` VALUES (428, 'D20260007', '患者评价通知', '您收到一条新的患者评价，5星', 1, 'system', '2025-10-05 10:00:00');
INSERT INTO `notifications` VALUES (429, 'D20260007', '系统通知', '心血管疾病诊疗规范培训通知', 1, 'system', '2025-10-28 09:00:00');
INSERT INTO `notifications` VALUES (430, 'D20260007', '排班提醒', '您今日有专家门诊', 1, 'system', '2025-11-15 07:30:00');
INSERT INTO `notifications` VALUES (431, 'D20260007', '患者咨询通知', '您有2条新的患者咨询', 1, 'system', '2025-12-02 10:00:00');
INSERT INTO `notifications` VALUES (432, 'D20260008', '排班提醒', '您今日有3位患者预约', 1, 'system', '2025-09-20 07:30:00');
INSERT INTO `notifications` VALUES (433, 'D20260008', '药品到货通知', '您常用的黄体酮已到货', 1, 'system', '2025-10-08 09:00:00');
INSERT INTO `notifications` VALUES (434, 'D20260008', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-10-22 14:00:00');
INSERT INTO `notifications` VALUES (435, 'D20260008', '排班变更通知', '您下周三下午的排班已调整', 1, 'system', '2025-11-12 11:00:00');
INSERT INTO `notifications` VALUES (436, 'D20260008', '系统通知', '妇产科质控会议通知', 1, 'system', '2025-12-10 10:00:00');
INSERT INTO `notifications` VALUES (437, 'D20260009', '排班提醒', '您今日有6位患者预约', 1, 'system', '2025-09-22 07:30:00');
INSERT INTO `notifications` VALUES (438, 'D20260009', '患者咨询通知', '您有3条新的患者咨询', 1, 'system', '2025-10-12 09:00:00');
INSERT INTO `notifications` VALUES (439, 'D20260009', '药品缺货提醒', '您开具的氯雷他定暂时缺货', 1, 'system', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (440, 'D20260009', '排班提醒', '您今日门诊患者较多', 1, 'system', '2025-11-18 07:30:00');
INSERT INTO `notifications` VALUES (441, 'D20260009', '患者评价通知', '您本周收到7条好评', 1, 'system', '2025-12-05 15:00:00');
INSERT INTO `notifications` VALUES (442, 'D20260010', '排班提醒', '您今日有4位患者预约', 1, 'system', '2025-09-25 07:30:00');
INSERT INTO `notifications` VALUES (443, 'D20260010', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-10-18 11:00:00');
INSERT INTO `notifications` VALUES (444, 'D20260010', '排班变更通知', '您下周二下午的排班已调整', 1, 'system', '2025-11-08 14:00:00');
INSERT INTO `notifications` VALUES (445, 'D20260010', '系统通知', '外科手术技能培训通知', 1, 'system', '2025-11-28 09:00:00');
INSERT INTO `notifications` VALUES (446, 'D20260010', '患者咨询通知', '您有1条新的患者咨询', 1, 'system', '2025-12-15 10:00:00');
INSERT INTO `notifications` VALUES (447, 'D20260011', '排班提醒', '您今日有5位患者预约', 1, 'system', '2025-09-28 07:30:00');
INSERT INTO `notifications` VALUES (448, 'D20260011', '药品到货通知', '您常用的他克莫司已到货', 1, 'system', '2025-10-20 09:00:00');
INSERT INTO `notifications` VALUES (449, 'D20260011', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-11-05 10:00:00');
INSERT INTO `notifications` VALUES (450, 'D20260011', '排班提醒', '您今日有专家门诊', 1, 'system', '2025-11-22 07:30:00');
INSERT INTO `notifications` VALUES (451, 'D20260011', '患者咨询通知', '您有2条新的患者咨询', 1, 'system', '2025-12-08 10:00:00');
INSERT INTO `notifications` VALUES (452, 'D20260012', '排班提醒', '您今日有3位患者预约', 1, 'system', '2025-10-01 07:30:00');
INSERT INTO `notifications` VALUES (453, 'D20260012', '患者评价通知', '您本周收到5条好评', 1, 'system', '2025-10-15 15:00:00');
INSERT INTO `notifications` VALUES (454, 'D20260012', '排班变更通知', '您下周五的排班已调整', 1, 'system', '2025-11-01 14:00:00');
INSERT INTO `notifications` VALUES (455, 'D20260012', '系统通知', '五官科设备维护通知', 1, 'system', '2025-11-20 09:00:00');
INSERT INTO `notifications` VALUES (456, 'D20260012', '患者咨询通知', '您有1条新的患者咨询', 1, 'system', '2025-12-12 10:00:00');
INSERT INTO `notifications` VALUES (457, 'D20260013', '排班提醒', '您今日有4位患者预约', 1, 'system', '2025-10-05 07:30:00');
INSERT INTO `notifications` VALUES (458, 'D20260013', '药品库存提醒', '您常用的洛索洛芬钠库存不足', 1, 'system', '2025-10-25 09:00:00');
INSERT INTO `notifications` VALUES (459, 'D20260013', '患者评价通知', '您收到一条新的患者评价', 1, 'system', '2025-11-10 11:00:00');
INSERT INTO `notifications` VALUES (460, 'D20260013', '排班提醒', '您今日有手术安排', 1, 'system', '2025-11-28 07:30:00');
INSERT INTO `notifications` VALUES (461, 'D20260013', '系统通知', '外科病例讨论会通知', 1, 'system', '2025-12-18 10:00:00');
INSERT INTO `notifications` VALUES (462, 'D20260014', '排班提醒', '您今日有6位患者预约', 1, 'system', '2025-10-08 07:30:00');
INSERT INTO `notifications` VALUES (463, 'D20260014', '患者咨询通知', '您有2条新的患者咨询', 1, 'system', '2025-10-28 09:00:00');
INSERT INTO `notifications` VALUES (464, 'D20260014', '疫苗库存提醒', '儿童疫苗库存充足', 1, 'system', '2025-11-12 10:00:00');
INSERT INTO `notifications` VALUES (465, 'D20260014', '排班变更通知', '您下周四上午的排班已调整', 1, 'system', '2025-12-01 14:00:00');
INSERT INTO `notifications` VALUES (466, 'D20260014', '患者评价通知', '您本周收到6条好评', 1, 'system', '2025-12-15 15:00:00');
INSERT INTO `notifications` VALUES (467, 'D20260015', '排班提醒', '您今日有5位患者预约', 1, 'system', '2025-10-12 07:30:00');
INSERT INTO `notifications` VALUES (468, 'D20260015', '患者评价通知', '您收到一条新的患者评价，5星', 1, 'system', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (469, 'D20260015', '系统通知', '外科质控会议通知', 1, 'system', '2025-11-18 09:00:00');
INSERT INTO `notifications` VALUES (470, 'D20260015', '排班提醒', '您今日有专家门诊', 1, 'system', '2025-12-05 07:30:00');
INSERT INTO `notifications` VALUES (471, 'D20260015', '患者咨询通知', '您有3条新的患者咨询', 1, 'system', '2025-12-20 10:00:00');
INSERT INTO `notifications` VALUES (472, 'A20260001', '审批通知', '有3条新用户注册申请待审批', 1, 'system', '2025-09-05 09:00:00');
INSERT INTO `notifications` VALUES (473, 'A20260001', '数据备份通知', '本月数据备份已完成，请确认', 1, 'system', '2025-10-01 10:00:00');
INSERT INTO `notifications` VALUES (474, 'A20260001', '系统日志通知', '系统运行日志已生成，请查阅', 1, 'system', '2025-11-01 09:00:00');
INSERT INTO `notifications` VALUES (475, 'A20260001', '审批通知', '有5条退款申请待审批', 1, 'system', '2025-12-01 10:00:00');
INSERT INTO `notifications` VALUES (476, 'A20260001', '数据统计通知', '本月就诊数据统计已生成', 1, 'system', '2026-01-01 09:00:00');
INSERT INTO `notifications` VALUES (477, 'A20260001', '系统维护通知', '系统将于2月1日02:00-04:00进行维护', 1, 'system', '2026-01-30 16:00:00');
INSERT INTO `notifications` VALUES (478, 'A20260001', '审批通知', '有2条新药品审批待处理', 1, 'system', '2026-02-15 10:00:00');
INSERT INTO `notifications` VALUES (479, 'A20260001', '数据备份通知', '年度数据备份已完成', 1, 'system', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (480, 'A20260002', '审批通知', '有4条退费申请待审批', 1, 'system', '2025-09-15 10:00:00');
INSERT INTO `notifications` VALUES (481, 'A20260002', '系统通知', '校医院设备维护计划通知', 1, 'system', '2025-10-15 09:00:00');
INSERT INTO `notifications` VALUES (482, 'A20260002', '数据统计通知', '季度就诊数据统计已生成', 1, 'system', '2025-11-15 10:00:00');
INSERT INTO `notifications` VALUES (483, 'A20260002', '审批通知', '有3条新药申请待审批', 1, 'system', '2025-12-15 09:00:00');
INSERT INTO `notifications` VALUES (484, 'A20260002', '系统维护通知', '系统将于1月10日02:00-04:00维护', 1, 'system', '2026-01-09 16:00:00');
INSERT INTO `notifications` VALUES (485, 'A20260002', '数据备份通知', '本月数据备份已完成', 1, 'system', '2026-02-01 10:00:00');
INSERT INTO `notifications` VALUES (486, 'A20260003', '审批通知', '有2条新用户注册申请', 1, 'system', '2025-09-25 09:00:00');
INSERT INTO `notifications` VALUES (487, 'A20260003', '系统通知', '校医院药品库存盘点通知', 1, 'system', '2025-10-25 10:00:00');
INSERT INTO `notifications` VALUES (488, 'A20260003', '数据统计通知', '年度就诊数据统计已生成', 1, 'system', '2025-12-31 09:00:00');
INSERT INTO `notifications` VALUES (489, 'A20260003', '审批通知', '有6条退款申请待审批', 1, 'system', '2026-01-25 10:00:00');
INSERT INTO `notifications` VALUES (490, 'A20260004', '系统通知', '校医院信息系统升级通知', 1, 'system', '2025-11-05 09:00:00');
INSERT INTO `notifications` VALUES (491, 'A20260004', '数据备份通知', '本周数据备份已完成', 1, 'system', '2025-12-05 10:00:00');
INSERT INTO `notifications` VALUES (492, 'A20260004', '审批通知', '有3条新药审批待处理', 1, 'system', '2026-02-10 09:00:00');
INSERT INTO `notifications` VALUES (493, 'A20260005', '系统通知', '校医院年终总结会议通知', 1, 'system', '2025-12-20 10:00:00');
INSERT INTO `notifications` VALUES (494, 'A20260005', '数据统计通知', '月度就诊数据统计已生成', 1, 'system', '2026-01-20 09:00:00');
INSERT INTO `notifications` VALUES (495, 'A20260006', '审批通知', '有4条新用户注册申请', 1, 'system', '2025-10-10 10:00:00');
INSERT INTO `notifications` VALUES (496, 'A20260006', '系统维护通知', '系统将于3月1日02:00-04:00维护', 1, 'system', '2026-02-28 16:00:00');
INSERT INTO `notifications` VALUES (497, 'A20260007', '数据备份通知', '本周数据备份已完成', 1, 'system', '2025-11-10 09:00:00');
INSERT INTO `notifications` VALUES (498, 'A20260007', '审批通知', '有2条退费申请待审批', 1, 'system', '2025-12-10 10:00:00');
INSERT INTO `notifications` VALUES (499, 'A20260008', '系统通知', '校医院春节值班安排通知', 1, 'system', '2026-01-28 09:00:00');
INSERT INTO `notifications` VALUES (500, 'A20260009', '数据统计通知', '本月就诊数据统计已生成', 1, 'system', '2026-02-20 10:00:00');
INSERT INTO `notifications` VALUES (501, 'A20260010', '审批通知', '有5条新药申请待审批', 1, 'system', '2026-03-15 09:00:00');
INSERT INTO `notifications` VALUES (502, NULL, '系统维护通知', '校医院APP将于今晚23:00至次日01:00进行系统维护，期间无法使用，请谅解', 0, 'final', '2025-09-01 10:00:00');
INSERT INTO `notifications` VALUES (503, NULL, '版本更新通知', '校医院APP新版本v2.0已发布，新增在线问诊功能，请及时更新', 0, 'final', '2025-09-10 09:00:00');
INSERT INTO `notifications` VALUES (504, NULL, '健康科普', '秋季气温变化大，请注意添衣保暖，预防感冒', 0, 'final', '2025-09-15 08:00:00');
INSERT INTO `notifications` VALUES (505, NULL, '假期门诊安排', '国庆节假期（10月1日-10月7日）校医院正常开诊，急诊24小时接诊', 0, 'final', '2025-09-25 10:00:00');
INSERT INTO `notifications` VALUES (506, NULL, '疫苗通知', '流感疫苗已到货，请有需要的师生通过APP预约接种', 0, 'final', '2025-10-08 09:00:00');
INSERT INTO `notifications` VALUES (507, NULL, '系统维护通知', '系统将于10月15日02:00-04:00进行数据库升级维护', 0, 'final', '2025-10-12 10:00:00');
INSERT INTO `notifications` VALUES (508, NULL, '健康讲座', '本周五下午3点，校医院举办高血压防治健康讲座，欢迎参加', 0, 'final', '2025-10-20 09:00:00');
INSERT INTO `notifications` VALUES (509, NULL, '功能更新', '校医院APP新增体检报告在线查询功能，历史报告可查看', 0, 'final', '2025-10-25 10:00:00');
INSERT INTO `notifications` VALUES (510, NULL, '冬季健康提示', '冬季是流感高发期，建议佩戴口罩，勤洗手，保持室内通风', 0, 'final', '2025-11-01 08:00:00');
INSERT INTO `notifications` VALUES (511, NULL, '系统维护通知', '系统将于11月10日01:00-03:00进行例行维护', 0, 'final', '2025-11-05 10:00:00');
INSERT INTO `notifications` VALUES (512, NULL, '疫苗通知', 'HPV疫苗第二针接种提醒，请已接种第一针的师生按时接种', 0, 'final', '2025-11-10 09:00:00');
INSERT INTO `notifications` VALUES (513, NULL, '健康讲座', '下周三下午2点，校医院举办糖尿病防治健康讲座', 0, 'final', '2025-11-15 10:00:00');
INSERT INTO `notifications` VALUES (514, NULL, '系统公告', '校医院开通线上支付功能，支持微信、支付宝支付挂号费和药费', 0, 'final', '2025-11-20 09:00:00');
INSERT INTO `notifications` VALUES (515, NULL, '冬季养生', '冬季干燥，请注意多饮水，适当运动，增强免疫力', 0, 'final', '2025-12-01 08:00:00');
INSERT INTO `notifications` VALUES (516, NULL, '系统维护通知', '系统将于12月5日02:00-04:00进行维护', 0, 'final', '2025-12-02 10:00:00');
INSERT INTO `notifications` VALUES (517, NULL, '假期门诊安排', '元旦假期（1月1日-1月3日）校医院正常开诊', 0, 'final', '2025-12-25 10:00:00');
INSERT INTO `notifications` VALUES (518, NULL, '年终健康总结', '年度体检报告已生成，请登录APP查看', 0, 'final', '2025-12-28 09:00:00');
INSERT INTO `notifications` VALUES (519, NULL, '新年祝福', '校医院祝全体师生新年快乐，身体健康', 0, 'final', '2026-01-01 00:00:00');
INSERT INTO `notifications` VALUES (520, NULL, '系统维护通知', '系统将于1月8日02:00-04:00进行维护', 0, 'final', '2026-01-05 10:00:00');
INSERT INTO `notifications` VALUES (521, NULL, '健康科普', '冬季心脑血管疾病高发，请注意保暖，规律作息', 0, 'final', '2026-01-10 08:00:00');
INSERT INTO `notifications` VALUES (522, NULL, '疫苗通知', '新冠疫苗加强针已开放预约，请符合条件的师生预约接种', 0, 'final', '2026-01-15 09:00:00');
INSERT INTO `notifications` VALUES (523, NULL, '功能更新', '校医院APP新增在线复诊功能，慢性病患者可线上复诊', 0, 'final', '2026-01-20 10:00:00');
INSERT INTO `notifications` VALUES (524, NULL, '假期门诊安排', '春节假期（2月10日-2月17日）校医院急诊24小时开放', 0, 'final', '2026-01-25 10:00:00');
INSERT INTO `notifications` VALUES (525, NULL, '春节祝福', '校医院祝全体师生春节快乐，阖家幸福', 0, 'final', '2026-02-10 00:00:00');
INSERT INTO `notifications` VALUES (526, NULL, '系统维护通知', '系统将于2月20日02:00-04:00进行维护', 0, 'final', '2026-02-15 10:00:00');
INSERT INTO `notifications` VALUES (527, NULL, '健康科普', '春节后调整饮食，多吃蔬菜水果，恢复规律作息', 0, 'final', '2026-02-18 08:00:00');
INSERT INTO `notifications` VALUES (528, NULL, '疫苗通知', '乙肝疫苗补种通知，请未接种的师生及时预约', 0, 'final', '2026-02-22 09:00:00');
INSERT INTO `notifications` VALUES (529, NULL, '健康讲座', '本周五下午3点，校医院举办春季传染病预防健康讲座', 0, 'final', '2026-02-25 10:00:00');
INSERT INTO `notifications` VALUES (530, NULL, '系统公告', '校医院开通线上预约挂号功能，可提前7天预约', 0, 'final', '2026-03-01 09:00:00');
INSERT INTO `notifications` VALUES (531, NULL, '系统维护通知', '系统将于3月5日02:00-04:00进行维护', 0, 'final', '2026-03-02 10:00:00');
INSERT INTO `notifications` VALUES (532, NULL, '健康科普', '春季过敏高发期，过敏体质人群请注意防护', 0, 'final', '2026-03-08 08:00:00');
INSERT INTO `notifications` VALUES (533, NULL, '女神节活动', '三八妇女节当天，校医院妇科门诊免挂号费', 0, 'final', '2026-03-07 09:00:00');
INSERT INTO `notifications` VALUES (534, NULL, '疫苗通知', '麻疹疫苗查漏补种通知，请适龄师生及时接种', 0, 'final', '2026-03-10 10:00:00');
INSERT INTO `notifications` VALUES (535, NULL, '世界睡眠日', '3月21日是世界睡眠日，校医院举办睡眠健康咨询活动', 0, 'final', '2026-03-15 09:00:00');
INSERT INTO `notifications` VALUES (536, NULL, '系统维护通知', '系统将于3月20日02:00-04:00进行维护', 0, 'final', '2026-03-18 10:00:00');
INSERT INTO `notifications` VALUES (537, NULL, '健康科普', '春季运动注意事项：充分热身，循序渐进，避免受伤', 0, 'final', '2026-03-22 08:00:00');
INSERT INTO `notifications` VALUES (538, NULL, '功能更新', '校医院APP新增家庭成员管理功能，可为家人预约挂号', 0, 'final', '2026-03-25 10:00:00');
INSERT INTO `notifications` VALUES (539, NULL, '世界防治结核病日', '3月24日是世界防治结核病日，校医院开展义诊活动', 0, 'final', '2026-03-23 09:00:00');
INSERT INTO `notifications` VALUES (540, NULL, '假期门诊安排', '清明节假期（4月4日-4月6日）校医院正常开诊', 0, 'final', '2026-03-28 10:00:00');
INSERT INTO `notifications` VALUES (541, NULL, '系统维护通知', '系统将于4月1日02:00-04:00进行维护', 0, 'final', '2026-03-30 10:00:00');
INSERT INTO `notifications` VALUES (542, NULL, '健康科普', '春季注意饮食卫生，预防肠道传染病', 0, 'final', '2026-04-01 08:00:00');
INSERT INTO `notifications` VALUES (543, NULL, '系统通知', '校医院APP使用满意度调查，欢迎填写', 0, 'final', '2025-10-01 09:00:00');
INSERT INTO `notifications` VALUES (544, NULL, '系统通知', '校医院开通夜间门诊（17:00-20:00），方便师生就诊', 0, 'final', '2025-11-01 10:00:00');
INSERT INTO `notifications` VALUES (545, NULL, '系统通知', '校医院与三甲医院建立远程会诊系统', 0, 'final', '2025-12-01 09:00:00');
INSERT INTO `notifications` VALUES (546, NULL, '系统通知', '校医院新增中医科门诊，每周二、四上午开诊', 0, 'final', '2026-01-05 10:00:00');
INSERT INTO `notifications` VALUES (547, NULL, '系统通知', '校医院开通电子发票功能，可在线下载打印', 0, 'final', '2026-02-01 09:00:00');
INSERT INTO `notifications` VALUES (548, NULL, '系统通知', '校医院开展学雷锋义诊活动，3月5日全天免挂号费', 0, 'final', '2026-03-01 10:00:00');
INSERT INTO `notifications` VALUES (549, NULL, '系统通知', '校医院新增心理咨询门诊，每周三下午开诊', 0, 'final', '2026-03-15 09:00:00');
INSERT INTO `notifications` VALUES (550, NULL, '系统通知', '校医院APP累计注册用户突破10000人，感谢支持', 0, 'final', '2026-03-20 10:00:00');
INSERT INTO `notifications` VALUES (551, NULL, '系统通知', '校医院2026年第一季度服务满意度调查，欢迎参与', 0, 'final', '2026-03-25 09:00:00');
INSERT INTO `notifications` VALUES (552, NULL, '健康科普', '秋季腹泻高发期，注意饮食卫生，饭前便后勤洗手', 0, 'final', '2025-09-20 08:00:00');
INSERT INTO `notifications` VALUES (553, NULL, '系统维护通知', '系统将于9月25日02:00-04:00进行安全加固', 0, 'final', '2025-09-22 10:00:00');
INSERT INTO `notifications` VALUES (554, NULL, '健康讲座', '世界心脏日健康讲座，9月29日下午2点', 0, 'final', '2025-09-24 09:00:00');
INSERT INTO `notifications` VALUES (555, NULL, '疫苗通知', '肺炎疫苗已到货，建议老年人及慢性病患者接种', 0, 'final', '2025-10-15 10:00:00');
INSERT INTO `notifications` VALUES (556, NULL, '系统公告', '校医院开通线上投诉建议渠道，欢迎反馈意见', 0, 'final', '2025-10-18 09:00:00');
INSERT INTO `notifications` VALUES (557, NULL, '健康科普', '世界精神卫生日，关注心理健康，学会减压', 0, 'final', '2025-10-10 08:00:00');
INSERT INTO `notifications` VALUES (558, NULL, '系统维护通知', '系统将于10月28日02:00-04:00进行维护', 0, 'final', '2025-10-25 10:00:00');
INSERT INTO `notifications` VALUES (559, NULL, '健康讲座', '骨质疏松防治健康讲座，11月5日下午3点', 0, 'final', '2025-10-30 09:00:00');
INSERT INTO `notifications` VALUES (560, NULL, '功能更新', '校医院APP新增用药提醒功能，可设置服药闹钟', 0, 'final', '2025-11-05 10:00:00');
INSERT INTO `notifications` VALUES (561, NULL, '疫苗通知', '带状疱疹疫苗已到货，适合50岁以上人群接种', 0, 'final', '2025-11-12 09:00:00');
INSERT INTO `notifications` VALUES (562, NULL, '健康科普', '世界糖尿病日，关注血糖健康，定期监测', 0, 'final', '2025-11-14 08:00:00');
INSERT INTO `notifications` VALUES (563, NULL, '系统维护通知', '系统将于11月22日02:00-04:00进行维护', 0, 'final', '2025-11-18 10:00:00');
INSERT INTO `notifications` VALUES (564, NULL, '健康讲座', '慢阻肺防治健康讲座，11月20日下午2点', 0, 'final', '2025-11-15 09:00:00');
INSERT INTO `notifications` VALUES (565, NULL, '系统公告', '校医院开通检验报告在线查询功能', 0, 'final', '2025-11-25 10:00:00');
INSERT INTO `notifications` VALUES (566, NULL, '健康科普', '世界艾滋病日，知艾防艾，共享健康', 0, 'final', '2025-12-01 08:00:00');
INSERT INTO `notifications` VALUES (567, NULL, '系统维护通知', '系统将于12月12日02:00-04:00进行维护', 0, 'final', '2025-12-08 10:00:00');
INSERT INTO `notifications` VALUES (568, NULL, '健康讲座', '冬季呼吸道疾病预防讲座，12月10日下午3点', 0, 'final', '2025-12-05 09:00:00');
INSERT INTO `notifications` VALUES (569, NULL, '疫苗通知', '水痘疫苗补种通知，请未接种的师生及时预约', 0, 'final', '2025-12-15 10:00:00');
INSERT INTO `notifications` VALUES (570, NULL, '功能更新', '校医院APP新增电子健康档案功能', 0, 'final', '2025-12-18 09:00:00');
INSERT INTO `notifications` VALUES (571, NULL, '健康科普', '冬至养生，注意保暖，适当进补', 0, 'final', '2025-12-22 08:00:00');
INSERT INTO `notifications` VALUES (572, NULL, '系统维护通知', '系统将于12月28日02:00-04:00进行年终维护', 0, 'final', '2025-12-26 10:00:00');
INSERT INTO `notifications` VALUES (573, NULL, '系统公告', '校医院2025年度工作总结及2026年工作计划', 0, 'final', '2025-12-30 09:00:00');
INSERT INTO `notifications` VALUES (574, NULL, '健康科普', '元旦假期健康提示，注意饮食节制', 0, 'final', '2026-01-01 08:00:00');
INSERT INTO `notifications` VALUES (575, NULL, '系统维护通知', '系统将于1月12日02:00-04:00进行维护', 0, 'final', '2026-01-08 10:00:00');
INSERT INTO `notifications` VALUES (576, NULL, '健康讲座', '冬季养生健康讲座，1月15日下午2点', 0, 'final', '2026-01-10 09:00:00');
INSERT INTO `notifications` VALUES (577, NULL, '疫苗通知', '甲肝疫苗接种通知，请适龄师生预约', 0, 'final', '2026-01-18 10:00:00');
INSERT INTO `notifications` VALUES (578, NULL, '功能更新', '校医院APP新增健康资讯推送功能', 0, 'final', '2026-01-22 09:00:00');
INSERT INTO `notifications` VALUES (579, NULL, '健康科普', '大寒节气养生，注意防寒保暖', 0, 'final', '2026-01-20 08:00:00');
INSERT INTO `notifications` VALUES (580, NULL, '系统维护通知', '系统将于1月28日02:00-04:00进行维护', 0, 'final', '2026-01-25 10:00:00');
INSERT INTO `notifications` VALUES (581, NULL, '系统公告', '校医院春节值班安排已发布，请查看', 0, 'final', '2026-01-30 09:00:00');
INSERT INTO `notifications` VALUES (582, NULL, '健康科普', '春节饮食健康提示，少油少盐少糖', 0, 'final', '2026-02-05 08:00:00');
INSERT INTO `notifications` VALUES (583, NULL, '系统维护通知', '系统将于2月8日02:00-04:00进行维护', 0, 'final', '2026-02-03 10:00:00');
INSERT INTO `notifications` VALUES (584, NULL, '健康讲座', '春节后健康调理讲座，2月22日下午3点', 0, 'final', '2026-02-18 09:00:00');
INSERT INTO `notifications` VALUES (585, NULL, '疫苗通知', '乙脑疫苗接种通知，请适龄儿童接种', 0, 'final', '2026-02-20 10:00:00');
INSERT INTO `notifications` VALUES (586, NULL, '功能更新', '校医院APP新增健康风险评估功能', 0, 'final', '2026-02-25 09:00:00');
INSERT INTO `notifications` VALUES (587, NULL, '健康科普', '雨水节气养生，注意健脾祛湿', 0, 'final', '2026-02-18 08:00:00');
INSERT INTO `notifications` VALUES (588, NULL, '系统维护通知', '系统将于2月28日02:00-04:00进行维护', 0, 'final', '2026-02-25 10:00:00');
INSERT INTO `notifications` VALUES (589, NULL, '系统公告', '校医院春季体检预约通道已开启', 0, 'final', '2026-03-03 09:00:00');
INSERT INTO `notifications` VALUES (590, NULL, '健康科普', '惊蛰节气养生，注意预防春困', 0, 'final', '2026-03-05 08:00:00');
INSERT INTO `notifications` VALUES (591, NULL, '系统维护通知', '系统将于3月12日02:00-04:00进行维护', 0, 'final', '2026-03-08 10:00:00');
INSERT INTO `notifications` VALUES (592, NULL, '健康讲座', '春季养肝健康讲座，3月18日下午2点', 0, 'final', '2026-03-12 09:00:00');
INSERT INTO `notifications` VALUES (593, NULL, '疫苗通知', '流脑疫苗接种通知，请适龄师生接种', 0, 'final', '2026-03-18 10:00:00');
INSERT INTO `notifications` VALUES (594, NULL, '功能更新', '校医院APP新增在线续方功能', 0, 'final', '2026-03-22 09:00:00');
INSERT INTO `notifications` VALUES (595, NULL, '健康科普', '春分节气养生，注意阴阳平衡', 0, 'final', '2026-03-20 08:00:00');
INSERT INTO `notifications` VALUES (596, NULL, '系统维护通知', '系统将于3月28日02:00-04:00进行维护', 0, 'final', '2026-03-25 10:00:00');
INSERT INTO `notifications` VALUES (597, NULL, '系统公告', '校医院清明节假期门诊安排已发布', 0, 'final', '2026-03-30 09:00:00');
INSERT INTO `notifications` VALUES (598, NULL, '健康科普', '清明节气养生，注意防过敏', 0, 'final', '2026-04-02 08:00:00');
INSERT INTO `notifications` VALUES (599, NULL, '系统维护通知', '系统将于4月5日02:00-04:00进行维护', 0, 'final', '2026-04-03 10:00:00');
INSERT INTO `notifications` VALUES (600, NULL, '健康讲座', '春季常见病预防讲座，4月8日下午2点', 0, 'final', '2026-04-01 09:00:00');
INSERT INTO `notifications` VALUES (601, NULL, '系统公告', '校医院APP用户数突破15000人，感谢支持', 0, 'final', '2026-04-01 10:00:00');

-- ----------------------------
-- Table structure for prescription_items
-- ----------------------------
DROP TABLE IF EXISTS `prescription_items`;
CREATE TABLE `prescription_items`  (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `appointment_id` int NOT NULL,
  `medicine_id` int NOT NULL,
  `dosage` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `quantity` int NULL DEFAULT 1,
  `instructions` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`item_id`) USING BTREE,
  INDEX `appointment_id`(`appointment_id` ASC) USING BTREE,
  INDEX `medicine_id`(`medicine_id` ASC) USING BTREE,
  CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `prescription_items_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicines_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prescription_items
-- ----------------------------

-- ----------------------------
-- Table structure for schedules
-- ----------------------------
DROP TABLE IF EXISTS `schedules`;
CREATE TABLE `schedules`  (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `max_appointments` int NULL DEFAULT 15,
  `status` enum('available','canceled') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'available',
  PRIMARY KEY (`schedule_id`) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1060 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of schedules
-- ----------------------------
INSERT INTO `schedules` VALUES (707, 'D20260001', '2025-09-01', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (708, 'D20260002', '2025-09-01', '13:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (709, 'D20260003', '2025-09-02', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (710, 'D20260004', '2025-09-02', '14:00:00', '18:00:00', 15, 'canceled');
INSERT INTO `schedules` VALUES (711, 'D20260005', '2025-09-03', '08:00:00', '11:30:00', 8, 'available');
INSERT INTO `schedules` VALUES (712, 'D20260006', '2025-09-03', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (713, 'D20260007', '2025-09-04', '09:30:00', '12:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (714, 'D20260008', '2025-09-04', '13:00:00', '16:30:00', 12, 'available');
INSERT INTO `schedules` VALUES (715, 'D20260009', '2025-09-05', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (716, 'D20260010', '2025-09-05', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (717, 'D20260011', '2025-09-06', '09:00:00', '12:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (718, 'D20260012', '2025-09-06', '13:30:00', '17:00:00', 14, 'canceled');
INSERT INTO `schedules` VALUES (719, 'D20260013', '2025-09-07', '08:30:00', '12:30:00', 12, 'available');
INSERT INTO `schedules` VALUES (720, 'D20260014', '2025-09-07', '13:00:00', '16:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (721, 'D20260015', '2025-09-08', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (722, 'D20260001', '2025-09-08', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (723, 'D20260002', '2025-09-09', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (724, 'D20260003', '2025-09-09', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (725, 'D20260004', '2025-09-10', '09:00:00', '12:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (726, 'D20260005', '2025-09-10', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (727, 'D20260006', '2025-09-11', '08:30:00', '12:30:00', 12, 'canceled');
INSERT INTO `schedules` VALUES (728, 'D20260007', '2025-09-11', '13:00:00', '16:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (729, 'D20260008', '2025-09-12', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (730, 'D20260009', '2025-09-12', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (731, 'D20260010', '2025-09-13', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (732, 'D20260011', '2025-09-13', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (733, 'D20260012', '2025-09-14', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (734, 'D20260013', '2025-09-14', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (735, 'D20260014', '2025-09-15', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (736, 'D20260015', '2025-09-15', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (737, 'D20260001', '2025-09-16', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (738, 'D20260002', '2025-09-16', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (739, 'D20260003', '2025-09-17', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (740, 'D20260004', '2025-09-17', '13:30:00', '17:30:00', 15, 'canceled');
INSERT INTO `schedules` VALUES (741, 'D20260005', '2025-09-18', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (742, 'D20260006', '2025-09-18', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (743, 'D20260007', '2025-09-19', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (744, 'D20260008', '2025-09-19', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (745, 'D20260009', '2025-09-20', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (746, 'D20260010', '2025-09-20', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (747, 'D20260011', '2025-09-21', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (748, 'D20260012', '2025-09-21', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (749, 'D20260013', '2025-09-22', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (750, 'D20260014', '2025-09-22', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (751, 'D20260015', '2025-09-23', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (752, 'D20260001', '2025-09-23', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (753, 'D20260002', '2025-09-24', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (754, 'D20260003', '2025-09-24', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (755, 'D20260004', '2025-09-25', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (756, 'D20260005', '2025-09-25', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (757, 'D20260006', '2025-09-26', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (758, 'D20260007', '2025-09-26', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (759, 'D20260008', '2025-09-27', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (760, 'D20260009', '2025-09-27', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (761, 'D20260010', '2025-09-28', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (762, 'D20260011', '2025-09-28', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (763, 'D20260012', '2025-09-29', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (764, 'D20260013', '2025-09-29', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (765, 'D20260014', '2025-09-30', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (766, 'D20260015', '2025-09-30', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (767, 'D20260001', '2025-10-01', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (768, 'D20260002', '2025-10-01', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (769, 'D20260003', '2025-10-02', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (770, 'D20260004', '2025-10-02', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (771, 'D20260005', '2025-10-03', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (772, 'D20260006', '2025-10-03', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (773, 'D20260007', '2025-10-04', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (774, 'D20260008', '2025-10-04', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (775, 'D20260009', '2025-10-05', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (776, 'D20260010', '2025-10-05', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (777, 'D20260011', '2025-10-06', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (778, 'D20260012', '2025-10-06', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (779, 'D20260013', '2025-10-07', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (780, 'D20260014', '2025-10-07', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (781, 'D20260015', '2025-10-08', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (782, 'D20260001', '2025-10-08', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (783, 'D20260002', '2025-10-09', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (784, 'D20260003', '2025-10-09', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (785, 'D20260004', '2025-10-10', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (786, 'D20260005', '2025-10-10', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (787, 'D20260006', '2025-10-11', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (788, 'D20260007', '2025-10-11', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (789, 'D20260008', '2025-10-12', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (790, 'D20260009', '2025-10-12', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (791, 'D20260010', '2025-10-13', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (792, 'D20260011', '2025-10-13', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (793, 'D20260012', '2025-10-14', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (794, 'D20260013', '2025-10-14', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (795, 'D20260014', '2025-10-15', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (796, 'D20260015', '2025-10-15', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (797, 'D20260001', '2025-10-16', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (798, 'D20260002', '2025-10-16', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (799, 'D20260003', '2025-10-17', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (800, 'D20260004', '2025-10-17', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (801, 'D20260005', '2025-10-18', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (802, 'D20260006', '2025-10-18', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (803, 'D20260007', '2025-10-19', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (804, 'D20260008', '2025-10-19', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (805, 'D20260009', '2025-10-20', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (806, 'D20260010', '2025-10-20', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (807, 'D20260011', '2025-10-21', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (808, 'D20260012', '2025-10-21', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (809, 'D20260013', '2025-10-22', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (810, 'D20260014', '2025-10-22', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (811, 'D20260015', '2025-10-23', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (812, 'D20260001', '2025-10-23', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (813, 'D20260002', '2025-10-24', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (814, 'D20260003', '2025-10-24', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (815, 'D20260004', '2025-10-25', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (816, 'D20260005', '2025-10-25', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (817, 'D20260006', '2025-10-26', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (818, 'D20260007', '2025-10-26', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (819, 'D20260008', '2025-10-27', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (820, 'D20260009', '2025-10-27', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (821, 'D20260010', '2025-10-28', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (822, 'D20260011', '2025-10-28', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (823, 'D20260012', '2025-10-29', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (824, 'D20260013', '2025-10-29', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (825, 'D20260014', '2025-10-30', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (826, 'D20260015', '2025-10-30', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (827, 'D20260001', '2025-10-31', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (828, 'D20260002', '2025-10-31', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (829, 'D20260003', '2025-11-01', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (830, 'D20260004', '2025-11-01', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (831, 'D20260005', '2025-11-02', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (832, 'D20260006', '2025-11-02', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (833, 'D20260007', '2025-11-03', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (834, 'D20260008', '2025-11-03', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (835, 'D20260009', '2025-11-04', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (836, 'D20260010', '2025-11-04', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (837, 'D20260011', '2025-11-05', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (838, 'D20260012', '2025-11-05', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (839, 'D20260013', '2025-11-06', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (840, 'D20260014', '2025-11-06', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (841, 'D20260015', '2025-11-07', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (842, 'D20260001', '2025-11-07', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (843, 'D20260002', '2025-11-08', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (844, 'D20260003', '2025-11-08', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (845, 'D20260004', '2025-11-09', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (846, 'D20260005', '2025-11-09', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (847, 'D20260006', '2025-11-10', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (848, 'D20260007', '2025-11-10', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (849, 'D20260008', '2025-11-11', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (850, 'D20260009', '2025-11-11', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (851, 'D20260010', '2025-11-12', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (852, 'D20260011', '2025-11-12', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (853, 'D20260012', '2025-11-13', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (854, 'D20260013', '2025-11-13', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (855, 'D20260014', '2025-11-14', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (856, 'D20260015', '2025-11-14', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (857, 'D20260001', '2025-11-15', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (858, 'D20260002', '2025-11-15', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (859, 'D20260003', '2025-11-16', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (860, 'D20260004', '2025-11-16', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (861, 'D20260005', '2025-11-17', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (862, 'D20260006', '2025-11-17', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (863, 'D20260007', '2025-11-18', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (864, 'D20260008', '2025-11-18', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (865, 'D20260009', '2025-11-19', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (866, 'D20260010', '2025-11-19', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (867, 'D20260011', '2025-11-20', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (868, 'D20260012', '2025-11-20', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (869, 'D20260013', '2025-11-21', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (870, 'D20260014', '2025-11-21', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (871, 'D20260015', '2025-11-22', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (872, 'D20260001', '2025-11-22', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (873, 'D20260002', '2025-11-23', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (874, 'D20260003', '2025-11-23', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (875, 'D20260004', '2025-11-24', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (876, 'D20260005', '2025-11-24', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (877, 'D20260006', '2025-11-25', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (878, 'D20260007', '2025-11-25', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (879, 'D20260008', '2025-11-26', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (880, 'D20260009', '2025-11-26', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (881, 'D20260010', '2025-11-27', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (882, 'D20260011', '2025-11-27', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (883, 'D20260012', '2025-11-28', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (884, 'D20260013', '2025-11-28', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (885, 'D20260014', '2025-11-29', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (886, 'D20260015', '2025-11-29', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (887, 'D20260001', '2025-11-30', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (888, 'D20260002', '2025-11-30', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (889, 'D20260003', '2025-12-01', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (890, 'D20260004', '2025-12-01', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (891, 'D20260005', '2025-12-02', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (892, 'D20260006', '2025-12-02', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (893, 'D20260007', '2025-12-03', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (894, 'D20260008', '2025-12-03', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (895, 'D20260009', '2025-12-04', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (896, 'D20260010', '2025-12-04', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (897, 'D20260011', '2025-12-05', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (898, 'D20260012', '2025-12-05', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (899, 'D20260013', '2025-12-06', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (900, 'D20260014', '2025-12-06', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (901, 'D20260015', '2025-12-07', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (902, 'D20260001', '2025-12-07', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (903, 'D20260002', '2025-12-08', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (904, 'D20260003', '2025-12-08', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (905, 'D20260004', '2025-12-09', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (906, 'D20260005', '2025-12-09', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (907, 'D20260006', '2025-12-10', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (908, 'D20260007', '2025-12-10', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (909, 'D20260008', '2025-12-11', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (910, 'D20260009', '2025-12-11', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (911, 'D20260010', '2025-12-12', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (912, 'D20260011', '2025-12-12', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (913, 'D20260012', '2025-12-13', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (914, 'D20260013', '2025-12-13', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (915, 'D20260014', '2025-12-14', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (916, 'D20260015', '2025-12-14', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (917, 'D20260001', '2025-12-15', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (918, 'D20260002', '2025-12-15', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (919, 'D20260003', '2025-12-16', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (920, 'D20260004', '2025-12-16', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (921, 'D20260005', '2025-12-17', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (922, 'D20260006', '2025-12-17', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (923, 'D20260007', '2025-12-18', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (924, 'D20260008', '2025-12-18', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (925, 'D20260009', '2025-12-19', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (926, 'D20260010', '2025-12-19', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (927, 'D20260011', '2025-12-20', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (928, 'D20260012', '2025-12-20', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (929, 'D20260013', '2025-12-21', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (930, 'D20260014', '2025-12-21', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (931, 'D20260015', '2025-12-22', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (932, 'D20260001', '2025-12-22', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (933, 'D20260002', '2025-12-23', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (934, 'D20260003', '2025-12-23', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (935, 'D20260004', '2025-12-24', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (936, 'D20260005', '2025-12-24', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (937, 'D20260006', '2025-12-25', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (938, 'D20260007', '2025-12-25', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (939, 'D20260008', '2025-12-26', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (940, 'D20260009', '2025-12-26', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (941, 'D20260010', '2025-12-27', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (942, 'D20260011', '2025-12-27', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (943, 'D20260012', '2025-12-28', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (944, 'D20260013', '2025-12-28', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (945, 'D20260014', '2025-12-29', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (946, 'D20260015', '2025-12-29', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (947, 'D20260001', '2025-12-30', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (948, 'D20260002', '2025-12-30', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (949, 'D20260003', '2025-12-31', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (950, 'D20260004', '2025-12-31', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (951, 'D20260005', '2026-01-01', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (952, 'D20260006', '2026-01-01', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (953, 'D20260007', '2026-01-02', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (954, 'D20260008', '2026-01-02', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (955, 'D20260009', '2026-01-03', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (956, 'D20260010', '2026-01-03', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (957, 'D20260011', '2026-01-04', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (958, 'D20260012', '2026-01-04', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (959, 'D20260013', '2026-01-05', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (960, 'D20260014', '2026-01-05', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (961, 'D20260015', '2026-01-06', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (962, 'D20260001', '2026-01-06', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (963, 'D20260002', '2026-01-07', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (964, 'D20260003', '2026-01-07', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (965, 'D20260004', '2026-01-08', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (966, 'D20260005', '2026-01-08', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (967, 'D20260006', '2026-01-09', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (968, 'D20260007', '2026-01-09', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (969, 'D20260008', '2026-01-10', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (970, 'D20260009', '2026-01-10', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (971, 'D20260010', '2026-01-11', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (972, 'D20260011', '2026-01-11', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (973, 'D20260012', '2026-01-12', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (974, 'D20260013', '2026-01-12', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (975, 'D20260014', '2026-01-13', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (976, 'D20260015', '2026-01-13', '13:00:00', '17:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (977, 'D20260001', '2026-01-14', '09:00:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (978, 'D20260002', '2026-01-14', '14:00:00', '18:00:00', 16, 'available');
INSERT INTO `schedules` VALUES (979, 'D20260003', '2026-01-15', '08:00:00', '11:30:00', 9, 'available');
INSERT INTO `schedules` VALUES (980, 'D20260004', '2026-01-15', '13:30:00', '17:30:00', 15, 'available');
INSERT INTO `schedules` VALUES (981, 'D20260005', '2026-01-16', '09:30:00', '12:30:00', 10, 'available');
INSERT INTO `schedules` VALUES (982, 'D20260006', '2026-01-16', '14:00:00', '17:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (983, 'D20260007', '2026-01-17', '08:00:00', '11:00:00', 8, 'available');
INSERT INTO `schedules` VALUES (984, 'D20260008', '2026-01-17', '13:30:00', '17:00:00', 14, 'available');
INSERT INTO `schedules` VALUES (985, 'D20260009', '2026-01-18', '10:00:00', '14:00:00', 12, 'available');
INSERT INTO `schedules` VALUES (986, 'D20260010', '2026-01-18', '15:00:00', '18:00:00', 10, 'available');
INSERT INTO `schedules` VALUES (987, 'D20260011', '2026-01-19', '08:30:00', '12:00:00', 11, 'available');
INSERT INTO `schedules` VALUES (988, 'D20260012', '2026-01-20', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (989, 'D20260013', '2026-01-21', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (990, 'D20260014', '2026-01-22', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (991, 'D20260015', '2026-01-23', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (992, 'D20260001', '2026-01-24', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (993, 'D20260002', '2026-01-25', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (994, 'D20260003', '2026-01-26', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (995, 'D20260004', '2026-01-27', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (996, 'D20260005', '2026-01-28', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (997, 'D20260006', '2026-01-29', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (998, 'D20260007', '2026-01-30', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (999, 'D20260008', '2026-01-31', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1000, 'D20260009', '2026-02-01', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1001, 'D20260010', '2026-02-02', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1002, 'D20260011', '2026-02-03', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1003, 'D20260012', '2026-02-04', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1004, 'D20260013', '2026-02-05', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1005, 'D20260014', '2026-02-06', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1006, 'D20260015', '2026-02-07', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1007, 'D20260001', '2026-02-08', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1008, 'D20260002', '2026-02-09', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1009, 'D20260003', '2026-02-10', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1010, 'D20260004', '2026-02-11', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1011, 'D20260005', '2026-02-12', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1012, 'D20260006', '2026-02-13', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1013, 'D20260007', '2026-02-14', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1014, 'D20260008', '2026-02-15', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1015, 'D20260009', '2026-02-16', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1016, 'D20260010', '2026-02-17', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1017, 'D20260011', '2026-02-18', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1018, 'D20260012', '2026-02-19', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1019, 'D20260013', '2026-02-20', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1020, 'D20260014', '2026-02-21', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1021, 'D20260015', '2026-02-22', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1022, 'D20260001', '2026-02-23', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1023, 'D20260002', '2026-02-24', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1024, 'D20260003', '2026-02-25', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1025, 'D20260004', '2026-02-26', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1026, 'D20260005', '2026-02-27', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1027, 'D20260006', '2026-02-28', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1028, 'D20260007', '2026-03-01', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1029, 'D20260008', '2026-03-02', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1030, 'D20260009', '2026-03-03', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1031, 'D20260010', '2026-03-04', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1032, 'D20260011', '2026-03-05', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1033, 'D20260012', '2026-03-06', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1034, 'D20260013', '2026-03-07', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1035, 'D20260014', '2026-03-08', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1036, 'D20260015', '2026-03-09', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1037, 'D20260001', '2026-03-10', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1038, 'D20260002', '2026-03-11', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1039, 'D20260003', '2026-03-12', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1040, 'D20260004', '2026-03-13', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1041, 'D20260005', '2026-03-14', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1042, 'D20260006', '2026-03-15', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1043, 'D20260007', '2026-03-16', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1044, 'D20260008', '2026-03-17', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1045, 'D20260009', '2026-03-18', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1046, 'D20260010', '2026-03-19', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1047, 'D20260011', '2026-03-20', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1048, 'D20260012', '2026-03-21', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1049, 'D20260013', '2026-03-22', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1050, 'D20260014', '2026-03-23', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1051, 'D20260015', '2026-03-24', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1052, 'D20260001', '2026-03-25', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1053, 'D20260002', '2026-03-26', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1054, 'D20260003', '2026-03-27', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1055, 'D20260004', '2026-03-28', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1056, 'D20260005', '2026-03-29', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1057, 'D20260006', '2026-03-30', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1058, 'D20260007', '2026-03-31', '08:30:00', '12:00:00', 15, 'available');
INSERT INTO `schedules` VALUES (1059, 'D20260008', '2026-04-01', '08:30:00', '12:00:00', 15, 'available');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` enum('student','teacher') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `birthday` date NULL DEFAULT NULL,
  `gender` enum('男','女') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('S20260001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张明轩', 'student', '13812340001', '2007-05-12', '男', '2025-09-01 08:30:15');
INSERT INTO `user` VALUES ('S20260002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李芳', 'student', '13956780002', '2006-08-22', '女', '2025-09-02 09:45:22');
INSERT INTO `user` VALUES ('S20260003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王浩然', 'student', '15012340003', '2005-11-10', '男', '2025-09-03 10:12:47');
INSERT INTO `user` VALUES ('S20260004', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈思琪', 'student', '15234560004', '2007-01-18', '女', '2025-09-04 11:28:33');
INSERT INTO `user` VALUES ('S20260005', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘洋', 'student', '15789010005', '2004-03-25', '男', '2025-09-05 14:15:09');
INSERT INTO `user` VALUES ('S20260006', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '赵雨萱', 'student', '15823450006', '2003-09-03', '女', '2025-09-06 08:56:41');
INSERT INTO `user` VALUES ('S20260007', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '周涛', 'student', '15987650007', '2007-07-19', '男', '2025-09-07 13:27:54');
INSERT INTO `user` VALUES ('S20260008', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '吴佳怡', 'student', '18234560008', '2006-12-12', '女', '2025-09-08 10:03:28');
INSERT INTO `user` VALUES ('S20260009', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '郑浩', 'student', '18345670009', '2005-04-08', '男', '2025-09-09 16:32:15');
INSERT INTO `user` VALUES ('S20260010', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王婷', 'student', '18712340010', '2008-02-14', '女', '2025-09-10 09:18:46');
INSERT INTO `user` VALUES ('S20260011', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李雨桐', 'student', '18856780011', '2004-06-30', '女', '2025-09-11 11:45:33');
INSERT INTO `user` VALUES ('S20260012', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张鹏', 'student', '18923450012', '2003-10-17', '男', '2025-09-12 14:22:59');
INSERT INTO `user` VALUES ('S20260013', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘子轩', 'student', '13834560013', '2007-03-09', '男', '2025-09-13 08:34:22');
INSERT INTO `user` VALUES ('S20260014', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈晨', 'student', '13987650014', '2006-09-21', '女', '2025-09-14 10:56:47');
INSERT INTO `user` VALUES ('S20260015', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王磊', 'student', '15098760015', '2005-12-03', '男', '2025-09-15 13:19:38');
INSERT INTO `user` VALUES ('S20260016', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李静', 'student', '15123450016', '2008-04-27', '女', '2025-09-16 09:41:02');
INSERT INTO `user` VALUES ('S20260017', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张宇', 'student', '15267890017', '2004-11-08', '男', '2025-09-17 15:07:24');
INSERT INTO `user` VALUES ('S20260018', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘艳', 'student', '15712340018', '2003-07-15', '女', '2025-09-18 10:33:56');
INSERT INTO `user` VALUES ('S20260019', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈宇航', 'student', '15856780019', '2007-09-02', '男', '2025-09-19 12:48:31');
INSERT INTO `user` VALUES ('S20260020', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王娟', 'student', '15987650020', '2006-01-24', '女', '2025-09-20 08:15:43');
INSERT INTO `user` VALUES ('S20260021', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李俊', 'student', '18234560021', '2005-05-16', '男', '2025-09-21 14:36:19');
INSERT INTO `user` VALUES ('S20260022', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张雪', 'student', '18345670022', '2008-08-29', '女', '2025-09-22 09:52:43');
INSERT INTO `user` VALUES ('S20260023', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘子涵', 'student', '18712340023', '2004-02-11', '男', '2025-09-23 11:21:37');
INSERT INTO `user` VALUES ('S20260024', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈琳', 'student', '18856780024', '2003-12-04', '女', '2025-09-24 16:44:52');
INSERT INTO `user` VALUES ('S20260025', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王超', 'student', '18923450025', '2007-06-27', '男', '2025-09-25 08:59:36');
INSERT INTO `user` VALUES ('S20260026', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李敏', 'student', '13878900026', '2006-03-14', '女', '2025-09-26 10:28:54');
INSERT INTO `user` VALUES ('S20260027', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张杰', 'student', '13912340027', '2005-09-18', '男', '2025-09-27 13:55:17');
INSERT INTO `user` VALUES ('S20260028', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘诗琪', 'student', '15045670028', '2008-01-09', '女', '2025-09-28 09:11:03');
INSERT INTO `user` VALUES ('S20260029', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈涛', 'student', '15178900029', '2004-07-23', '男', '2025-09-29 15:32:46');
INSERT INTO `user` VALUES ('S20260030', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王欣怡', 'student', '15234560030', '2003-11-29', '女', '2025-09-30 11:48:22');
INSERT INTO `user` VALUES ('S20260031', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李伟', 'student', '15789010031', '2007-02-19', '男', '2025-10-01 08:45:13');
INSERT INTO `user` VALUES ('S20260032', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张雅婷', 'student', '15823450032', '2006-08-05', '女', '2025-10-02 14:22:58');
INSERT INTO `user` VALUES ('S20260033', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘强', 'student', '15987650033', '2005-12-22', '男', '2025-10-03 10:07:34');
INSERT INTO `user` VALUES ('S20260034', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈静', 'student', '18234560034', '2008-03-17', '女', '2025-10-04 16:39:27');
INSERT INTO `user` VALUES ('S20260035', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王浩', 'student', '18345670035', '2004-09-13', '男', '2025-10-05 09:24:51');
INSERT INTO `user` VALUES ('S20260036', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李思琪', 'student', '18712340036', '2003-06-28', '女', '2025-10-06 11:56:44');
INSERT INTO `user` VALUES ('S20260037', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张勇', 'student', '18856780037', '2007-11-04', '男', '2025-10-07 13:33:19');
INSERT INTO `user` VALUES ('S20260038', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘雨桐', 'student', '18923450038', '2006-04-19', '女', '2025-10-08 08:17:55');
INSERT INTO `user` VALUES ('S20260039', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈旭', 'student', '13845670039', '2005-10-25', '男', '2025-10-09 15:08:42');
INSERT INTO `user` VALUES ('S20260040', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王欣然', 'student', '13956780040', '2008-05-31', '女', '2025-10-10 10:41:28');
INSERT INTO `user` VALUES ('S20260041', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李明', 'student', '15067890041', '2004-01-08', '男', '2025-10-11 12:24:13');
INSERT INTO `user` VALUES ('S20260042', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张欣怡', 'student', '15123450042', '2003-08-21', '女', '2025-10-12 09:56:37');
INSERT INTO `user` VALUES ('S20260043', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘波', 'student', '15234560043', '2007-04-12', '男', '2025-10-13 14:48:59');
INSERT INTO `user` VALUES ('S20260044', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈梦瑶', 'student', '15789010044', '2006-11-07', '女', '2025-10-14 08:33:24');
INSERT INTO `user` VALUES ('S20260045', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王凯', 'student', '15823450045', '2005-07-02', '男', '2025-10-15 16:22:46');
INSERT INTO `user` VALUES ('S20260046', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李雪', 'student', '15987650046', '2008-09-15', '女', '2025-10-16 11:07:38');
INSERT INTO `user` VALUES ('S20260047', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张子轩', 'student', '18234560047', '2004-12-09', '男', '2025-10-17 09:43:15');
INSERT INTO `user` VALUES ('S20260048', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘婷', 'student', '18345670048', '2003-05-26', '女', '2025-10-18 13:29:52');
INSERT INTO `user` VALUES ('S20260049', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈鹏', 'student', '18712340049', '2007-08-31', '男', '2025-10-19 10:54:21');
INSERT INTO `user` VALUES ('S20260050', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王雅琪', 'student', '18856780050', '2006-02-14', '女', '2025-10-20 15:36:49');
INSERT INTO `user` VALUES ('S20260051', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李涛', 'student', '18923450051', '2005-06-19', '男', '2025-10-21 08:28:33');
INSERT INTO `user` VALUES ('S20260052', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张雨婷', 'student', '13812340052', '2008-10-23', '女', '2025-10-22 11:45:17');
INSERT INTO `user` VALUES ('S20260053', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘阳', 'student', '13956780053', '2004-03-07', '男', '2025-10-23 14:12:55');
INSERT INTO `user` VALUES ('S20260054', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈佳怡', 'student', '15012340054', '2003-12-18', '女', '2025-10-24 09:37:28');
INSERT INTO `user` VALUES ('S20260055', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王健', 'student', '15123450055', '2007-09-29', '男', '2025-10-25 16:51:34');
INSERT INTO `user` VALUES ('S20260056', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李梦琪', 'student', '15234560056', '2006-05-03', '女', '2025-10-26 10:26:42');
INSERT INTO `user` VALUES ('S20260057', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张强', 'student', '15789010057', '2005-01-21', '男', '2025-10-27 13:04:19');
INSERT INTO `user` VALUES ('S20260058', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘雨欣', 'student', '15823450058', '2008-07-14', '女', '2025-10-28 08:49:57');
INSERT INTO `user` VALUES ('S20260059', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈勇', 'student', '15987650059', '2004-11-27', '男', '2025-10-29 15:28:43');
INSERT INTO `user` VALUES ('S20260060', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王秀英', 'student', '18234560060', '2003-08-09', '女', '2025-10-30 11:13:26');
INSERT INTO `user` VALUES ('S20260061', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李杰', 'student', '18345670061', '2007-02-28', '男', '2025-10-31 09:55:38');
INSERT INTO `user` VALUES ('S20260062', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张子涵', 'student', '18712340062', '2006-10-11', '男', '2025-11-01 14:39:12');
INSERT INTO `user` VALUES ('S20260063', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘瑞', 'student', '18856780063', '2005-06-05', '男', '2025-11-02 08:22:47');
INSERT INTO `user` VALUES ('S20260064', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈梓萱', 'student', '18923450064', '2008-03-22', '女', '2025-11-03 10:47:33');
INSERT INTO `user` VALUES ('S20260065', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王鑫', 'student', '13878900065', '2004-09-16', '男', '2025-11-04 16:15:29');
INSERT INTO `user` VALUES ('S20260066', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李雨桐', 'student', '13912340066', '2003-04-30', '女', '2025-11-05 11:58:41');
INSERT INTO `user` VALUES ('S20260067', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张昊', 'student', '15045670067', '2007-11-12', '男', '2025-11-06 09:33:25');
INSERT INTO `user` VALUES ('S20260068', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘思琪', 'student', '15178900068', '2006-07-25', '女', '2025-11-07 13:46:58');
INSERT INTO `user` VALUES ('S20260069', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈阳', 'student', '15234560069', '2005-02-18', '男', '2025-11-08 08:19:34');
INSERT INTO `user` VALUES ('S20260070', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王若曦', 'student', '15789010070', '2008-09-05', '女', '2025-11-09 15:02:17');
INSERT INTO `user` VALUES ('S20260071', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李晨', 'student', '15823450071', '2004-12-24', '男', '2025-11-10 10:37:52');
INSERT INTO `user` VALUES ('S20260072', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张欣然', 'student', '15987650072', '2003-05-17', '女', '2025-11-11 12:54:28');
INSERT INTO `user` VALUES ('S20260073', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘峰', 'student', '18234560073', '2007-08-03', '男', '2025-11-12 09:28:44');
INSERT INTO `user` VALUES ('S20260074', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈雅婷', 'student', '18345670074', '2006-01-29', '女', '2025-11-13 14:41:36');
INSERT INTO `user` VALUES ('S20260075', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王亮', 'student', '18712340075', '2005-10-14', '男', '2025-11-14 08:56:19');
INSERT INTO `user` VALUES ('S20260076', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李佳怡', 'student', '18856780076', '2008-04-08', '女', '2025-11-15 16:23:47');
INSERT INTO `user` VALUES ('S20260077', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张超', 'student', '18923450077', '2004-07-31', '男', '2025-11-16 11:09:35');
INSERT INTO `user` VALUES ('S20260078', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘雨晴', 'student', '13812340078', '2003-11-23', '女', '2025-11-17 09:45:22');
INSERT INTO `user` VALUES ('S20260079', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈龙', 'student', '13956780079', '2007-03-16', '男', '2025-11-18 13:37:51');
INSERT INTO `user` VALUES ('S20260080', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王雪', 'student', '15012340080', '2006-09-09', '女', '2025-11-19 10:28:44');
INSERT INTO `user` VALUES ('S20260081', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李明轩', 'student', '15123450081', '2005-12-28', '男', '2025-11-20 15:14:28');
INSERT INTO `user` VALUES ('S20260082', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张艳', 'student', '15234560082', '2008-06-19', '女', '2025-11-21 08:41:53');
INSERT INTO `user` VALUES ('S20260083', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘俊', 'student', '15789010083', '2004-10-02', '男', '2025-11-22 12:19:46');
INSERT INTO `user` VALUES ('S20260084', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈思琪', 'student', '15823450084', '2003-02-25', '女', '2025-11-23 09:56:37');
INSERT INTO `user` VALUES ('S20260085', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王海', 'student', '15987650085', '2007-07-08', '男', '2025-11-24 14:33:52');
INSERT INTO `user` VALUES ('S20260086', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李静', 'student', '18234560086', '2006-04-21', '女', '2025-11-25 10:17:28');
INSERT INTO `user` VALUES ('S20260087', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张子豪', 'student', '18345670087', '2005-11-03', '男', '2025-11-26 16:45:33');
INSERT INTO `user` VALUES ('S20260088', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘芳', 'student', '18712340088', '2008-01-27', '女', '2025-11-27 11:28:44');
INSERT INTO `user` VALUES ('S20260089', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈磊', 'student', '18856780089', '2004-08-14', '男', '2025-11-28 09:09:17');
INSERT INTO `user` VALUES ('S20260090', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王雨欣', 'student', '18923450090', '2003-12-01', '女', '2025-11-29 13:54:26');
INSERT INTO `user` VALUES ('S20260091', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李博', 'student', '13878900091', '2007-05-23', '男', '2025-11-30 08:36:52');
INSERT INTO `user` VALUES ('S20260092', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张雅琪', 'student', '13912340092', '2006-09-17', '女', '2025-12-01 15:21:38');
INSERT INTO `user` VALUES ('S20260093', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘鹏', 'student', '15045670093', '2005-03-09', '男', '2025-12-02 10:45:24');
INSERT INTO `user` VALUES ('S20260094', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈慧', 'student', '15178900094', '2008-07-30', '女', '2025-12-03 12:18:47');
INSERT INTO `user` VALUES ('S20260095', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王浩宇', 'student', '15234560095', '2004-11-15', '男', '2025-12-04 09:33:19');
INSERT INTO `user` VALUES ('S20260096', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李娜', 'student', '15789010096', '2003-06-07', '女', '2025-12-05 14:27:56');
INSERT INTO `user` VALUES ('S20260097', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张军', 'student', '15823450097', '2007-10-29', '男', '2025-12-06 08:54:33');
INSERT INTO `user` VALUES ('S20260098', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘欣怡', 'student', '15987650098', '2006-02-11', '女', '2025-12-07 11:39:25');
INSERT INTO `user` VALUES ('S20260099', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈伟', 'student', '18234560099', '2005-08-24', '男', '2025-12-08 16:22:48');
INSERT INTO `user` VALUES ('S20260100', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王思琪', 'student', '18345670100', '2008-05-05', '女', '2025-12-09 09:48:36');
INSERT INTO `user` VALUES ('T20260001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '陈国强', 'teacher', '13812340101', '1992-03-15', '男', '2025-09-02 08:20:15');
INSERT INTO `user` VALUES ('T20260002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '刘敏', 'teacher', '13956780102', '1990-07-22', '女', '2025-09-05 09:45:33');
INSERT INTO `user` VALUES ('T20260003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '王建平', 'teacher', '15012340103', '1988-11-09', '男', '2025-09-08 10:30:47');
INSERT INTO `user` VALUES ('T20260004', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '李芳', 'teacher', '15234560104', '1993-05-18', '女', '2025-09-11 11:12:29');
INSERT INTO `user` VALUES ('T20260005', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '张伟', 'teacher', '15789010105', '1991-09-03', '男', '2025-09-14 14:05:51');
INSERT INTO `user` VALUES ('T20260006', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '赵静', 'teacher', '15823450106', '1989-12-12', '女', '2025-09-17 09:18:42');
INSERT INTO `user` VALUES ('T20260007', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '孙立华', 'teacher', '15987650107', '1994-02-28', '男', '2025-09-20 13:27:16');
INSERT INTO `user` VALUES ('T20260008', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '周敏', 'teacher', '18234560108', '1992-06-14', '女', '2025-09-23 10:05:34');
INSERT INTO `user` VALUES ('T20260009', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '吴志强', 'teacher', '18345670109', '1990-10-20', '男', '2025-09-26 15:43:27');
INSERT INTO `user` VALUES ('T20260010', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '郑晓红', 'teacher', '18712340110', '1987-04-05', '女', '2025-09-29 08:55:19');
INSERT INTO `user` VALUES ('T20260011', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '林建华', 'teacher', '18856780111', '1993-08-17', '男', '2025-10-02 12:38:52');
INSERT INTO `user` VALUES ('T20260012', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '郭秀英', 'teacher', '18923450112', '1991-01-29', '女', '2025-10-05 09:22:08');
INSERT INTO `user` VALUES ('T20260013', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '唐永强', 'teacher', '13812340113', '1989-07-11', '男', '2025-10-08 14:19:45');
INSERT INTO `user` VALUES ('T20260014', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '宋丽娜', 'teacher', '13956780114', '1994-03-25', '女', '2025-10-11 10:47:33');
INSERT INTO `user` VALUES ('T20260015', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '许建国', 'teacher', '15012340115', '1992-09-08', '男', '2025-10-14 15:12:20');
INSERT INTO `user` VALUES ('T20260016', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '何桂香', 'teacher', '15123450116', '1990-12-02', '女', '2025-10-17 08:34:17');
INSERT INTO `user` VALUES ('T20260017', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '沈志远', 'teacher', '15234560117', '1988-06-19', '男', '2025-10-20 11:58:46');
INSERT INTO `user` VALUES ('T20260018', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '杨文娟', 'teacher', '15789010118', '1993-11-24', '女', '2025-10-23 09:43:21');
INSERT INTO `user` VALUES ('T20260019', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '崔海峰', 'teacher', '15823450119', '1991-04-13', '男', '2025-10-26 14:25:39');
INSERT INTO `user` VALUES ('T20260020', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '苏玉珍', 'teacher', '15987650120', '1989-08-07', '女', '2025-10-29 10:15:52');
INSERT INTO `user` VALUES ('T20260021', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '黄志明', 'teacher', '18234560121', '1994-01-31', '男', '2025-11-01 13:48:14');
INSERT INTO `user` VALUES ('T20260022', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '韩丽华', 'teacher', '18345670122', '1992-05-22', '女', '2025-11-04 08:20:37');
INSERT INTO `user` VALUES ('T20260023', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '曹建国', 'teacher', '18712340123', '1990-09-16', '男', '2025-11-07 11:32:59');
INSERT INTO `user` VALUES ('T20260024', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '彭秀梅', 'teacher', '18856780124', '1988-12-28', '女', '2025-11-10 09:55:23');
INSERT INTO `user` VALUES ('T20260025', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '曾志强', 'teacher', '18923450125', '1993-02-09', '男', '2025-11-13 14:07:48');

SET FOREIGN_KEY_CHECKS = 1;
