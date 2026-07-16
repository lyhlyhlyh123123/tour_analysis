/*
 Navicat Premium Data Transfer

 Source Server         : 大狸子
 Source Server Type    : MySQL
 Source Server Version : 80024 (8.0.24)
 Source Host           : localhost:3306
 Source Schema         : travel

 Target Server Type    : MySQL
 Target Server Version : 80024 (8.0.24)
 File Encoding         : 65001

 Date: 20/07/2024 15:00:20
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for p4_sum
-- ----------------------------
DROP TABLE IF EXISTS `p4_sum`;
CREATE TABLE `p4_sum`  (
  `arrivals` decimal(10, 2) NULL DEFAULT NULL,
  `foreigner` decimal(10, 2) NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_sum
-- ----------------------------
INSERT INTO `p4_sum` VALUES (135623.18, 69353.90, 8745833.08, 84255520.29);

-- ----------------------------
-- Table structure for p3_bar
-- ----------------------------
DROP TABLE IF EXISTS `p3_bar`;
CREATE TABLE `p3_bar`  (
  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sale` int NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_bar
-- ----------------------------
INSERT INTO `p3_bar` VALUES ('5A', 301215);
INSERT INTO `p3_bar` VALUES ('4A', 245211);
INSERT INTO `p3_bar` VALUES ('3A', 17027);

-- ----------------------------
-- Table structure for p3_line
-- ----------------------------
DROP TABLE IF EXISTS `p3_line`;
CREATE TABLE `p3_line`  (
  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `score` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_line
-- ----------------------------
INSERT INTO `p3_line` VALUES ('5A', 3.79);
INSERT INTO `p3_line` VALUES ('4A', 2.73);
INSERT INTO `p3_line` VALUES ('3A', 2.64);

-- ----------------------------
-- Table structure for p3_box
-- ----------------------------
DROP TABLE IF EXISTS `p3_box`;
CREATE TABLE `p3_box`  (
  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `star_min` decimal(10, 2) NULL DEFAULT NULL,
  `star_Q1` decimal(10, 2) NULL DEFAULT NULL,
  `star_me` decimal(10, 2) NULL DEFAULT NULL,
  `star_Q3` decimal(10, 2) NULL DEFAULT NULL,
  `star_max` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_box
-- ----------------------------
INSERT INTO `p3_box` VALUES ('5A', 0.00, 5.00, 4.20, 3.60, 5.00);
INSERT INTO `p3_box` VALUES ('4A', 0.00, 3.90, 3.60, 0.00, 5.00);
INSERT INTO `p3_box` VALUES ('3A', 0.00, 3.70, 3.50, 0.00, 5.00);

-- ----------------------------
-- Table structure for p3_radar
-- ----------------------------
DROP TABLE IF EXISTS `p3_radar`;
CREATE TABLE `p3_radar`  (
  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `score` decimal(10, 2) NULL DEFAULT NULL,
  `price` decimal(10, 2) NULL DEFAULT NULL,
  `sale` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_radar
-- ----------------------------
INSERT INTO `p3_radar` VALUES ('5A', 3.79, 90.19, 1119.76);
INSERT INTO `p3_radar` VALUES ('4A', 2.73, 90.45, 440.24);
INSERT INTO `p3_radar` VALUES ('3A', 2.64, 62.24, 202.70);

-- ----------------------------
-- Table structure for p1_radar
-- ----------------------------
DROP TABLE IF EXISTS `p1_radar`;
CREATE TABLE `p1_radar`  (
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `mark` decimal(10, 2) NULL DEFAULT NULL,
  `price` decimal(10, 2) NULL DEFAULT NULL,
  `sale` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_radar
-- ----------------------------
INSERT INTO `p1_radar` VALUES ('东部', 4.01, 318.00, 454.98);
INSERT INTO `p1_radar` VALUES ('西部', 3.95, 69.30, 868.16);
INSERT INTO `p1_radar` VALUES ('东北', 4.07, 93.60, 157.74);
INSERT INTO `p1_radar` VALUES ('中部', 4.11, 66.75, 330.03);

-- ----------------------------
-- Table structure for p2_radar
-- ----------------------------
DROP TABLE IF EXISTS `p2_radar`;
CREATE TABLE `p2_radar`  (
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `arrivals` decimal(10, 2) NULL DEFAULT NULL,
  `foreigner` decimal(10, 2) NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL,
  `abroad` decimal(10, 2) NULL DEFAULT NULL,
  `domestic` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_radar
-- ----------------------------
INSERT INTO `p2_radar` VALUES ('东北地区', 2814.90, 2308.85, 2472262.28, 1545562.26, 4604880.20);
INSERT INTO `p2_radar` VALUES ('中部地区', 3140.58, 1767.13, 568500.81, 1318730.23, 68857699.13);
INSERT INTO `p2_radar` VALUES ('东部地区', 11496.16, 5140.79, 456802.81, 7200268.72, 17842946.75);
INSERT INTO `p2_radar` VALUES ('西部地区', 1714.58, 1028.44, 197216.89, 685564.19, 57156005.03);

-- ----------------------------
-- Table structure for p4_bar
-- ----------------------------
DROP TABLE IF EXISTS `p4_bar`;
CREATE TABLE `p4_bar`  (
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `arrivals` decimal(10, 2) NULL DEFAULT NULL,
  `foreigner` decimal(10, 2) NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL,
  `abroad` decimal(10, 2) NULL DEFAULT NULL,
  `domestic` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_bar
-- ----------------------------
INSERT INTO `p4_bar` VALUES ('东部', 114961.57, 51407.87, 4568028.13, 72002687.12, 78429468.87);
INSERT INTO `p4_bar` VALUES ('西部', 20574.94, 12341.29, 2366602.68, 8226770.24, 85872060.95);
INSERT INTO `p4_bar` VALUES ('东北', 8444.69, 6926.56, 7416786.85, 4636686.78, 13814640.60);
INSERT INTO `p4_bar` VALUES ('中部', 18843.49, 10602.75, 3411004.85, 7912381.35, 13146194.75);

-- ----------------------------
-- Table structure for p3_pie
-- ----------------------------
DROP TABLE IF EXISTS `p3_pie`;
CREATE TABLE `p3_pie`  (
  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_pie
-- ----------------------------
INSERT INTO `p3_pie` VALUES ('1A', 90);
INSERT INTO `p3_pie` VALUES ('5A', 336);
INSERT INTO `p3_pie` VALUES ('2A', 2066);
INSERT INTO `p3_pie` VALUES ('4A', 4486);
INSERT INTO `p3_pie` VALUES ('3A', 7866);

-- ----------------------------
-- Table structure for p1_bar
-- ----------------------------
DROP TABLE IF EXISTS `p1_bar`;
CREATE TABLE `p1_bar`  (
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sale` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_bar
-- ----------------------------
INSERT INTO `p1_bar` VALUES ('上海迪士尼', 19459.00);
INSERT INTO `p1_bar` VALUES ('上海海昌公园', 19406.00);
INSERT INTO `p1_bar` VALUES ('故宫', 15277.00);
INSERT INTO `p1_bar` VALUES ('兵马俑博物院', 12714.00);
INSERT INTO `p1_bar` VALUES ('成都大熊猫基地', 9731.00);
INSERT INTO `p1_bar` VALUES ('颐和园', 9633.00);
INSERT INTO `p1_bar` VALUES ('八达岭长城', 9618.00);
INSERT INTO `p1_bar` VALUES ('长隆动物世界', 8891.00);
INSERT INTO `p1_bar` VALUES ('上海动物园', 6764.00);
INSERT INTO `p1_bar` VALUES ('长隆海洋王国', 6545.00);

-- ----------------------------
-- Table structure for p1_line
-- ----------------------------
DROP TABLE IF EXISTS `p1_line`;
CREATE TABLE `p1_line`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_line
-- ----------------------------
INSERT INTO `p1_line` VALUES ('浙江', 1322.00);
INSERT INTO `p1_line` VALUES ('山东', 1205.00);
INSERT INTO `p1_line` VALUES ('四川', 895.00);
INSERT INTO `p1_line` VALUES ('广西', 662.00);
INSERT INTO `p1_line` VALUES ('安徽', 605.00);
INSERT INTO `p1_line` VALUES ('江苏', 600.00);
INSERT INTO `p1_line` VALUES ('广东', 597.00);
INSERT INTO `p1_line` VALUES ('河南', 580.00);
INSERT INTO `p1_line` VALUES ('湖北', 576.00);
INSERT INTO `p1_line` VALUES ('新疆', 574.00);

-- ----------------------------
-- Table structure for p2_bar
-- ----------------------------
DROP TABLE IF EXISTS `p2_bar`;
CREATE TABLE `p2_bar`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_bar
-- ----------------------------
INSERT INTO `p2_bar` VALUES ('广东省', 54757.88);
INSERT INTO `p2_bar` VALUES ('上海市', 12550.03);
INSERT INTO `p2_bar` VALUES ('浙江省', 11745.05);
INSERT INTO `p2_bar` VALUES ('福建省', 9220.65);
INSERT INTO `p2_bar` VALUES ('江苏省', 8290.03);
INSERT INTO `p2_bar` VALUES ('北京', 7788.61);
INSERT INTO `p2_bar` VALUES ('山东省', 6287.55);
INSERT INTO `p2_bar` VALUES ('广西', 5624.14);
INSERT INTO `p2_bar` VALUES ('辽宁省', 4744.17);
INSERT INTO `p2_bar` VALUES ('安徽省', 4117.94);

-- ----------------------------
-- Table structure for p2_line
-- ----------------------------
DROP TABLE IF EXISTS `p2_line`;
CREATE TABLE `p2_line`  (
  `year` year NULL DEFAULT NULL,
  `forex` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_line
-- ----------------------------
INSERT INTO `p2_line` VALUES (2020, 1750466.49);
INSERT INTO `p2_line` VALUES (2019, 7892349.76);
INSERT INTO `p2_line` VALUES (2018, 7399816.68);
INSERT INTO `p2_line` VALUES (2017, 7762090.96);
INSERT INTO `p2_line` VALUES (2016, 7266106.61);
INSERT INTO `p2_line` VALUES (2015, 6547101.86);
INSERT INTO `p2_line` VALUES (2014, 6129258.94);
INSERT INTO `p2_line` VALUES (2013, 6149519.44);
INSERT INTO `p2_line` VALUES (2012, 6335444.64);
INSERT INTO `p2_line` VALUES (2011, 5710602.14);

-- ----------------------------
-- Table structure for p3_bar2
-- ----------------------------
DROP TABLE IF EXISTS `p3_bar2`;
CREATE TABLE `p3_bar2`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `star_num` int NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p3_bar2
-- ----------------------------
INSERT INTO `p3_bar2` VALUES ('广东省', 126);
INSERT INTO `p3_bar2` VALUES ('四川省', 103);
INSERT INTO `p3_bar2` VALUES ('山东省', 102);
INSERT INTO `p3_bar2` VALUES ('河南省', 102);
INSERT INTO `p3_bar2` VALUES ('安徽省', 96);
INSERT INTO `p3_bar2` VALUES ('广西', 84);
INSERT INTO `p3_bar2` VALUES ('湖南省', 84);
INSERT INTO `p3_bar2` VALUES ('辽宁省', 83);
INSERT INTO `p3_bar2` VALUES ('湖北省', 78);
INSERT INTO `p3_bar2` VALUES ('江苏省', 78);

-- ----------------------------
-- Table structure for p5_bar
-- ----------------------------
DROP TABLE IF EXISTS `p5_bar`;
CREATE TABLE `p5_bar`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_bar
-- ----------------------------
INSERT INTO `p5_bar` VALUES ('广东省', 23776191.72);
INSERT INTO `p5_bar` VALUES ('上海市', 10041903.00);
INSERT INTO `p5_bar` VALUES ('北京', 8594538.00);
INSERT INTO `p5_bar` VALUES ('福建省', 7683021.01);
INSERT INTO `p5_bar` VALUES ('浙江省', 6981540.10);
INSERT INTO `p5_bar` VALUES ('江苏省', 6663246.43);
INSERT INTO `p5_bar` VALUES ('山东省', 3759882.90);
INSERT INTO `p5_bar` VALUES ('天津', 3291800.50);
INSERT INTO `p5_bar` VALUES ('辽宁省', 3168108.79);
INSERT INTO `p5_bar` VALUES ('广西', 2320046.21);

-- ----------------------------
-- Table structure for p5_bar2
-- ----------------------------
DROP TABLE IF EXISTS `p5_bar2`;
CREATE TABLE `p5_bar2`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_bar2
-- ----------------------------
INSERT INTO `p5_bar2` VALUES ('江苏省', 23191432.00);
INSERT INTO `p5_bar2` VALUES ('广东省', 62742153.54);
INSERT INTO `p5_bar2` VALUES ('浙江省', 7129839.00);
INSERT INTO `p5_bar2` VALUES ('四川省', 88251744.00);
INSERT INTO `p5_bar2` VALUES ('山东省', 36492461.20);
INSERT INTO `p5_bar2` VALUES ('北京', 76221683.78);
INSERT INTO `p5_bar2` VALUES ('江西省', 71178676.00);
INSERT INTO `p5_bar2` VALUES ('湖南省', 68590169.40);
INSERT INTO `p5_bar2` VALUES ('辽宁省', 34999465.00);
INSERT INTO `p5_bar2` VALUES ('安徽省', 96481204.30);

-- ----------------------------
-- Table structure for p4_line2
-- ----------------------------
DROP TABLE IF EXISTS `p4_line2`;
CREATE TABLE `p4_line2`  (
  `year` year NULL DEFAULT NULL,
  `d_add_rate` decimal(10, 2) NULL DEFAULT NULL,
  `a_add_rate` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_line2
-- ----------------------------
INSERT INTO `p4_line2` VALUES (2011, 25.32, 9.80);
INSERT INTO `p4_line2` VALUES (2012, 11.79, 6.56);
INSERT INTO `p4_line2` VALUES (2013, 15.97, -3.70);
INSERT INTO `p4_line2` VALUES (2014, -2.55, -3.51);
INSERT INTO `p4_line2` VALUES (2015, 12.46, 4.72);
INSERT INTO `p4_line2` VALUES (2016, 16.35, 5.27);
INSERT INTO `p4_line2` VALUES (2017, 20.65, 7.13);
INSERT INTO `p4_line2` VALUES (2018, 10.53, -1.57);
INSERT INTO `p4_line2` VALUES (2019, 19.30, 1.64);
INSERT INTO `p4_line2` VALUES (2020, 414.08, -89.08);

-- ----------------------------
-- Table structure for p5_line2
-- ----------------------------
DROP TABLE IF EXISTS `p5_line2`;
CREATE TABLE `p5_line2`  (
  `year` year NULL DEFAULT NULL,
  `add_rate` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_line2
-- ----------------------------
INSERT INTO `p5_line2` VALUES (2001, 28.65);
INSERT INTO `p5_line2` VALUES (2002, 155.69);
INSERT INTO `p5_line2` VALUES (2003, 0.40);
INSERT INTO `p5_line2` VALUES (2004, 26.50);
INSERT INTO `p5_line2` VALUES (2005, 27.76);
INSERT INTO `p5_line2` VALUES (2006, 18.57);
INSERT INTO `p5_line2` VALUES (2007, 26.96);
INSERT INTO `p5_line2` VALUES (2008, 14.54);
INSERT INTO `p5_line2` VALUES (2009, 24.74);
INSERT INTO `p5_line2` VALUES (2010, 22.55);
INSERT INTO `p5_line2` VALUES (2011, 27.54);
INSERT INTO `p5_line2` VALUES (2012, 9.66);
INSERT INTO `p5_line2` VALUES (2013, 18.14);
INSERT INTO `p5_line2` VALUES (2014, -6.06);
INSERT INTO `p5_line2` VALUES (2015, 17.93);
INSERT INTO `p5_line2` VALUES (2016, 19.52);
INSERT INTO `p5_line2` VALUES (2017, 21.92);
INSERT INTO `p5_line2` VALUES (2018, 14.63);
INSERT INTO `p5_line2` VALUES (2019, 12.63);
INSERT INTO `p5_line2` VALUES (2020, -39.15);

-- ----------------------------
-- Table structure for p4_line
-- ----------------------------
DROP TABLE IF EXISTS `p4_line`;
CREATE TABLE `p4_line`  (
  `year` year NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_line
-- ----------------------------
INSERT INTO `p4_line` VALUES (2000, 49835.37);
INSERT INTO `p4_line` VALUES (2001, 58872.01);
INSERT INTO `p4_line` VALUES (2002, 135791.25);
INSERT INTO `p4_line` VALUES (2003, 131546.97);
INSERT INTO `p4_line` VALUES (2004, 161397.02);
INSERT INTO `p4_line` VALUES (2005, 194504.87);
INSERT INTO `p4_line` VALUES (2006, 222174.08);
INSERT INTO `p4_line` VALUES (2007, 266799.82);
INSERT INTO `p4_line` VALUES (2008, 303161.39);
INSERT INTO `p4_line` VALUES (2009, 365564.18);
INSERT INTO `p4_line` VALUES (2010, 438929.73);
INSERT INTO `p4_line` VALUES (2011, 550064.55);
INSERT INTO `p4_line` VALUES (2012, 614904.06);
INSERT INTO `p4_line` VALUES (2013, 713086.91);
INSERT INTO `p4_line` VALUES (2014, 694883.21);
INSERT INTO `p4_line` VALUES (2015, 781473.14);
INSERT INTO `p4_line` VALUES (2016, 909255.62);
INSERT INTO `p4_line` VALUES (2017, 1097017.91);
INSERT INTO `p4_line` VALUES (2018, 1212538.40);
INSERT INTO `p4_line` VALUES (2019, 1446529.67);
INSERT INTO `p4_line` VALUES (2020, 7436365.70);

-- ----------------------------
-- Table structure for p5_line
-- ----------------------------
DROP TABLE IF EXISTS `p5_line`;
CREATE TABLE `p5_line`  (
  `year` year NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_line
-- ----------------------------
INSERT INTO `p5_line` VALUES (2020, 1325048.33);
INSERT INTO `p5_line` VALUES (2019, 81279372.55);
INSERT INTO `p5_line` VALUES (2018, 15128293.99);
INSERT INTO `p5_line` VALUES (2017, 47282325.53);
INSERT INTO `p5_line` VALUES (2016, 40986603.80);
INSERT INTO `p5_line` VALUES (2015, 87288303.63);
INSERT INTO `p5_line` VALUES (2014, 67606988.35);
INSERT INTO `p5_line` VALUES (2013, 10663090.38);
INSERT INTO `p5_line` VALUES (2012, 1528078.94);
INSERT INTO `p5_line` VALUES (2011, 48523805.55);
INSERT INTO `p5_line` VALUES (2010, 30084259.26);
INSERT INTO `p5_line` VALUES (2009, 50956410.20);
INSERT INTO `p5_line` VALUES (2008, 81344175.01);
INSERT INTO `p5_line` VALUES (2007, 45632517.95);
INSERT INTO `p5_line` VALUES (2006, 93478708.86);
INSERT INTO `p5_line` VALUES (2005, 63172150.88);
INSERT INTO `p5_line` VALUES (2004, 27719464.88);
INSERT INTO `p5_line` VALUES (2003, 966840.18);
INSERT INTO `p5_line` VALUES (2002, 562887.31);
INSERT INTO `p5_line` VALUES (2001, 39330170.39);
INSERT INTO `p5_line` VALUES (2000, 30571608.30);

-- ----------------------------
-- Table structure for p1_map
-- ----------------------------
DROP TABLE IF EXISTS `p1_map`;
CREATE TABLE `p1_map`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_map
-- ----------------------------
INSERT INTO `p1_map` VALUES ('江苏', 50);
INSERT INTO `p1_map` VALUES ('安徽', 49);
INSERT INTO `p1_map` VALUES ('北京', 43);
INSERT INTO `p1_map` VALUES ('河南', 43);
INSERT INTO `p1_map` VALUES ('河北', 41);
INSERT INTO `p1_map` VALUES ('湖北', 40);
INSERT INTO `p1_map` VALUES ('云南', 37);
INSERT INTO `p1_map` VALUES ('重庆', 36);
INSERT INTO `p1_map` VALUES ('山西', 36);
INSERT INTO `p1_map` VALUES ('广东', 35);
INSERT INTO `p1_map` VALUES ('陕西', 35);
INSERT INTO `p1_map` VALUES ('四川', 34);
INSERT INTO `p1_map` VALUES ('江西', 34);
INSERT INTO `p1_map` VALUES ('山东', 33);
INSERT INTO `p1_map` VALUES ('内蒙古', 31);
INSERT INTO `p1_map` VALUES ('浙江', 30);
INSERT INTO `p1_map` VALUES ('海南', 28);
INSERT INTO `p1_map` VALUES ('广西', 28);
INSERT INTO `p1_map` VALUES ('上海', 26);
INSERT INTO `p1_map` VALUES ('辽宁', 25);
INSERT INTO `p1_map` VALUES ('青海', 23);
INSERT INTO `p1_map` VALUES ('新疆', 21);
INSERT INTO `p1_map` VALUES ('福建', 21);
INSERT INTO `p1_map` VALUES ('甘肃', 21);
INSERT INTO `p1_map` VALUES ('天津', 20);
INSERT INTO `p1_map` VALUES ('宁夏', 20);
INSERT INTO `p1_map` VALUES ('黑龙江', 20);
INSERT INTO `p1_map` VALUES ('贵州', 19);
INSERT INTO `p1_map` VALUES ('湖南', 15);
INSERT INTO `p1_map` VALUES ('吉林', 11);
INSERT INTO `p1_map` VALUES ('西藏', 8);

-- ----------------------------
-- Table structure for p2_bar2
-- ----------------------------
DROP TABLE IF EXISTS `p2_bar2`;
CREATE TABLE `p2_bar2`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `domestic` decimal(10, 2) NULL DEFAULT NULL,
  `abroad` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_bar2
-- ----------------------------
INSERT INTO `p2_bar2` VALUES ('辽宁省', 33795465.00, 3129843.79);
INSERT INTO `p2_bar2` VALUES ('浙江省', 7129839.00, 6080536.20);
INSERT INTO `p2_bar2` VALUES ('内蒙古', 26471455.18, 873487.65);
INSERT INTO `p2_bar2` VALUES ('海南省', 53919368.00, 549026.62);
INSERT INTO `p2_bar2` VALUES ('新疆', 41828319.00, 292780.00);
INSERT INTO `p2_bar2` VALUES ('西藏', 2768073.00, 51876.00);
INSERT INTO `p2_bar2` VALUES ('重庆市', 49209845.00, 414796.00);
INSERT INTO `p2_bar2` VALUES ('河北省', 24895007.23, 523837.61);
INSERT INTO `p2_bar2` VALUES ('福建省', 33119224.46, 5607845.74);
INSERT INTO `p2_bar2` VALUES ('湖南省', 68590169.40, 1510513.83);
INSERT INTO `p2_bar2` VALUES ('天津', 67970499.66, 1711539.50);
INSERT INTO `p2_bar2` VALUES ('广西', 13495218.16, 2268605.21);
INSERT INTO `p2_bar2` VALUES ('陕西省', 63103587.00, 842399.62);
INSERT INTO `p2_bar2` VALUES ('宁夏', 5302397.00, 4381.86);
INSERT INTO `p2_bar2` VALUES ('山西省', 81358400.00, 603411.95);
INSERT INTO `p2_bar2` VALUES ('甘肃省', 24300785.17, 32838.49);
INSERT INTO `p2_bar2` VALUES ('贵州省', 69548989.26, 77312.85);
INSERT INTO `p2_bar2` VALUES ('湖北省', 79100728.17, 1765498.09);
INSERT INTO `p2_bar2` VALUES ('四川省', 88128944.00, 1256449.95);
INSERT INTO `p2_bar2` VALUES ('黑龙江省', 37654412.60, 986720.31);
INSERT INTO `p2_bar2` VALUES ('广东省', 62742153.54, 23662439.77);
INSERT INTO `p2_bar2` VALUES ('山东省', 36492461.20, 3369494.30);
INSERT INTO `p2_bar2` VALUES ('河南省', 67853826.88, 581841.67);
INSERT INTO `p2_bar2` VALUES ('吉林省', 36927400.00, 442249.67);
INSERT INTO `p2_bar2` VALUES ('上海市', 92747800.00, 4550810.00);
INSERT INTO `p2_bar2` VALUES ('青海省', 3113347.00, 7198.74);
INSERT INTO `p2_bar2` VALUES ('江西省', 67544776.00, 1082141.68);
INSERT INTO `p2_bar2` VALUES ('安徽省', 80321804.30, 1788169.94);
INSERT INTO `p2_bar2` VALUES ('北京', 76221683.78, 8594538.00);
INSERT INTO `p2_bar2` VALUES ('江苏省', 23191432.00, 6663246.43);
INSERT INTO `p2_bar2` VALUES ('云南省', 87711125.18, 513106.83);

-- ----------------------------
-- Table structure for p2_box
-- ----------------------------
DROP TABLE IF EXISTS `p2_box`;
CREATE TABLE `p2_box`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_box
-- ----------------------------
INSERT INTO `p2_box` VALUES ('广东省', 62742153.00);
INSERT INTO `p2_box` VALUES ('云南省', 92428025.18);
INSERT INTO `p2_box` VALUES ('浙江省', 7129839.00);
INSERT INTO `p2_box` VALUES ('四川省', 88251744.00);
INSERT INTO `p2_box` VALUES ('山东省', 36492461.20);
INSERT INTO `p2_box` VALUES ('贵州省', 69568489.27);
INSERT INTO `p2_box` VALUES ('天津', 67970499.66);
INSERT INTO `p2_box` VALUES ('宁夏', 5330818.00);
INSERT INTO `p2_box` VALUES ('北京', 76221684.00);
INSERT INTO `p2_box` VALUES ('江西省', 71178676.00);
INSERT INTO `p2_box` VALUES ('湖南省', 68590169.50);
INSERT INTO `p2_box` VALUES ('海南省', 53919368.00);
INSERT INTO `p2_box` VALUES ('辽宁省', 34999465.00);
INSERT INTO `p2_box` VALUES ('安徽省', 96481204.25);
INSERT INTO `p2_box` VALUES ('重庆市', 49209845.00);
INSERT INTO `p2_box` VALUES ('湖北省', 90817918.17);
INSERT INTO `p2_box` VALUES ('广西', 21335317.58);
INSERT INTO `p2_box` VALUES ('新疆', 41828319.00);
INSERT INTO `p2_box` VALUES ('山西省', 14660100.00);
INSERT INTO `p2_box` VALUES ('福建省', 33119224.46);
INSERT INTO `p2_box` VALUES ('西藏', 2768073.00);
INSERT INTO `p2_box` VALUES ('河南省', 71418126.84);
INSERT INTO `p2_box` VALUES ('河北省', 54483107.15);
INSERT INTO `p2_box` VALUES ('甘肃省', 24306587.16);
INSERT INTO `p2_box` VALUES ('吉林省', 37501500.00);
INSERT INTO `p2_box` VALUES ('内蒙古', 27042355.18);
INSERT INTO `p2_box` VALUES ('青海省', 20382047.00);
INSERT INTO `p2_box` VALUES ('上海市', 92747800.00);
INSERT INTO `p2_box` VALUES ('陕西省', 65011987.00);
INSERT INTO `p2_box` VALUES ('黑龙江省', 41313675.61);
INSERT INTO `p2_box` VALUES ('江苏省', 23191431.00);

-- ----------------------------
-- Table structure for p5_pie
-- ----------------------------
DROP TABLE IF EXISTS `p5_pie`;
CREATE TABLE `p5_pie`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_pie
-- ----------------------------
INSERT INTO `p5_pie` VALUES ('江苏省', 69834157.01);
INSERT INTO `p5_pie` VALUES ('广东省', 28379231.93);
INSERT INTO `p5_pie` VALUES ('浙江省', 49693592.40);
INSERT INTO `p5_pie` VALUES ('四川省', 96924093.65);
INSERT INTO `p5_pie` VALUES ('山东省', 60078921.30);
INSERT INTO `p5_pie` VALUES ('北京', 36383449.78);
INSERT INTO `p5_pie` VALUES ('湖南省', 79163766.21);
INSERT INTO `p5_pie` VALUES ('江西省', 75119767.76);
INSERT INTO `p5_pie` VALUES ('辽宁省', 55704371.53);
INSERT INTO `p5_pie` VALUES ('湖北省', 91459214.80);
INSERT INTO `p5_pie` VALUES ('广西', 29375454.63);
INSERT INTO `p5_pie` VALUES ('安徽省', 92838993.88);
INSERT INTO `p5_pie` VALUES ('山西省', 85582283.65);
INSERT INTO `p5_pie` VALUES ('福建省', 72374144.64);
INSERT INTO `p5_pie` VALUES ('河南省', 71926718.57);
INSERT INTO `p5_pie` VALUES ('吉林省', 40023147.69);
INSERT INTO `p5_pie` VALUES ('内蒙古', 32585868.73);
INSERT INTO `p5_pie` VALUES ('河北省', 28561870.50);
INSERT INTO `p5_pie` VALUES ('上海市', 24603470.00);
INSERT INTO `p5_pie` VALUES ('陕西省', 69000384.34);
INSERT INTO `p5_pie` VALUES ('黑龙江省', 44561454.77);
INSERT INTO `p5_pie` VALUES ('云南省', 91302872.99);
INSERT INTO `p5_pie` VALUES ('天津', 79951276.16);
INSERT INTO `p5_pie` VALUES ('贵州省', 70090179.21);
INSERT INTO `p5_pie` VALUES ('海南省', 57762554.34);
INSERT INTO `p5_pie` VALUES ('重庆市', 52113417.00);
INSERT INTO `p5_pie` VALUES ('新疆', 43877779.00);
INSERT INTO `p5_pie` VALUES ('甘肃省', 24530654.60);
INSERT INTO `p5_pie` VALUES ('宁夏', 5333070.02);
INSERT INTO `p5_pie` VALUES ('青海省', 3163738.18);
INSERT INTO `p5_pie` VALUES ('西藏', 3131205.00);

-- ----------------------------
-- Table structure for p5_thermal
-- ----------------------------
DROP TABLE IF EXISTS `p5_thermal`;
CREATE TABLE `p5_thermal`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `income2011` decimal(10, 2) NULL DEFAULT NULL,
  `income2012` decimal(10, 2) NULL DEFAULT NULL,
  `income2013` decimal(10, 2) NULL DEFAULT NULL,
  `income2014` decimal(10, 2) NULL DEFAULT NULL,
  `income2015` decimal(10, 2) NULL DEFAULT NULL,
  `income2016` decimal(10, 2) NULL DEFAULT NULL,
  `income2017` decimal(10, 2) NULL DEFAULT NULL,
  `income2018` decimal(10, 2) NULL DEFAULT NULL,
  `income2019` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p5_thermal
-- ----------------------------
INSERT INTO `p5_thermal` VALUES ('河南省', 74298.00, 92302.00, 103089.00, 3179206.00, 4909077.00, 6461147.00, 8440934.00, 10866799.42, 13914319.00);
INSERT INTO `p5_thermal` VALUES ('广东省', 10989342.10, 11531345.70, 13685066.50, 12841183.80, 15309142.40, 17243613.81, 20471727.24, 24012643.86, 26723711.53);
INSERT INTO `p5_thermal` VALUES ('海南省', 54299.00, 54642.00, 593386.00, 358963.00, 833251.00, 1004324.00, 1145539.00, 1344190.52, 1513864.01);
INSERT INTO `p5_thermal` VALUES ('重庆市', 96859.00, 114387.00, 2168359.00, 2024461.00, 2571356.00, 2976752.00, 3431904.00, 4404117.00, 5615139.00);
INSERT INTO `p5_thermal` VALUES ('四川省', 67256.00, 95130.00, 3680673.00, 3860824.00, 5184850.00, 6450999.00, 8691201.00, 10852995.68, 10300056.54);
INSERT INTO `p5_thermal` VALUES ('辽宁省', 267855.00, 3066409.00, 4361210.00, 4393243.00, 5669560.00, 7257640.00, 9611392.00, 13008504.10, 17422926.00);
INSERT INTO `p5_thermal` VALUES ('新疆', 48279.00, 53228.00, 502338.00, 491155.00, 606702.00, 733941.00, 856965.00, 1009051.00, 1132695.00);
INSERT INTO `p5_thermal` VALUES ('青海省', 4410.00, 5075.00, 2611.00, 0.00, 0.00, 186141.00, 264739.00, 0.00, 0.00);
INSERT INTO `p5_thermal` VALUES ('湖北省', 104568.17, 136157.42, 3641498.39, 3541880.99, 3650054.33, 4556661.33, 5189246.80, 6299745.51, 7158153.04);
INSERT INTO `p5_thermal` VALUES ('云南省', 130634.00, 149240.00, 1938929.00, 1946753.00, 1947644.00, 2370372.00, 2805959.00, 3127031.84, 3619975.65);
INSERT INTO `p5_thermal` VALUES ('北京', 8767600.00, 10942000.00, 11477000.00, 8390000.00, 13669000.00, 15534000.00, 17645200.00, 20742000.00, 22192000.00);
INSERT INTO `p5_thermal` VALUES ('山西省', 490716.97, 1050199.47, 1253934.37, 963884.10, 1596665.34, 2900370.10, 4233949.92, 5791417.38, 7422951.64);
INSERT INTO `p5_thermal` VALUES ('黑龙江省', 196533.00, 264335.00, 1249428.00, 1459805.00, 1744669.00, 2041143.00, 2715241.00, 3359684.30, 4184016.06);
INSERT INTO `p5_thermal` VALUES ('浙江省', 359751.00, 494102.00, 8785756.00, 9549896.00, 12160943.00, 14970982.00, 18099946.00, 21862537.00, 25596863.00);
INSERT INTO `p5_thermal` VALUES ('福建省', 692237.00, 818574.46, 958374.00, 928227.00, 1149043.00, 3781070.00, 5221458.00, 6396826.15, 4111969.00);
INSERT INTO `p5_thermal` VALUES ('西藏', 0.00, 0.00, 41871.00, 44710.00, 65320.00, 98083.00, 154643.00, 259571.00, 129854.00);
INSERT INTO `p5_thermal` VALUES ('广西', 182868.00, 177219.00, 2114341.90, 2029005.00, 2422886.00, 2858745.00, 3404905.00, 4404057.19, 5192619.96);
INSERT INTO `p5_thermal` VALUES ('贵州省', 134526.00, 17283.00, 777382.00, 516005.00, 689859.00, 977396.00, 1802721.00, 2550249.05, 3785764.85);
INSERT INTO `p5_thermal` VALUES ('天津', 162232.00, 196119.00, 4139866.00, 4180829.00, 5140171.00, 5776310.00, 438137.00, 7404297.00, 8808073.00);
INSERT INTO `p5_thermal` VALUES ('宁夏', 1309.00, 1911.00, 98017.00, 102695.00, 151197.00, 0.00, 0.00, 316246.32, 403304.34);
INSERT INTO `p5_thermal` VALUES ('吉林省', 20692.00, 32991.00, 1029832.00, 1311065.00, 1635574.00, 2025852.00, 2445018.00, 3111599.17, 4003551.65);
INSERT INTO `p5_thermal` VALUES ('上海市', 1129100.00, 1265600.00, 11530500.00, 12235100.00, 14325700.00, 15573300.00, 16972700.00, 19429100.00, 19643000.00);
INSERT INTO `p5_thermal` VALUES ('江苏省', 6381902.00, 7333665.00, 9036411.00, 10542316.00, 14137508.00, 17838018.00, 22071941.00, 27510900.00, 32683942.17);
INSERT INTO `p5_thermal` VALUES ('安徽省', 1583772.00, 1844039.00, 2139125.00, 1948818.00, 2626104.00, 3039047.00, 4090045.00, 5677626.66, 7320317.80);
INSERT INTO `p5_thermal` VALUES ('江西省', 39781.00, 49217.00, 1901534.00, 1968622.00, 2397932.00, 3187828.00, 3898127.00, 4624378.00, 5460990.00);
INSERT INTO `p5_thermal` VALUES ('陕西省', 1449642.23, 1647637.76, 2034646.15, 1804248.29, 2561144.81, 2971898.64, 3572924.90, 4448670.10, 5057444.60);
INSERT INTO `p5_thermal` VALUES ('甘肃省', 32753.00, 23989.00, 266249.00, 205668.00, 497767.00, 561180.00, 719816.00, 1012491.00, 1296131.11);
INSERT INTO `p5_thermal` VALUES ('山东省', 572984.00, 1230880.00, 6045987.00, 5686984.00, 2833053.00, 10292161.00, 12861835.00, 16453694.30, 20060036.00);
INSERT INTO `p5_thermal` VALUES ('湖南省', 154742.00, 189476.00, 2420070.00, 2935232.00, 3674670.00, 4486361.00, 5835345.00, 7264923.27, 8520592.18);
INSERT INTO `p5_thermal` VALUES ('河北省', 407711.00, 636559.00, 2768236.00, 2042320.00, 3479258.00, 4213698.00, 5069668.00, 5783238.72, 5546362.90);
INSERT INTO `p5_thermal` VALUES ('内蒙古', 39396.00, 35231.00, 718567.00, 825750.00, 1251146.00, 1576918.00, 2441351.00, 3350980.30, 4347416.00);

-- ----------------------------
-- Table structure for p4_wordcloud
-- ----------------------------
DROP TABLE IF EXISTS `p4_wordcloud`;
CREATE TABLE `p4_wordcloud`  (
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` int NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_wordcloud
-- ----------------------------
INSERT INTO `p4_wordcloud` VALUES ('广东', 26);
INSERT INTO `p4_wordcloud` VALUES ('云南', 38);
INSERT INTO `p4_wordcloud` VALUES ('内蒙古', 23);
INSERT INTO `p4_wordcloud` VALUES ('湖北', 23);
INSERT INTO `p4_wordcloud` VALUES ('新疆', 21);
INSERT INTO `p4_wordcloud` VALUES ('海南', 25);
INSERT INTO `p4_wordcloud` VALUES ('西藏', 26);
INSERT INTO `p4_wordcloud` VALUES ('陕西', 21);
INSERT INTO `p4_wordcloud` VALUES ('香港', 11);
INSERT INTO `p4_wordcloud` VALUES ('天津', 15);
INSERT INTO `p4_wordcloud` VALUES ('广西', 30);
INSERT INTO `p4_wordcloud` VALUES ('河南', 39);
INSERT INTO `p4_wordcloud` VALUES ('贵州', 20);
INSERT INTO `p4_wordcloud` VALUES ('江苏', 42);
INSERT INTO `p4_wordcloud` VALUES ('宁夏', 13);
INSERT INTO `p4_wordcloud` VALUES ('青海', 15);
INSERT INTO `p4_wordcloud` VALUES ('福建', 25);
INSERT INTO `p4_wordcloud` VALUES ('黑龙江', 16);
INSERT INTO `p4_wordcloud` VALUES ('辽宁', 22);
INSERT INTO `p4_wordcloud` VALUES ('重庆', 20);
INSERT INTO `p4_wordcloud` VALUES ('安徽', 31);
INSERT INTO `p4_wordcloud` VALUES ('山东', 25);
INSERT INTO `p4_wordcloud` VALUES ('澳门', 9);
INSERT INTO `p4_wordcloud` VALUES ('湖南', 22);
INSERT INTO `p4_wordcloud` VALUES ('台湾', 15);
INSERT INTO `p4_wordcloud` VALUES ('上海', 20);
INSERT INTO `p4_wordcloud` VALUES ('山西', 32);
INSERT INTO `p4_wordcloud` VALUES ('甘肃', 27);
INSERT INTO `p4_wordcloud` VALUES ('北京', 29);
INSERT INTO `p4_wordcloud` VALUES ('河北', 32);
INSERT INTO `p4_wordcloud` VALUES ('江西', 25);
INSERT INTO `p4_wordcloud` VALUES ('浙江', 22);
INSERT INTO `p4_wordcloud` VALUES ('吉林', 10);
INSERT INTO `p4_wordcloud` VALUES ('四川', 26);

-- ----------------------------
-- Table structure for p1_bar2
-- ----------------------------
DROP TABLE IF EXISTS `p1_bar2`;
CREATE TABLE `p1_bar2`  (
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `num` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_bar2
-- ----------------------------
INSERT INTO `p1_bar2` VALUES ('重庆市', 272.00);
INSERT INTO `p1_bar2` VALUES ('北京市', 216.00);
INSERT INTO `p1_bar2` VALUES ('杭州市', 166.00);
INSERT INTO `p1_bar2` VALUES ('嘉兴市', 151.00);
INSERT INTO `p1_bar2` VALUES ('临沂市', 150.00);
INSERT INTO `p1_bar2` VALUES ('绍兴市', 148.00);
INSERT INTO `p1_bar2` VALUES ('台州市', 141.00);
INSERT INTO `p1_bar2` VALUES ('上海市', 139.00);
INSERT INTO `p1_bar2` VALUES ('遵义市', 129.00);
INSERT INTO `p1_bar2` VALUES ('温州市', 122.00);
INSERT INTO `p1_bar2` VALUES ('保山市', 114.00);
INSERT INTO `p1_bar2` VALUES ('宁波市', 111.00);
INSERT INTO `p1_bar2` VALUES ('金华市', 110.00);
INSERT INTO `p1_bar2` VALUES ('丽水市', 109.00);
INSERT INTO `p1_bar2` VALUES ('湖州市', 109.00);
INSERT INTO `p1_bar2` VALUES ('衢州市', 107.00);
INSERT INTO `p1_bar2` VALUES ('西安市', 101.00);
INSERT INTO `p1_bar2` VALUES ('青岛市', 101.00);
INSERT INTO `p1_bar2` VALUES ('天津市', 100.00);
INSERT INTO `p1_bar2` VALUES ('济宁市', 100.00);
INSERT INTO `p1_bar2` VALUES ('桂林市', 98.00);
INSERT INTO `p1_bar2` VALUES ('甘孜藏族自治州', 97.00);
INSERT INTO `p1_bar2` VALUES ('成都市', 96.00);
INSERT INTO `p1_bar2` VALUES ('南宁市', 95.00);
INSERT INTO `p1_bar2` VALUES ('潍坊市', 92.00);
INSERT INTO `p1_bar2` VALUES ('黔东南苗族侗族自治州', 91.00);
INSERT INTO `p1_bar2` VALUES ('广州市', 90.00);
INSERT INTO `p1_bar2` VALUES ('十堰市', 90.00);
INSERT INTO `p1_bar2` VALUES ('沈阳市', 90.00);
INSERT INTO `p1_bar2` VALUES ('黄冈市', 87.00);
INSERT INTO `p1_bar2` VALUES ('抚州市', 85.00);
INSERT INTO `p1_bar2` VALUES ('济南市', 85.00);
INSERT INTO `p1_bar2` VALUES ('伊犁哈萨克自治州', 84.00);
INSERT INTO `p1_bar2` VALUES ('阿坝藏族羌族自治州', 82.00);
INSERT INTO `p1_bar2` VALUES ('烟台市', 81.00);
INSERT INTO `p1_bar2` VALUES ('渭南市', 79.00);
INSERT INTO `p1_bar2` VALUES ('哈尔滨市', 75.00);
INSERT INTO `p1_bar2` VALUES ('福州市', 73.00);
INSERT INTO `p1_bar2` VALUES ('黔南布依族苗族自治州', 73.00);
INSERT INTO `p1_bar2` VALUES ('淄博市', 73.00);

-- ----------------------------
-- Table structure for p1_scatter
-- ----------------------------
DROP TABLE IF EXISTS `p1_scatter`;
CREATE TABLE `p1_scatter`  (
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `price` decimal(10, 2) NULL DEFAULT NULL,
  `sale` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p1_scatter
-- ----------------------------
INSERT INTO `p1_scatter` VALUES ('上海中心大厦上海之巅观光厅', 153.00, 1212.00);
INSERT INTO `p1_scatter` VALUES ('上海欢乐谷', 228.90, 750.00);
INSERT INTO `p1_scatter` VALUES ('迪士尼小镇', 393.40, 680.00);
INSERT INTO `p1_scatter` VALUES ('上海海洋水族馆', 154.00, 676.00);
INSERT INTO `p1_scatter` VALUES ('创极速光轮', 319.00, 216.00);
INSERT INTO `p1_scatter` VALUES ('加勒比海盗——沉落宝藏之战', 319.00, 154.00);
INSERT INTO `p1_scatter` VALUES ('EPSON teamLab 无界美术馆 teamLab Borderless Shanghai', 219.00, 102.00);
INSERT INTO `p1_scatter` VALUES ('金色童话盛典', 319.00, 90.00);
INSERT INTO `p1_scatter` VALUES ('玉龙雪山', 388.00, 974.00);
INSERT INTO `p1_scatter` VALUES ('青鱼湾水上乐园', 103.00, 634.00);
INSERT INTO `p1_scatter` VALUES ('丽江千古情景区', 280.00, 542.00);
INSERT INTO `p1_scatter` VALUES ('石林', 178.00, 472.00);
INSERT INTO `p1_scatter` VALUES ('七彩云南古滇温泉山庄', 185.00, 256.00);
INSERT INTO `p1_scatter` VALUES ('昆明融创海世界', 180.00, 158.00);
INSERT INTO `p1_scatter` VALUES ('普者黑', 180.00, 146.00);
INSERT INTO `p1_scatter` VALUES ('冰川公园', 188.00, 132.00);
INSERT INTO `p1_scatter` VALUES ('坝美景区', 180.00, 118.00);
INSERT INTO `p1_scatter` VALUES ('牦牛坪索道', 220.00, 108.00);
INSERT INTO `p1_scatter` VALUES ('傣秀剧场', 328.00, 84.00);
INSERT INTO `p1_scatter` VALUES ('印象丽江', 196.00, 78.00);
INSERT INTO `p1_scatter` VALUES ('蓝月谷', 188.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('玉龙雪山索道', 368.00, 70.00);
INSERT INTO `p1_scatter` VALUES ('观音峡', 190.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('室韦俄罗斯民族乡', 450.00, 48.00);
INSERT INTO `p1_scatter` VALUES ('根河源国家湿地公园', 500.00, 64.00);
INSERT INTO `p1_scatter` VALUES ('巴尔虎部落', 180.00, 59.00);
INSERT INTO `p1_scatter` VALUES ('呼伦贝尔古城', 200.00, 61.00);
INSERT INTO `p1_scatter` VALUES ('内蒙古博物馆', 785.00, 92.00);
INSERT INTO `p1_scatter` VALUES ('公主湖', 468.00, 82.00);
INSERT INTO `p1_scatter` VALUES ('老鹰嘴', 500.00, 39.00);
INSERT INTO `p1_scatter` VALUES ('鄂尔多斯康巴什旅游区', 1195.00, 93.00);
INSERT INTO `p1_scatter` VALUES ('乌兰布统草原', 468.00, 55.00);
INSERT INTO `p1_scatter` VALUES ('驼峰岭天池', 1580.00, 62.00);
INSERT INTO `p1_scatter` VALUES ('乌苏浪子湖', 1580.00, 91.00);
INSERT INTO `p1_scatter` VALUES ('乌兰布统旅游区', 538.00, 68.00);
INSERT INTO `p1_scatter` VALUES ('阿尔山天池', 1580.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('七仙湖草原', 1580.00, 63.00);
INSERT INTO `p1_scatter` VALUES ('额尔古纳界河', 268.00, 54.00);
INSERT INTO `p1_scatter` VALUES ('黑山头城址', 450.00, 80.00);
INSERT INTO `p1_scatter` VALUES ('临江屯', 500.00, 31.00);
INSERT INTO `p1_scatter` VALUES ('北京海洋馆', 175.00, 1686.00);
INSERT INTO `p1_scatter` VALUES ('北京欢乐谷', 299.00, 1270.00);
INSERT INTO `p1_scatter` VALUES ('古北口长城', 199.00, 110.00);
INSERT INTO `p1_scatter` VALUES ('古北水镇司马台新村山水城', 278.00, 106.00);
INSERT INTO `p1_scatter` VALUES ('北投春天酒店汤屋温泉', 394.00, 38.00);
INSERT INTO `p1_scatter` VALUES ('长白山景区', 199.00, 78.00);
INSERT INTO `p1_scatter` VALUES ('长白山北景区', 199.00, 70.00);
INSERT INTO `p1_scatter` VALUES ('银环湖', 268.00, 20.00);
INSERT INTO `p1_scatter` VALUES ('帽儿山', 328.00, 8.00);
INSERT INTO `p1_scatter` VALUES ('长白山地下森林', 268.00, 89.00);
INSERT INTO `p1_scatter` VALUES ('朝鲜族民俗风情园', 328.00, 53.00);
INSERT INTO `p1_scatter` VALUES ('长白口岸', 388.00, 51.00);
INSERT INTO `p1_scatter` VALUES ('图们江大桥', 328.00, 50.00);
INSERT INTO `p1_scatter` VALUES ('锦江木屋村', 388.00, 65.00);
INSERT INTO `p1_scatter` VALUES ('王池', 618.00, 64.00);
INSERT INTO `p1_scatter` VALUES ('中国朝鲜族非物质文化遗产展览馆', 328.00, 65.00);
INSERT INTO `p1_scatter` VALUES ('双阳太平飞行营地', 780.00, 71.00);
INSERT INTO `p1_scatter` VALUES ('延边州博物馆', 328.00, 33.00);
INSERT INTO `p1_scatter` VALUES ('防川风景区', 268.00, 85.00);
INSERT INTO `p1_scatter` VALUES ('美人松苑', 689.00, 84.00);
INSERT INTO `p1_scatter` VALUES ('洋馆坪路堤', 268.00, 81.00);
INSERT INTO `p1_scatter` VALUES ('长白朝鲜族民俗村', 218.00, 82.00);
INSERT INTO `p1_scatter` VALUES ('中朝界碑', 618.00, 72.00);
INSERT INTO `p1_scatter` VALUES ('折多山', 218.00, 734.00);
INSERT INTO `p1_scatter` VALUES ('剪子弯山', 672.00, 678.00);
INSERT INTO `p1_scatter` VALUES ('毕棚沟滑雪场', 108.00, 622.00);
INSERT INTO `p1_scatter` VALUES ('康定情歌木格措风景区', 195.00, 494.00);
INSERT INTO `p1_scatter` VALUES ('绵阳方特东方神画', 299.00, 432.00);
INSERT INTO `p1_scatter` VALUES ('稻城亚丁', 266.00, 398.00);
INSERT INTO `p1_scatter` VALUES ('达瓦更扎', 248.00, 390.00);
INSERT INTO `p1_scatter` VALUES ('碧峰峡动物园区', 175.00, 314.00);
INSERT INTO `p1_scatter` VALUES ('海滨城浩海立方海洋馆', 188.00, 276.00);
INSERT INTO `p1_scatter` VALUES ('黄龙溪蝴蝶迎新主题园', 180.00, 200.00);
INSERT INTO `p1_scatter` VALUES ('成都海昌极地海洋公园', 168.00, 1410.00);
INSERT INTO `p1_scatter` VALUES ('成都融创雪世界', 298.00, 166.00);
INSERT INTO `p1_scatter` VALUES ('天津海昌极地海洋公园', 234.00, 792.00);
INSERT INTO `p1_scatter` VALUES ('天津泰达航母主题公园', 220.00, 236.00);
INSERT INTO `p1_scatter` VALUES ('天津方特欢乐世界', 280.00, 216.00);
INSERT INTO `p1_scatter` VALUES ('盘山塔林', 385.00, 12.00);
INSERT INTO `p1_scatter` VALUES ('黄沙古渡原生态旅游区', 178.00, 182.00);
INSERT INTO `p1_scatter` VALUES ('览山公园', 329.00, 20.00);
INSERT INTO `p1_scatter` VALUES ('钟鼓楼', 329.00, 56.00);
INSERT INTO `p1_scatter` VALUES ('宁夏银川黄河高尔夫俱乐部', 880.00, 79.00);
INSERT INTO `p1_scatter` VALUES ('凤凰岛旅游区', 930.00, 2.00);
INSERT INTO `p1_scatter` VALUES ('奇石山滑雪场景区', 288.00, 38.00);
INSERT INTO `p1_scatter` VALUES ('贺兰山风景区', 598.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('沙坡头盛典', 238.00, 70.00);
INSERT INTO `p1_scatter` VALUES ('宁夏博物馆', 329.00, 42.00);
INSERT INTO `p1_scatter` VALUES ('万亩枸杞观光园', 238.00, 64.00);
INSERT INTO `p1_scatter` VALUES ('芜湖方特东方神画', 265.00, 338.00);
INSERT INTO `p1_scatter` VALUES ('芜湖方特梦幻王国', 245.00, 308.00);
INSERT INTO `p1_scatter` VALUES ('芜湖新华联大白鲸海洋公园', 188.00, 262.00);
INSERT INTO `p1_scatter` VALUES ('黄山温泉-天下名泉', 198.00, 42.00);
INSERT INTO `p1_scatter` VALUES ('泰山', 114.80, 1686.00);
INSERT INTO `p1_scatter` VALUES ('青岛海昌极地海洋公园', 201.00, 1364.00);
INSERT INTO `p1_scatter` VALUES ('青岛海底世界', 121.00, 1336.00);
INSERT INTO `p1_scatter` VALUES ('西霞口神雕山野生动物园', 150.00, 958.00);
INSERT INTO `p1_scatter` VALUES ('济南野生动物世界', 149.80, 840.00);
INSERT INTO `p1_scatter` VALUES ('崂山太清景区', 130.00, 830.00);
INSERT INTO `p1_scatter` VALUES ('烟台海昌鲸鲨海洋公园', 103.00, 712.00);
INSERT INTO `p1_scatter` VALUES ('泉城海洋极地世界', 176.00, 492.00);
INSERT INTO `p1_scatter` VALUES ('泉城欧乐堡梦幻世界', 199.00, 478.00);
INSERT INTO `p1_scatter` VALUES ('崂山', 190.00, 424.00);
INSERT INTO `p1_scatter` VALUES ('青岛方特梦幻王国', 227.80, 348.00);
INSERT INTO `p1_scatter` VALUES ('泉城欧乐堡动物王国', 179.00, 324.00);
INSERT INTO `p1_scatter` VALUES ('济南方特东方神画', 224.00, 248.00);
INSERT INTO `p1_scatter` VALUES ('林海', 245.00, 132.00);
INSERT INTO `p1_scatter` VALUES ('泰安刘老根大舞台', 508.00, 114.00);
INSERT INTO `p1_scatter` VALUES ('万鸟岛', 190.00, 112.00);
INSERT INTO `p1_scatter` VALUES ('平遥古城', 124.00, 1576.00);
INSERT INTO `p1_scatter` VALUES ('云冈石窟', 120.00, 972.00);
INSERT INTO `p1_scatter` VALUES ('又见平遥', 238.00, 754.00);
INSERT INTO `p1_scatter` VALUES ('大同方特欢乐世界', 280.00, 262.00);
INSERT INTO `p1_scatter` VALUES ('深圳野生动物园', 195.00, 1280.00);
INSERT INTO `p1_scatter` VALUES ('珠海横琴长隆国际大马戏', 244.80, 858.00);
INSERT INTO `p1_scatter` VALUES ('广州正佳极地海洋世界', 114.00, 750.00);
INSERT INTO `p1_scatter` VALUES ('外伶仃岛', 238.00, 598.00);
INSERT INTO `p1_scatter` VALUES ('港珠澳大桥', 173.00, 398.00);
INSERT INTO `p1_scatter` VALUES ('深圳平安金融中心', 174.30, 326.00);
INSERT INTO `p1_scatter` VALUES ('东部华侨城大侠谷', 178.00, 284.00);
INSERT INTO `p1_scatter` VALUES ('港珠澳大桥海上游', 218.00, 182.00);
INSERT INTO `p1_scatter` VALUES ('漓江三星级游船', 124.00, 1382.00);
INSERT INTO `p1_scatter` VALUES ('北海海底世界', 118.00, 1144.00);
INSERT INTO `p1_scatter` VALUES ('德天跨国瀑布', 110.00, 906.00);
INSERT INTO `p1_scatter` VALUES ('南宁方特东盟神画', 299.00, 782.00);
INSERT INTO `p1_scatter` VALUES ('阳朔如意峰', 240.00, 688.00);
INSERT INTO `p1_scatter` VALUES ('龙谷湾恐龙公园', 115.00, 686.00);
INSERT INTO `p1_scatter` VALUES ('柳州卡乐星球', 165.00, 636.00);
INSERT INTO `p1_scatter` VALUES ('印象刘三姐', 218.00, 600.00);
INSERT INTO `p1_scatter` VALUES ('桂林千古情', 280.00, 426.00);
INSERT INTO `p1_scatter` VALUES ('漓江四星级游船', 295.00, 262.00);
INSERT INTO `p1_scatter` VALUES ('交河故城', 198.00, 84.00);
INSERT INTO `p1_scatter` VALUES ('慕士塔格峰', 584.00, 10.00);
INSERT INTO `p1_scatter` VALUES ('鸭泽湖', 1699.00, 66.00);
INSERT INTO `p1_scatter` VALUES ('可可苏里', 329.00, 31.00);
INSERT INTO `p1_scatter` VALUES ('丝绸之路国际度假区', 2180.00, 67.00);
INSERT INTO `p1_scatter` VALUES ('神钟山', 1680.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('吐鲁番博物馆', 399.00, 35.00);
INSERT INTO `p1_scatter` VALUES ('南通森林野生动物园', 167.20, 1094.00);
INSERT INTO `p1_scatter` VALUES ('灵山胜境', 165.00, 1028.00);
INSERT INTO `p1_scatter` VALUES ('淹城野生动物世界', 186.50, 924.00);
INSERT INTO `p1_scatter` VALUES ('扬州瘦西湖温泉', 168.00, 806.00);
INSERT INTO `p1_scatter` VALUES ('银杏湖乐园', 180.00, 426.00);
INSERT INTO `p1_scatter` VALUES ('庐山风景名胜区', 160.00, 956.00);
INSERT INTO `p1_scatter` VALUES ('三清山', 130.00, 680.00);
INSERT INTO `p1_scatter` VALUES ('龙虎山', 160.00, 610.00);
INSERT INTO `p1_scatter` VALUES ('婺源风景区', 180.00, 406.00);
INSERT INTO `p1_scatter` VALUES ('南昌融创乐园', 197.00, 82.00);
INSERT INTO `p1_scatter` VALUES ('《寻梦龙虎山》实景演出', 178.00, 46.00);
INSERT INTO `p1_scatter` VALUES ('白石山世界地质公园', 198.00, 192.00);
INSERT INTO `p1_scatter` VALUES ('鼎盛王朝·康熙大典', 178.00, 130.00);
INSERT INTO `p1_scatter` VALUES ('辛玛王国主题乐园', 180.00, 60.00);
INSERT INTO `p1_scatter` VALUES ('邯郸方特国色春秋', 280.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('清明上河园', 120.00, 1564.00);
INSERT INTO `p1_scatter` VALUES ('银基动物王国', 200.00, 1444.00);
INSERT INTO `p1_scatter` VALUES ('郑州方特欢乐世界', 278.00, 532.00);
INSERT INTO `p1_scatter` VALUES ('大宋东京梦华', 249.00, 346.00);
INSERT INTO `p1_scatter` VALUES ('禅宗少林音乐大典', 279.00, 178.00);
INSERT INTO `p1_scatter` VALUES ('栾川竹海野生动物园（原伏牛山东北虎园）', 249.00, 62.00);
INSERT INTO `p1_scatter` VALUES ('杭州黄龙洞', 118.00, 1636.00);
INSERT INTO `p1_scatter` VALUES ('杭州乐园', 125.00, 1462.00);
INSERT INTO `p1_scatter` VALUES ('横店影视城', 255.00, 1032.00);
INSERT INTO `p1_scatter` VALUES ('印象西湖', 291.00, 926.00);
INSERT INTO `p1_scatter` VALUES ('杭州野生动物世界', 210.00, 916.00);
INSERT INTO `p1_scatter` VALUES ('云上草原', 280.00, 836.00);
INSERT INTO `p1_scatter` VALUES ('千岛湖中心湖', 185.00, 764.00);
INSERT INTO `p1_scatter` VALUES ('雅戈尔动物园', 117.40, 702.00);
INSERT INTO `p1_scatter` VALUES ('乌镇东栅', 110.00, 634.00);
INSERT INTO `p1_scatter` VALUES ('千岛湖', 185.00, 588.00);
INSERT INTO `p1_scatter` VALUES ('钱塘江', 198.00, 556.00);
INSERT INTO `p1_scatter` VALUES ('梅峰岛', 185.00, 458.00);
INSERT INTO `p1_scatter` VALUES ('罗蒙环球乐园', 215.00, 352.00);
INSERT INTO `p1_scatter` VALUES ('宁波方特东方神画', 280.00, 326.00);
INSERT INTO `p1_scatter` VALUES ('太湖龙之梦乐园', 185.00, 324.00);
INSERT INTO `p1_scatter` VALUES ('杭州长乔极地海洋公园', 349.00, 284.00);
INSERT INTO `p1_scatter` VALUES ('横店梦泉谷温泉度假区', 196.00, 272.00);
INSERT INTO `p1_scatter` VALUES ('千岛湖天屿', 186.00, 184.00);
INSERT INTO `p1_scatter` VALUES ('亚特兰蒂斯水世界', 160.00, 1534.00);
INSERT INTO `p1_scatter` VALUES ('亚特兰蒂斯失落的空间水族馆', 193.90, 1306.00);
INSERT INTO `p1_scatter` VALUES ('分界洲岛旅游区', 120.40, 1234.00);
INSERT INTO `p1_scatter` VALUES ('海南热带野生动植物园', 140.00, 644.00);
INSERT INTO `p1_scatter` VALUES ('石梅湾加井岛', 305.00, 466.00);
INSERT INTO `p1_scatter` VALUES ('海棠湾', 270.00, 362.00);
INSERT INTO `p1_scatter` VALUES ('蜈支洲岛珊瑚礁潜水俱乐部', 208.00, 230.00);
INSERT INTO `p1_scatter` VALUES ('三亚亚特兰蒂斯C秀', 258.00, 208.00);
INSERT INTO `p1_scatter` VALUES ('三亚红色娘子军演艺公园', 188.00, 74.00);
INSERT INTO `p1_scatter` VALUES ('武汉海昌极地海洋公园', 115.00, 974.00);
INSERT INTO `p1_scatter` VALUES ('武当山', 230.00, 574.00);
INSERT INTO `p1_scatter` VALUES ('三峡人家', 200.00, 472.00);
INSERT INTO `p1_scatter` VALUES ('荆州方特东方神画', 275.00, 400.00);
INSERT INTO `p1_scatter` VALUES ('知音号', 218.00, 370.00);
INSERT INTO `p1_scatter` VALUES ('阳新天空之城', 185.00, 314.00);
INSERT INTO `p1_scatter` VALUES ('两坝一峡', 188.00, 228.00);
INSERT INTO `p1_scatter` VALUES ('晴川阁', 459.00, 200.00);
INSERT INTO `p1_scatter` VALUES ('神农架国际生态旅游区', 180.00, 192.00);
INSERT INTO `p1_scatter` VALUES ('张家界大峡谷玻璃桥', 219.00, 286.00);
INSERT INTO `p1_scatter` VALUES ('株洲方特欢乐世界', 299.00, 140.00);
INSERT INTO `p1_scatter` VALUES ('长沙方特东方神画', 320.00, 130.00);
INSERT INTO `p1_scatter` VALUES ('湘江欢乐城', 170.00, 94.00);
INSERT INTO `p1_scatter` VALUES ('株洲方特梦幻王国', 299.00, 80.00);
INSERT INTO `p1_scatter` VALUES ('魅力湘西', 228.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('热市云顶温泉旅游度假区', 172.00, 54.00);
INSERT INTO `p1_scatter` VALUES ('常德卡乐星球欢乐世界', 190.00, 54.00);
INSERT INTO `p1_scatter` VALUES ('湘江欢乐城-欢乐雪域', 170.00, 54.00);
INSERT INTO `p1_scatter` VALUES ('莽山五指峰景区', 300.00, 52.00);
INSERT INTO `p1_scatter` VALUES ('张家界千古情', 279.00, 34.00);
INSERT INTO `p1_scatter` VALUES ('澳门环岛游', 173.00, 116.00);
INSERT INTO `p1_scatter` VALUES ('澳门塔蹦极（笨猪跳）', 1623.00, 10.00);
INSERT INTO `p1_scatter` VALUES ('福龙葡国餐', 248.00, 91.00);
INSERT INTO `p1_scatter` VALUES ('澳门JW万豪酒店', 438.00, 51.00);
INSERT INTO `p1_scatter` VALUES ('澳门观光塔空中漫步', 538.00, 75.00);
INSERT INTO `p1_scatter` VALUES ('澳门观光塔百步登天', 1488.00, 62.00);
INSERT INTO `p1_scatter` VALUES ('澳门新濠影汇传奇英雄科技城', 230.00, 50.00);
INSERT INTO `p1_scatter` VALUES ('澳门四季酒店鸣诗餐厅', 217.00, 46.00);
INSERT INTO `p1_scatter` VALUES ('澳门维景酒店翠庐咖啡室', 205.00, 56.00);
INSERT INTO `p1_scatter` VALUES ('澳门观光塔高飞跳', 1623.00, 94.00);
INSERT INTO `p1_scatter` VALUES ('敦煌莫高窟', 265.00, 570.00);
INSERT INTO `p1_scatter` VALUES ('又见敦煌', 298.00, 262.00);
INSERT INTO `p1_scatter` VALUES ('敦煌盛典', 238.00, 90.00);
INSERT INTO `p1_scatter` VALUES ('麦积山风景名胜区', 198.00, 40.00);
INSERT INTO `p1_scatter` VALUES ('嘉峪关方特欢乐世界', 260.00, 26.00);
INSERT INTO `p1_scatter` VALUES ('白石崖', 698.00, 34.00);
INSERT INTO `p1_scatter` VALUES ('西晋壁画墓', 228.00, 61.00);
INSERT INTO `p1_scatter` VALUES ('武夷山', 259.90, 1134.00);
INSERT INTO `p1_scatter` VALUES ('武夷山印象大红袍', 198.00, 938.00);
INSERT INTO `p1_scatter` VALUES ('厦门方特梦幻王国', 299.00, 772.00);
INSERT INTO `p1_scatter` VALUES ('灵玲国际马戏城', 204.90, 438.00);
INSERT INTO `p1_scatter` VALUES ('福州欧乐堡海洋世界', 200.50, 318.00);
INSERT INTO `p1_scatter` VALUES ('火山岛自然生态风景区', 228.00, 248.00);
INSERT INTO `p1_scatter` VALUES ('福建天柱山欢乐大世界', 170.00, 186.00);
INSERT INTO `p1_scatter` VALUES ('厦门方特东方神画', 299.00, 168.00);
INSERT INTO `p1_scatter` VALUES ('石牛山景区', 274.80, 90.00);
INSERT INTO `p1_scatter` VALUES ('《文成公主》', 248.00, 462.00);
INSERT INTO `p1_scatter` VALUES ('雅鲁藏布大峡谷', 240.00, 120.00);
INSERT INTO `p1_scatter` VALUES ('纳木错圣象天门', 450.00, 44.00);
INSERT INTO `p1_scatter` VALUES ('鲁朗林海', 278.00, 18.00);
INSERT INTO `p1_scatter` VALUES ('珠峰大本营', 849.00, 16.00);
INSERT INTO `p1_scatter` VALUES ('珠穆朗玛峰', 849.00, 8.00);
INSERT INTO `p1_scatter` VALUES ('扎什伦布寺', 360.00, 6.00);
INSERT INTO `p1_scatter` VALUES ('古格王国遗址', 1266.00, 4.00);
INSERT INTO `p1_scatter` VALUES ('罗布林卡', 458.00, 4.00);
INSERT INTO `p1_scatter` VALUES ('拉昂错', 1266.00, 2.00);
INSERT INTO `p1_scatter` VALUES ('桃花沟', 1380.00, 2.00);
INSERT INTO `p1_scatter` VALUES ('然乌湖', 2666.00, 61.00);
INSERT INTO `p1_scatter` VALUES ('巴松措漂流', 389.00, 56.00);
INSERT INTO `p1_scatter` VALUES ('小昭寺', 388.00, 69.00);
INSERT INTO `p1_scatter` VALUES ('奇林峡风景区', 180.00, 71.00);
INSERT INTO `p1_scatter` VALUES ('哲蚌寺', 458.00, 93.00);
INSERT INTO `p1_scatter` VALUES ('羊八井寺', 398.00, 90.00);
INSERT INTO `p1_scatter` VALUES ('羌塘草原', 2888.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('盐井盐田', 2400.00, 86.00);
INSERT INTO `p1_scatter` VALUES ('药王山', 398.00, 50.00);
INSERT INTO `p1_scatter` VALUES ('鲁普岩寺', 499.00, 45.00);
INSERT INTO `p1_scatter` VALUES ('日布寺', 888.00, 31.00);
INSERT INTO `p1_scatter` VALUES ('比如骷髅墙', 2880.00, 96.00);
INSERT INTO `p1_scatter` VALUES ('结巴村', 819.00, 49.00);
INSERT INTO `p1_scatter` VALUES ('纳木那尼', 1388.00, 94.00);
INSERT INTO `p1_scatter` VALUES ('苯日神山', 529.00, 41.00);
INSERT INTO `p1_scatter` VALUES ('措木及日湖', 249.00, 57.00);
INSERT INTO `p1_scatter` VALUES ('鲁朗风景区', 299.00, 70.00);
INSERT INTO `p1_scatter` VALUES ('黄果树瀑布', 220.00, 1700.00);
INSERT INTO `p1_scatter` VALUES ('黄果树风景名胜区', 268.00, 700.00);
INSERT INTO `p1_scatter` VALUES ('天星桥', 220.00, 438.00);
INSERT INTO `p1_scatter` VALUES ('中国天眼科普基地', 210.00, 332.00);
INSERT INTO `p1_scatter` VALUES ('陡坡塘瀑布', 220.00, 234.00);
INSERT INTO `p1_scatter` VALUES ('蘑菇石', 198.00, 146.00);
INSERT INTO `p1_scatter` VALUES ('红云金顶', 187.00, 84.00);
INSERT INTO `p1_scatter` VALUES ('《多彩贵州风》演出', 198.00, 40.00);
INSERT INTO `p1_scatter` VALUES ('老虎滩海洋公园', 153.00, 1086.00);
INSERT INTO `p1_scatter` VALUES ('沈阳方特欢乐世界', 280.00, 460.00);
INSERT INTO `p1_scatter` VALUES ('武隆天生三桥风景区', 125.00, 1100.00);
INSERT INTO `p1_scatter` VALUES ('重庆欢乐谷', 180.00, 494.00);
INSERT INTO `p1_scatter` VALUES ('印象武隆', 200.00, 310.00);
INSERT INTO `p1_scatter` VALUES ('梦幻奥陶纪', 210.00, 242.00);
INSERT INTO `p1_scatter` VALUES ('重庆自然博物馆（新馆）', 300.00, 64.00);
INSERT INTO `p1_scatter` VALUES ('华夏文旅西安度假区', 180.00, 44.00);
INSERT INTO `p1_scatter` VALUES ('西安唐乐宫', 218.00, 42.00);
INSERT INTO `p1_scatter` VALUES ('战争史诗剧《复活的军团》', 298.00, 516.00);
INSERT INTO `p1_scatter` VALUES ('《12·12》西安事变大型实景演出', 256.00, 482.00);
INSERT INTO `p1_scatter` VALUES ('乐华恒业欢乐世界', 220.00, 266.00);
INSERT INTO `p1_scatter` VALUES ('西安千古情', 280.00, 234.00);
INSERT INTO `p1_scatter` VALUES ('华夏文旅海洋公园', 180.00, 210.00);
INSERT INTO `p1_scatter` VALUES ('华夏文旅 《驼铃传奇》秀', 180.00, 178.00);
INSERT INTO `p1_scatter` VALUES ('大唐夜宴', 280.00, 136.00);
INSERT INTO `p1_scatter` VALUES ('大唐芙蓉园《大唐追梦》', 280.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('西安世博园', 280.00, 60.00);
INSERT INTO `p1_scatter` VALUES ('西宁新华联童梦乐园', 178.00, 40.00);
INSERT INTO `p1_scatter` VALUES ('橡皮山', 1199.00, 41.00);
INSERT INTO `p1_scatter` VALUES ('湟源峡', 1199.00, 56.00);
INSERT INTO `p1_scatter` VALUES ('昆仑山口', 368.00, 82.00);
INSERT INTO `p1_scatter` VALUES ('牛心山', 1899.00, 42.00);
INSERT INTO `p1_scatter` VALUES ('昆仑泉', 368.00, 46.00);
INSERT INTO `p1_scatter` VALUES ('达坂山观景台', 1899.00, 79.00);
INSERT INTO `p1_scatter` VALUES ('黑泉水库', 880.00, 58.00);
INSERT INTO `p1_scatter` VALUES ('达玉部落景区', 188.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('门源油菜花节低空观光', 1680.00, 76.00);
INSERT INTO `p1_scatter` VALUES ('阿柔大寺', 1899.00, 52.00);
INSERT INTO `p1_scatter` VALUES ('海西大柴旦镇', 1680.00, 42.00);
INSERT INTO `p1_scatter` VALUES ('大冬树山垭口', 1899.00, 96.00);
INSERT INTO `p1_scatter` VALUES ('港珠澳大桥人工岛', 170.00, 72.00);
INSERT INTO `p1_scatter` VALUES ('香港迪士尼乐园', 319.00, 28.00);
INSERT INTO `p1_scatter` VALUES ('波塞冬海底世界', 179.00, 332.00);
INSERT INTO `p1_scatter` VALUES ('波塞冬沙滩水世界', 189.00, 170.00);
INSERT INTO `p1_scatter` VALUES ('波塞冬旅游度假区', 179.00, 46.00);
INSERT INTO `p1_scatter` VALUES ('黑瞎子岛', 398.00, 63.00);
INSERT INTO `p1_scatter` VALUES ('绿马射击场', 2000.00, 78.00);
INSERT INTO `p1_scatter` VALUES ('雪乡梦幻家园', 200.00, 79.00);
INSERT INTO `p1_scatter` VALUES ('中央大街步行街', 258.00, 84.00);
INSERT INTO `p1_scatter` VALUES ('漠河火灾纪念馆', 400.00, 68.00);

-- ----------------------------
-- Table structure for p4_scatter
-- ----------------------------
DROP TABLE IF EXISTS `p4_scatter`;
CREATE TABLE `p4_scatter`  (
  `foreigner` decimal(10, 2) NULL DEFAULT NULL,
  `abroad` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p4_scatter
-- ----------------------------
INSERT INTO `p4_scatter` VALUES (31.00, 12772.00);
INSERT INTO `p4_scatter` VALUES (38.35, 15795.00);
INSERT INTO `p4_scatter` VALUES (46.77, 15422.00);
INSERT INTO `p4_scatter` VALUES (57.10, 18830.00);
INSERT INTO `p4_scatter` VALUES (68.60, 22622.00);
INSERT INTO `p4_scatter` VALUES (76.83, 25339.00);
INSERT INTO `p4_scatter` VALUES (92.48, 34502.20);
INSERT INTO `p4_scatter` VALUES (64.46, 25920.00);
INSERT INTO `p4_scatter` VALUES (74.53, 29804.00);
INSERT INTO `p4_scatter` VALUES (84.36, 34535.20);
INSERT INTO `p4_scatter` VALUES (95.19, 38956.00);
INSERT INTO `p4_scatter` VALUES (110.79, 47953.60);
INSERT INTO `p4_scatter` VALUES (112.14, 53089.00);
INSERT INTO `p4_scatter` VALUES (68.37, 40770.38);
INSERT INTO `p4_scatter` VALUES (73.63, 48064.00);
INSERT INTO `p4_scatter` VALUES (73.81, 48255.80);
INSERT INTO `p4_scatter` VALUES (73.24, 35290.00);
INSERT INTO `p4_scatter` VALUES (73.88, 34556.00);
INSERT INTO `p4_scatter` VALUES (43.52, 2.32);
INSERT INTO `p4_scatter` VALUES (139.14, 161300.00);
INSERT INTO `p4_scatter` VALUES (146.97, 180800.00);
INSERT INTO `p4_scatter` VALUES (210.70, 227500.00);
INSERT INTO `p4_scatter` VALUES (211.60, 205300.00);
INSERT INTO `p4_scatter` VALUES (339.11, 308900.00);
INSERT INTO `p4_scatter` VALUES (452.27, 355600.00);
INSERT INTO `p4_scatter` VALUES (485.40, 396100.00);
INSERT INTO `p4_scatter` VALUES (536.76, 473700.00);
INSERT INTO `p4_scatter` VALUES (507.40, 502700.00);
INSERT INTO `p4_scatter` VALUES (489.74, 479600.00);
INSERT INTO `p4_scatter` VALUES (665.63, 640510.00);
INSERT INTO `p4_scatter` VALUES (648.31, 583500.00);
INSERT INTO `p4_scatter` VALUES (539.64, 549323.00);
INSERT INTO `p4_scatter` VALUES (511.07, 524470.00);
INSERT INTO `p4_scatter` VALUES (611.14, 570500.00);
INSERT INTO `p4_scatter` VALUES (614.64, 596000.00);
INSERT INTO `p4_scatter` VALUES (659.83, 653000.00);
INSERT INTO `p4_scatter` VALUES (671.21, 681000.00);
INSERT INTO `p4_scatter` VALUES (685.90, 737100.00);
INSERT INTO `p4_scatter` VALUES (692.12, 837600.00);
INSERT INTO `p4_scatter` VALUES (83.01, 377400.00);
INSERT INTO `p4_scatter` VALUES (32.00, 32300.00);
INSERT INTO `p4_scatter` VALUES (31.10, 31772.00);
INSERT INTO `p4_scatter` VALUES (47.17, 50773.00);
INSERT INTO `p4_scatter` VALUES (51.41, 57557.00);
INSERT INTO `p4_scatter` VALUES (64.66, 67711.00);
INSERT INTO `p4_scatter` VALUES (76.33, 80764.00);
INSERT INTO `p4_scatter` VALUES (77.85, 87174.00);
INSERT INTO `p4_scatter` VALUES (74.40, 83727.56);
INSERT INTO `p4_scatter` VALUES (86.80, 98062.00);
INSERT INTO `p4_scatter` VALUES (99.92, 119960.00);
INSERT INTO `p4_scatter` VALUES (107.73, 136216.00);
INSERT INTO `p4_scatter` VALUES (34.71, 20746.00);
INSERT INTO `p4_scatter` VALUES (43.18, 26323.00);
INSERT INTO `p4_scatter` VALUES (46.76, 31659.00);
INSERT INTO `p4_scatter` VALUES (47.81, 36249.00);
INSERT INTO `p4_scatter` VALUES (45.48, 33517.63);
INSERT INTO `p4_scatter` VALUES (43.47, 34888.81);
INSERT INTO `p4_scatter` VALUES (58.82, 48146.00);
INSERT INTO `p4_scatter` VALUES (69.39, 59839.00);
INSERT INTO `p4_scatter` VALUES (71.08, 68138.00);
INSERT INTO `p4_scatter` VALUES (31.13, 34707.00);
INSERT INTO `p4_scatter` VALUES (35.98, 42138.00);
INSERT INTO `p4_scatter` VALUES (39.87, 47439.00);
INSERT INTO `p4_scatter` VALUES (38.19, 20136.00);
INSERT INTO `p4_scatter` VALUES (41.59, 23418.00);
INSERT INTO `p4_scatter` VALUES (49.30, 27848.00);
INSERT INTO `p4_scatter` VALUES (48.00, 28959.00);
INSERT INTO `p4_scatter` VALUES (94.72, 48608.00);
INSERT INTO `p4_scatter` VALUES (115.12, 63905.00);
INSERT INTO `p4_scatter` VALUES (138.18, 74795.00);
INSERT INTO `p4_scatter` VALUES (155.59, 88916.00);
INSERT INTO `p4_scatter` VALUES (158.58, 99547.44);
INSERT INTO `p4_scatter` VALUES (149.50, 99725.29);
INSERT INTO `p4_scatter` VALUES (187.25, 125059.00);
INSERT INTO `p4_scatter` VALUES (211.99, 146998.00);
INSERT INTO `p4_scatter` VALUES (179.54, 164723.00);
INSERT INTO `p4_scatter` VALUES (31.60, 36066.50);
INSERT INTO `p4_scatter` VALUES (35.93, 39916.00);
INSERT INTO `p4_scatter` VALUES (39.12, 42995.00);
INSERT INTO `p4_scatter` VALUES (34.24, 35942.42);
INSERT INTO `p4_scatter` VALUES (36.14, 40130.63);
INSERT INTO `p4_scatter` VALUES (40.06, 45987.90);
INSERT INTO `p4_scatter` VALUES (44.82, 52348.00);
INSERT INTO `p4_scatter` VALUES (47.17, 55921.00);
INSERT INTO `p4_scatter` VALUES (35.30, 36340.00);
INSERT INTO `p4_scatter` VALUES (41.20, 42069.75);
INSERT INTO `p4_scatter` VALUES (46.48, 45435.33);
INSERT INTO `p4_scatter` VALUES (47.53, 46966.10);
INSERT INTO `p4_scatter` VALUES (49.98, 52181.00);
INSERT INTO `p4_scatter` VALUES (49.21, 55819.00);
INSERT INTO `p4_scatter` VALUES (39.70, 29244.00);
INSERT INTO `p4_scatter` VALUES (44.80, 38057.00);
INSERT INTO `p4_scatter` VALUES (63.20, 47710.00);
INSERT INTO `p4_scatter` VALUES (48.20, 42221.00);
INSERT INTO `p4_scatter` VALUES (79.10, 59734.00);
INSERT INTO `p4_scatter` VALUES (102.50, 75804.00);
INSERT INTO `p4_scatter` VALUES (123.90, 90870.00);
INSERT INTO `p4_scatter` VALUES (145.40, 112665.00);
INSERT INTO `p4_scatter` VALUES (154.37, 129610.00);
INSERT INTO `p4_scatter` VALUES (157.28, 137995.00);
INSERT INTO `p4_scatter` VALUES (187.85, 169008.00);
INSERT INTO `p4_scatter` VALUES (210.83, 195710.00);
INSERT INTO `p4_scatter` VALUES (229.88, 220165.00);
INSERT INTO `p4_scatter` VALUES (219.82, 216047.00);
INSERT INTO `p4_scatter` VALUES (225.50, 231811.00);
INSERT INTO `p4_scatter` VALUES (237.80, 293065.00);
INSERT INTO `p4_scatter` VALUES (255.60, 314944.00);
INSERT INTO `p4_scatter` VALUES (285.00, 354286.00);
INSERT INTO `p4_scatter` VALUES (77.20, 74279.10);
INSERT INTO `p4_scatter` VALUES (84.00, 73659.50);
INSERT INTO `p4_scatter` VALUES (36.40, 19080.00);
INSERT INTO `p4_scatter` VALUES (35.76, 18917.00);
INSERT INTO `p4_scatter` VALUES (35.78, 19182.00);
INSERT INTO `p4_scatter` VALUES (38.04, 22643.00);
INSERT INTO `p4_scatter` VALUES (46.40, 25857.00);
INSERT INTO `p4_scatter` VALUES (50.13, 27658.00);
INSERT INTO `p4_scatter` VALUES (44.95, 24389.00);
INSERT INTO `p4_scatter` VALUES (42.30, 22728.00);
INSERT INTO `p4_scatter` VALUES (46.10, 25349.00);
INSERT INTO `p4_scatter` VALUES (44.00, 21657.00);
INSERT INTO `p4_scatter` VALUES (43.40, 22587.00);
INSERT INTO `p4_scatter` VALUES (31.40, 22511.00);
INSERT INTO `p4_scatter` VALUES (38.10, 29073.00);
INSERT INTO `p4_scatter` VALUES (48.50, 37880.00);
INSERT INTO `p4_scatter` VALUES (57.00, 41890.00);
INSERT INTO `p4_scatter` VALUES (34.80, 26966.00);
INSERT INTO `p4_scatter` VALUES (36.72, 29057.00);
INSERT INTO `p4_scatter` VALUES (41.33, 30423.00);
INSERT INTO `p4_scatter` VALUES (50.18, 37670.00);
INSERT INTO `p4_scatter` VALUES (57.49, 41661.00);
INSERT INTO `p4_scatter` VALUES (61.94, 42451.00);
INSERT INTO `p4_scatter` VALUES (64.90, 45417.00);
INSERT INTO `p4_scatter` VALUES (70.60, 47954.00);
INSERT INTO `p4_scatter` VALUES (84.00, 57992.00);
INSERT INTO `p4_scatter` VALUES (92.70, 64802.00);
INSERT INTO `p4_scatter` VALUES (90.30, 59612.00);
INSERT INTO `p4_scatter` VALUES (70.40, 50088.70);
INSERT INTO `p4_scatter` VALUES (71.60, 53211.90);
INSERT INTO `p4_scatter` VALUES (32.97, 18478.00);
INSERT INTO `p4_scatter` VALUES (37.56, 22010.00);
INSERT INTO `p4_scatter` VALUES (41.69, 24128.00);
INSERT INTO `p4_scatter` VALUES (43.33, 24386.00);
INSERT INTO `p4_scatter` VALUES (42.10, 24971.00);
INSERT INTO `p4_scatter` VALUES (43.30, 26327.00);
INSERT INTO `p4_scatter` VALUES (48.20, 29825.00);
INSERT INTO `p4_scatter` VALUES (51.50, 31934.00);
INSERT INTO `p4_scatter` VALUES (30.92, 21115.00);
INSERT INTO `p4_scatter` VALUES (37.24, 25602.00);
INSERT INTO `p4_scatter` VALUES (44.05, 31887.00);
INSERT INTO `p4_scatter` VALUES (54.50, 42064.00);
INSERT INTO `p4_scatter` VALUES (62.80, 48132.00);
INSERT INTO `p4_scatter` VALUES (71.60, 54918.00);
INSERT INTO `p4_scatter` VALUES (80.60, 60378.00);
INSERT INTO `p4_scatter` VALUES (89.10, 68549.00);
INSERT INTO `p4_scatter` VALUES (41.50, 29155.10);
INSERT INTO `p4_scatter` VALUES (42.00, 31928.50);
INSERT INTO `p4_scatter` VALUES (45.40, 34596.00);
INSERT INTO `p4_scatter` VALUES (30.90, 92097.00);
INSERT INTO `p4_scatter` VALUES (34.00, 106188.00);
INSERT INTO `p4_scatter` VALUES (33.30, 33703.00);
INSERT INTO `p4_scatter` VALUES (43.40, 43070.00);
INSERT INTO `p4_scatter` VALUES (47.72, 46874.00);
INSERT INTO `p4_scatter` VALUES (46.46, 48650.00);
INSERT INTO `p4_scatter` VALUES (53.89, 59066.00);
INSERT INTO `p4_scatter` VALUES (60.87, 65472.00);
INSERT INTO `p4_scatter` VALUES (63.10, 73428.00);
INSERT INTO `p4_scatter` VALUES (66.62, 79656.00);
INSERT INTO `p4_scatter` VALUES (77.80, 77832.00);
INSERT INTO `p4_scatter` VALUES (87.50, 80019.00);
INSERT INTO `p4_scatter` VALUES (93.10, 91745.00);
INSERT INTO `p4_scatter` VALUES (97.60, 98980.00);
INSERT INTO `p4_scatter` VALUES (65.20, 42100.50);
INSERT INTO `p4_scatter` VALUES (60.20, 40309.70);
INSERT INTO `p4_scatter` VALUES (40.00, 31899.20);
INSERT INTO `p4_scatter` VALUES (32.03, 38031.51);
INSERT INTO `p4_scatter` VALUES (30.67, 33100.00);
INSERT INTO `p4_scatter` VALUES (30.53, 34800.00);
INSERT INTO `p4_scatter` VALUES (34.70, 33136.23);
INSERT INTO `p4_scatter` VALUES (34.22, 10920.00);
INSERT INTO `p4_scatter` VALUES (47.56, 17506.54);
INSERT INTO `p4_scatter` VALUES (55.93, 22067.60);
INSERT INTO `p4_scatter` VALUES (51.10, 24401.00);
INSERT INTO `p4_scatter` VALUES (59.86, 30100.00);
INSERT INTO `p4_scatter` VALUES (76.31, 39301.60);
INSERT INTO `p4_scatter` VALUES (92.82, 53658.20);
INSERT INTO `p4_scatter` VALUES (92.68, 53992.99);
INSERT INTO `p4_scatter` VALUES (105.27, 54300.00);
INSERT INTO `p4_scatter` VALUES (122.90, 60400.00);
INSERT INTO `p4_scatter` VALUES (134.78, 67200.00);
INSERT INTO `p4_scatter` VALUES (145.63, 75010.00);
INSERT INTO `p4_scatter` VALUES (159.32, 84163.00);
INSERT INTO `p4_scatter` VALUES (163.71, 92995.00);
INSERT INTO `p4_scatter` VALUES (35.40, 15000.00);
INSERT INTO `p4_scatter` VALUES (34.06, 25225.00);
INSERT INTO `p4_scatter` VALUES (34.45, 59868.37);
INSERT INTO `p4_scatter` VALUES (36.12, 65750.00);
INSERT INTO `p4_scatter` VALUES (35.79, 77400.00);
INSERT INTO `p4_scatter` VALUES (38.92, 84299.00);
INSERT INTO `p4_scatter` VALUES (42.84, 102854.00);
INSERT INTO `p4_scatter` VALUES (47.73, 110909.60);
INSERT INTO `p4_scatter` VALUES (51.03, 128931.94);
INSERT INTO `p4_scatter` VALUES (51.13, 124515.00);
INSERT INTO `p4_scatter` VALUES (55.61, 119980.00);
INSERT INTO `p4_scatter` VALUES (62.66, 134677.00);
INSERT INTO `p4_scatter` VALUES (81.14, 150076.00);
INSERT INTO `p4_scatter` VALUES (92.95, 180638.00);
INSERT INTO `p4_scatter` VALUES (101.69, 220559.00);
INSERT INTO `p4_scatter` VALUES (31.72, 57800.00);
INSERT INTO `p4_scatter` VALUES (36.37, 135166.00);
INSERT INTO `p4_scatter` VALUES (51.91, 178411.00);
INSERT INTO `p4_scatter` VALUES (32.85, 42296.00);
INSERT INTO `p4_scatter` VALUES (40.23, 55233.00);
INSERT INTO `p4_scatter` VALUES (46.34, 71300.00);
INSERT INTO `p4_scatter` VALUES (43.08, 83700.00);
INSERT INTO `p4_scatter` VALUES (51.11, 108552.30);
INSERT INTO `p4_scatter` VALUES (61.81, 126700.00);
INSERT INTO `p4_scatter` VALUES (76.11, 157727.90);
INSERT INTO `p4_scatter` VALUES (33.39, 33455.82);
INSERT INTO `p4_scatter` VALUES (43.77, 47398.10);
INSERT INTO `p4_scatter` VALUES (54.65, 27000.00);
INSERT INTO `p4_scatter` VALUES (58.75, 29002.00);
INSERT INTO `p4_scatter` VALUES (65.90, 32000.00);
INSERT INTO `p4_scatter` VALUES (52.75, 33000.00);
INSERT INTO `p4_scatter` VALUES (66.00, 40900.00);
INSERT INTO `p4_scatter` VALUES (73.40, 46700.00);
INSERT INTO `p4_scatter` VALUES (85.09, 54323.00);
INSERT INTO `p4_scatter` VALUES (53.58, 35900.00);
INSERT INTO `p4_scatter` VALUES (59.09, 31050.00);
INSERT INTO `p4_scatter` VALUES (73.21, 53000.00);
INSERT INTO `p4_scatter` VALUES (88.63, 64100.00);
INSERT INTO `p4_scatter` VALUES (101.40, 74862.00);
INSERT INTO `p4_scatter` VALUES (106.89, 80200.00);
INSERT INTO `p4_scatter` VALUES (35.60, 23975.00);
INSERT INTO `p4_scatter` VALUES (45.84, 29182.00);
INSERT INTO `p4_scatter` VALUES (59.60, 41493.00);
INSERT INTO `p4_scatter` VALUES (75.14, 54262.00);
INSERT INTO `p4_scatter` VALUES (92.42, 67507.00);
INSERT INTO `p4_scatter` VALUES (69.81, 50045.40);
INSERT INTO `p4_scatter` VALUES (80.14, 55178.14);
INSERT INTO `p4_scatter` VALUES (82.66, 60103.50);
INSERT INTO `p4_scatter` VALUES (80.74, 68933.00);
INSERT INTO `p4_scatter` VALUES (87.78, 82459.50);
INSERT INTO `p4_scatter` VALUES (87.06, 79362.58);
INSERT INTO `p4_scatter` VALUES (95.17, 82283.60);
INSERT INTO `p4_scatter` VALUES (99.57, 91797.91);
INSERT INTO `p4_scatter` VALUES (104.22, 98054.65);
INSERT INTO `p4_scatter` VALUES (105.70, 102074.30);
INSERT INTO `p4_scatter` VALUES (111.89, 116381.00);
INSERT INTO `p4_scatter` VALUES (125.83, 156772.02);
INSERT INTO `p4_scatter` VALUES (33.35, 31080.50);
INSERT INTO `p4_scatter` VALUES (39.00, 37706.80);
INSERT INTO `p4_scatter` VALUES (44.47, 46816.00);
INSERT INTO `p4_scatter` VALUES (41.69, 48146.40);
INSERT INTO `p4_scatter` VALUES (41.56, 46313.21);
INSERT INTO `p4_scatter` VALUES (42.79, 47241.60);
INSERT INTO `p4_scatter` VALUES (45.16, 51859.42);
INSERT INTO `p4_scatter` VALUES (48.32, 55259.98);
INSERT INTO `p4_scatter` VALUES (50.50, 58512.43);
INSERT INTO `p4_scatter` VALUES (50.64, 61273.00);
INSERT INTO `p4_scatter` VALUES (52.27, 49216.66);
INSERT INTO `p4_scatter` VALUES (30.86, 16082.69);
INSERT INTO `p4_scatter` VALUES (35.60, 19151.00);
INSERT INTO `p4_scatter` VALUES (38.85, 21855.00);
INSERT INTO `p4_scatter` VALUES (42.85, 25282.60);
INSERT INTO `p4_scatter` VALUES (41.27, 23851.46);
INSERT INTO `p4_scatter` VALUES (41.95, 24221.00);
INSERT INTO `p4_scatter` VALUES (43.17, 25133.77);
INSERT INTO `p4_scatter` VALUES (45.35, 27207.19);
INSERT INTO `p4_scatter` VALUES (45.70, 27293.20);
INSERT INTO `p4_scatter` VALUES (47.06, 27668.00);
INSERT INTO `p4_scatter` VALUES (48.05, 30762.46);
INSERT INTO `p4_scatter` VALUES (35.59, 18100.00);
INSERT INTO `p4_scatter` VALUES (37.25, 18800.00);
INSERT INTO `p4_scatter` VALUES (39.12, 19710.00);
INSERT INTO `p4_scatter` VALUES (40.91, 20700.00);
INSERT INTO `p4_scatter` VALUES (43.00, 21800.00);
INSERT INTO `p4_scatter` VALUES (32.19, 13200.00);
INSERT INTO `p4_scatter` VALUES (37.23, 15100.00);
INSERT INTO `p4_scatter` VALUES (40.00, 15526.00);
INSERT INTO `p4_scatter` VALUES (46.35, 17949.70);
INSERT INTO `p4_scatter` VALUES (48.86, 20296.00);
INSERT INTO `p4_scatter` VALUES (59.37, 23816.00);
INSERT INTO `p4_scatter` VALUES (66.21, 30901.00);
INSERT INTO `p4_scatter` VALUES (76.26, 34869.16);
INSERT INTO `p4_scatter` VALUES (88.17, 39929.83);
INSERT INTO `p4_scatter` VALUES (84.66, 43194.00);
INSERT INTO `p4_scatter` VALUES (96.02, 64170.00);
INSERT INTO `p4_scatter` VALUES (37.22, 19477.00);
INSERT INTO `p4_scatter` VALUES (43.43, 22828.00);
INSERT INTO `p4_scatter` VALUES (42.78, 25429.03);
INSERT INTO `p4_scatter` VALUES (52.63, 32902.22);
INSERT INTO `p4_scatter` VALUES (70.17, 47578.30);
INSERT INTO `p4_scatter` VALUES (88.70, 60580.80);
INSERT INTO `p4_scatter` VALUES (114.17, 85208.90);
INSERT INTO `p4_scatter` VALUES (128.82, 91431.03);
INSERT INTO `p4_scatter` VALUES (138.38, 93400.00);
INSERT INTO `p4_scatter` VALUES (164.12, 133700.00);
INSERT INTO `p4_scatter` VALUES (176.68, 151500.00);
INSERT INTO `p4_scatter` VALUES (203.65, 169300.00);
INSERT INTO `p4_scatter` VALUES (223.60, 189700.00);
INSERT INTO `p4_scatter` VALUES (251.67, 216000.00);
INSERT INTO `p4_scatter` VALUES (37.80, 8394.00);
INSERT INTO `p4_scatter` VALUES (33.06, 14471.00);
INSERT INTO `p4_scatter` VALUES (34.60, 16751.00);
INSERT INTO `p4_scatter` VALUES (35.30, 19588.00);
INSERT INTO `p4_scatter` VALUES (36.88, 19805.00);
INSERT INTO `p4_scatter` VALUES (35.25, 4646.70);
INSERT INTO `p4_scatter` VALUES (32.52, 7415.08);
INSERT INTO `p4_scatter` VALUES (37.00, 30439.70);
INSERT INTO `p4_scatter` VALUES (32.49, 36489.55);
INSERT INTO `p4_scatter` VALUES (48.06, 44112.20);
INSERT INTO `p4_scatter` VALUES (54.90, 50483.70);
INSERT INTO `p4_scatter` VALUES (35.88, 17747.22);
INSERT INTO `p4_scatter` VALUES (35.34, 19203.51);
INSERT INTO `p4_scatter` VALUES (71.38, 51660.87);
INSERT INTO `p4_scatter` VALUES (70.36, 61987.95);
INSERT INTO `p4_scatter` VALUES (66.46, 65931.95);
INSERT INTO `p4_scatter` VALUES (36.10, 19279.00);
INSERT INTO `p4_scatter` VALUES (31.38, 22605.39);
INSERT INTO `p4_scatter` VALUES (34.81, 21136.72);
INSERT INTO `p4_scatter` VALUES (47.53, 33938.17);
INSERT INTO `p4_scatter` VALUES (32.28, 21241.41);
INSERT INTO `p4_scatter` VALUES (41.44, 24389.04);
INSERT INTO `p4_scatter` VALUES (108.03, 87147.68);
INSERT INTO `p4_scatter` VALUES (43.37, 21207.00);
INSERT INTO `p4_scatter` VALUES (78.93, 150680.00);
INSERT INTO `p4_scatter` VALUES (110.38, 136600.00);
INSERT INTO `p4_scatter` VALUES (128.90, 187183.00);
INSERT INTO `p4_scatter` VALUES (75.30, 162207.00);
INSERT INTO `p4_scatter` VALUES (123.44, 156840.00);
INSERT INTO `p4_scatter` VALUES (140.38, 189705.00);
INSERT INTO `p4_scatter` VALUES (207.53, 279729.00);
INSERT INTO `p4_scatter` VALUES (223.16, 319147.00);
INSERT INTO `p4_scatter` VALUES (214.50, 313035.00);
INSERT INTO `p4_scatter` VALUES (231.20, 362396.15);
INSERT INTO `p4_scatter` VALUES (294.40, 468858.30);
INSERT INTO `p4_scatter` VALUES (276.27, 485306.30);
INSERT INTO `p4_scatter` VALUES (290.32, 514457.80);
INSERT INTO `p4_scatter` VALUES (278.99, 516883.62);
INSERT INTO `p4_scatter` VALUES (300.26, 547521.78);
INSERT INTO `p4_scatter` VALUES (307.98, 569601.32);
INSERT INTO `p4_scatter` VALUES (329.68, 627215.04);
INSERT INTO `p4_scatter` VALUES (345.74, 631422.00);
INSERT INTO `p4_scatter` VALUES (340.13, 648214.18);
INSERT INTO `p4_scatter` VALUES (346.28, 653026.87);
INSERT INTO `p4_scatter` VALUES (46.99, 145850.00);
INSERT INTO `p4_scatter` VALUES (45.16, 141200.00);
INSERT INTO `p4_scatter` VALUES (55.58, 125010.00);
INSERT INTO `p4_scatter` VALUES (80.60, 172342.00);
INSERT INTO `p4_scatter` VALUES (215.70, 130103.00);
INSERT INTO `p4_scatter` VALUES (125.19, 147760.00);
INSERT INTO `p4_scatter` VALUES (120.24, 166115.00);
INSERT INTO `p4_scatter` VALUES (139.16, 226550.00);
INSERT INTO `p4_scatter` VALUES (161.64, 262330.00);
INSERT INTO `p4_scatter` VALUES (151.42, 270800.00);
INSERT INTO `p4_scatter` VALUES (146.38, 276026.25);
INSERT INTO `p4_scatter` VALUES (167.60, 318057.80);
INSERT INTO `p4_scatter` VALUES (171.20, 374473.70);
INSERT INTO `p4_scatter` VALUES (169.10, 432882.10);
INSERT INTO `p4_scatter` VALUES (166.82, 453101.66);
INSERT INTO `p4_scatter` VALUES (161.12, 456558.92);
INSERT INTO `p4_scatter` VALUES (164.65, 496837.08);
INSERT INTO `p4_scatter` VALUES (168.32, 472673.26);
INSERT INTO `p4_scatter` VALUES (177.56, 498586.00);
INSERT INTO `p4_scatter` VALUES (172.96, 512093.94);
INSERT INTO `p4_scatter` VALUES (167.60, 500330.86);
INSERT INTO `p4_scatter` VALUES (50.77, 87389.00);
INSERT INTO `p4_scatter` VALUES (50.70, 90240.00);
INSERT INTO `p4_scatter` VALUES (49.31, 94823.00);
INSERT INTO `p4_scatter` VALUES (58.80, 102670.22);
INSERT INTO `p4_scatter` VALUES (56.73, 122338.50);
INSERT INTO `p4_scatter` VALUES (58.17, 106685.30);
INSERT INTO `p4_scatter` VALUES (53.83, 95044.60);
INSERT INTO `p4_scatter` VALUES (48.36, 83767.36);
INSERT INTO `p4_scatter` VALUES (63.09, 92105.33);
INSERT INTO `p4_scatter` VALUES (60.01, 96263.52);
INSERT INTO `p4_scatter` VALUES (63.70, 104472.83);
INSERT INTO `p4_scatter` VALUES (62.93, 121001.00);
INSERT INTO `p4_scatter` VALUES (67.51, 146829.97);
INSERT INTO `p4_scatter` VALUES (71.31, 164980.15);
INSERT INTO `p4_scatter` VALUES (31.88, 97283.10);
INSERT INTO `p4_scatter` VALUES (35.29, 120983.50);
INSERT INTO `p4_scatter` VALUES (31.20, 7140.00);
INSERT INTO `p4_scatter` VALUES (100.91, 21315.00);
INSERT INTO `p4_scatter` VALUES (121.27, 28669.00);
INSERT INTO `p4_scatter` VALUES (132.79, 33091.00);
INSERT INTO `p4_scatter` VALUES (33.90, 40106.51);
INSERT INTO `p4_scatter` VALUES (38.05, 50167.80);
INSERT INTO `p4_scatter` VALUES (41.17, 57652.50);
INSERT INTO `p4_scatter` VALUES (44.62, 67785.70);
INSERT INTO `p4_scatter` VALUES (44.73, 77039.22);
INSERT INTO `p4_scatter` VALUES (45.40, 85652.11);
INSERT INTO `p4_scatter` VALUES (46.79, 88494.28);
INSERT INTO `p4_scatter` VALUES (47.83, 92636.98);
INSERT INTO `p4_scatter` VALUES (49.96, 96975.00);
INSERT INTO `p4_scatter` VALUES (51.01, 104290.74);
INSERT INTO `p4_scatter` VALUES (66.00, 19380.00);
INSERT INTO `p4_scatter` VALUES (70.00, 23310.00);
INSERT INTO `p4_scatter` VALUES (81.00, 33180.00);
INSERT INTO `p4_scatter` VALUES (102.00, 42702.00);
INSERT INTO `p4_scatter` VALUES (103.00, 45614.00);
INSERT INTO `p4_scatter` VALUES (104.00, 51755.76);
INSERT INTO `p4_scatter` VALUES (109.00, 67591.90);
INSERT INTO `p4_scatter` VALUES (121.00, 90975.40);
INSERT INTO `p4_scatter` VALUES (135.00, 126924.50);
INSERT INTO `p4_scatter` VALUES (138.00, 144981.45);
INSERT INTO `p4_scatter` VALUES (122.00, 157492.68);
INSERT INTO `p4_scatter` VALUES (105.00, 157742.66);
INSERT INTO `p4_scatter` VALUES (111.00, 155377.18);
INSERT INTO `p4_scatter` VALUES (113.00, 159582.00);
INSERT INTO `p4_scatter` VALUES (111.00, 163011.64);
INSERT INTO `p4_scatter` VALUES (113.00, 159108.39);
INSERT INTO `p4_scatter` VALUES (41.09, 60166.80);
INSERT INTO `p4_scatter` VALUES (40.51, 84318.27);
INSERT INTO `p4_scatter` VALUES (41.94, 96886.78);
INSERT INTO `p4_scatter` VALUES (50.59, 109324.09);
INSERT INTO `p4_scatter` VALUES (52.11, 129040.00);
INSERT INTO `p4_scatter` VALUES (54.94, 135315.47);
INSERT INTO `p4_scatter` VALUES (64.24, 176782.49);
INSERT INTO `p4_scatter` VALUES (30.95, 18375.76);
INSERT INTO `p4_scatter` VALUES (39.63, 20498.33);
INSERT INTO `p4_scatter` VALUES (42.26, 23233.00);
INSERT INTO `p4_scatter` VALUES (40.77, 25996.00);
INSERT INTO `p4_scatter` VALUES (40.67, 28891.94);
INSERT INTO `p4_scatter` VALUES (42.34, 37955.76);
INSERT INTO `p4_scatter` VALUES (40.35, 22791.00);
INSERT INTO `p4_scatter` VALUES (48.80, 22619.00);
INSERT INTO `p4_scatter` VALUES (45.98, 15622.00);
INSERT INTO `p4_scatter` VALUES (58.54, 23635.00);
INSERT INTO `p4_scatter` VALUES (67.46, 26846.00);
INSERT INTO `p4_scatter` VALUES (81.20, 37149.90);
INSERT INTO `p4_scatter` VALUES (80.75, 38747.00);
INSERT INTO `p4_scatter` VALUES (75.11, 42236.60);
INSERT INTO `p4_scatter` VALUES (89.75, 50417.00);
INSERT INTO `p4_scatter` VALUES (103.72, 63564.00);
INSERT INTO `p4_scatter` VALUES (109.30, 73440.20);
INSERT INTO `p4_scatter` VALUES (117.08, 86950.64);
INSERT INTO `p4_scatter` VALUES (117.17, 96902.71);
INSERT INTO `p4_scatter` VALUES (121.64, 98281.38);
INSERT INTO `p4_scatter` VALUES (128.71, 118217.80);
INSERT INTO `p4_scatter` VALUES (132.94, 131627.23);
INSERT INTO `p4_scatter` VALUES (141.90, 152421.74);
INSERT INTO `p4_scatter` VALUES (160.98, 206235.83);
INSERT INTO `p4_scatter` VALUES (31.17, 17066.00);
INSERT INTO `p4_scatter` VALUES (44.80, 24407.50);
INSERT INTO `p4_scatter` VALUES (37.10, 26206.80);
INSERT INTO `p4_scatter` VALUES (32.45, 24504.40);
INSERT INTO `p4_scatter` VALUES (42.12, 31244.20);
INSERT INTO `p4_scatter` VALUES (35.33, 26565.30);
INSERT INTO `p4_scatter` VALUES (37.00, 25990.56);
INSERT INTO `p4_scatter` VALUES (30.58, 25476.00);
INSERT INTO `p4_scatter` VALUES (53.94, 53062.00);
INSERT INTO `p4_scatter` VALUES (55.19, 58210.00);
INSERT INTO `p4_scatter` VALUES (72.66, 81075.00);
INSERT INTO `p4_scatter` VALUES (31.09, 21802.00);
INSERT INTO `p4_scatter` VALUES (33.89, 20308.00);
INSERT INTO `p4_scatter` VALUES (41.81, 26436.00);
INSERT INTO `p4_scatter` VALUES (48.82, 30872.00);
INSERT INTO `p4_scatter` VALUES (62.24, 38231.00);
INSERT INTO `p4_scatter` VALUES (74.28, 44977.00);
INSERT INTO `p4_scatter` VALUES (84.80, 53721.00);
INSERT INTO `p4_scatter` VALUES (103.96, 70320.00);
INSERT INTO `p4_scatter` VALUES (132.61, 96806.00);
INSERT INTO `p4_scatter` VALUES (152.63, 116832.00);
INSERT INTO `p4_scatter` VALUES (161.93, 126831.00);
INSERT INTO `p4_scatter` VALUES (168.65, 135444.00);
INSERT INTO `p4_scatter` VALUES (188.83, 146857.00);
INSERT INTO `p4_scatter` VALUES (208.42, 168682.00);
INSERT INTO `p4_scatter` VALUES (217.43, 194759.00);
INSERT INTO `p4_scatter` VALUES (220.20, 218989.00);
INSERT INTO `p4_scatter` VALUES (234.94, 252483.00);
INSERT INTO `p4_scatter` VALUES (34.23, 17640.00);
INSERT INTO `p4_scatter` VALUES (39.87, 20185.00);
INSERT INTO `p4_scatter` VALUES (52.14, 26141.54);
INSERT INTO `p4_scatter` VALUES (34.06, 15388.35);
INSERT INTO `p4_scatter` VALUES (44.00, 21937.03);
INSERT INTO `p4_scatter` VALUES (54.30, 27558.50);
INSERT INTO `p4_scatter` VALUES (89.54, 47959.40);
INSERT INTO `p4_scatter` VALUES (117.06, 62916.20);
INSERT INTO `p4_scatter` VALUES (129.52, 68030.59);
INSERT INTO `p4_scatter` VALUES (146.35, 74031.61);
INSERT INTO `p4_scatter` VALUES (172.78, 107070.01);
INSERT INTO `p4_scatter` VALUES (200.94, 149544.54);
INSERT INTO `p4_scatter` VALUES (225.89, 136498.80);
INSERT INTO `p4_scatter` VALUES (257.54, 144660.88);
INSERT INTO `p4_scatter` VALUES (297.28, 194588.75);
INSERT INTO `p4_scatter` VALUES (32.01, 13707.00);
INSERT INTO `p4_scatter` VALUES (34.35, 15800.00);
INSERT INTO `p4_scatter` VALUES (40.70, 18080.00);
INSERT INTO `p4_scatter` VALUES (30.18, 13073.00);
INSERT INTO `p4_scatter` VALUES (41.57, 18979.00);
INSERT INTO `p4_scatter` VALUES (48.76, 20784.44);
INSERT INTO `p4_scatter` VALUES (49.82, 20416.37);
INSERT INTO `p4_scatter` VALUES (56.16, 21758.78);
INSERT INTO `p4_scatter` VALUES (66.64, 24252.00);
INSERT INTO `p4_scatter` VALUES (77.20, 29787.90);
INSERT INTO `p4_scatter` VALUES (87.34, 33836.00);
INSERT INTO `p4_scatter` VALUES (93.34, 40338.00);
INSERT INTO `p4_scatter` VALUES (32.10, 14830.57);
INSERT INTO `p4_scatter` VALUES (35.12, 17084.14);
INSERT INTO `p4_scatter` VALUES (42.11, 20200.00);
INSERT INTO `p4_scatter` VALUES (54.73, 25368.00);
INSERT INTO `p4_scatter` VALUES (61.06, 28900.00);
INSERT INTO `p4_scatter` VALUES (72.14, 35768.62);
INSERT INTO `p4_scatter` VALUES (238.00, 276800.00);
INSERT INTO `p4_scatter` VALUES (239.90, 295000.00);
INSERT INTO `p4_scatter` VALUES (266.50, 311000.00);
INSERT INTO `p4_scatter` VALUES (152.70, 190000.00);
INSERT INTO `p4_scatter` VALUES (268.10, 317000.00);
INSERT INTO `p4_scatter` VALUES (311.60, 362000.00);
INSERT INTO `p4_scatter` VALUES (338.30, 402600.00);
INSERT INTO `p4_scatter` VALUES (382.60, 458000.00);
INSERT INTO `p4_scatter` VALUES (335.70, 446000.00);
INSERT INTO `p4_scatter` VALUES (342.90, 436000.00);
INSERT INTO `p4_scatter` VALUES (421.60, 504400.00);
INSERT INTO `p4_scatter` VALUES (447.40, 541600.00);
INSERT INTO `p4_scatter` VALUES (434.40, 514900.00);
INSERT INTO `p4_scatter` VALUES (387.60, 479468.00);
INSERT INTO `p4_scatter` VALUES (365.50, 460770.00);
INSERT INTO `p4_scatter` VALUES (357.60, 460500.00);
INSERT INTO `p4_scatter` VALUES (354.76, 506900.00);
INSERT INTO `p4_scatter` VALUES (332.00, 513000.00);
INSERT INTO `p4_scatter` VALUES (339.80, 551600.00);
INSERT INTO `p4_scatter` VALUES (320.70, 519000.00);
INSERT INTO `p4_scatter` VALUES (37.24, 62591.00);
INSERT INTO `p4_scatter` VALUES (38.85, 77871.00);
INSERT INTO `p4_scatter` VALUES (43.89, 100139.00);
INSERT INTO `p4_scatter` VALUES (48.01, 118264.00);
INSERT INTO `p4_scatter` VALUES (153.05, 141951.00);
INSERT INTO `p4_scatter` VALUES (183.67, 175560.50);
INSERT INTO `p4_scatter` VALUES (63.71, 222641.00);
INSERT INTO `p4_scatter` VALUES (66.04, 259128.00);
INSERT INTO `p4_scatter` VALUES (67.49, 299210.00);
INSERT INTO `p4_scatter` VALUES (69.03, 329811.00);
INSERT INTO `p4_scatter` VALUES (71.89, 355687.00);
INSERT INTO `p4_scatter` VALUES (68.53, 375147.00);
INSERT INTO `p4_scatter` VALUES (55.93, 110985.00);
INSERT INTO `p4_scatter` VALUES (50.76, 118254.00);
INSERT INTO `p4_scatter` VALUES (31.43, 19025.60);
INSERT INTO `p4_scatter` VALUES (32.74, 27567.06);
INSERT INTO `p4_scatter` VALUES (33.20, 23156.00);
INSERT INTO `p4_scatter` VALUES (37.90, 28992.50);
INSERT INTO `p4_scatter` VALUES (40.00, 33009.00);
INSERT INTO `p4_scatter` VALUES (41.50, 36999.00);
INSERT INTO `p4_scatter` VALUES (46.09, 40023.50);
INSERT INTO `p4_scatter` VALUES (52.89, 49980.00);
INSERT INTO `p4_scatter` VALUES (58.70, 63195.30);
INSERT INTO `p4_scatter` VALUES (63.33, 66451.30);
INSERT INTO `p4_scatter` VALUES (45.30, 70529.00);
INSERT INTO `p4_scatter` VALUES (51.50, 33081.00);
INSERT INTO `p4_scatter` VALUES (54.94, 34404.24);
INSERT INTO `p4_scatter` VALUES (53.86, 35126.70);
INSERT INTO `p4_scatter` VALUES (63.29, 40300.00);
INSERT INTO `p4_scatter` VALUES (64.37, 39313.00);
INSERT INTO `p4_scatter` VALUES (36.36, 30422.00);
INSERT INTO `p4_scatter` VALUES (41.90, 33000.00);
INSERT INTO `p4_scatter` VALUES (32.00, 25120.00);
INSERT INTO `p4_scatter` VALUES (45.60, 35000.00);
INSERT INTO `p4_scatter` VALUES (52.50, 40000.00);
INSERT INTO `p4_scatter` VALUES (61.60, 46500.00);
INSERT INTO `p4_scatter` VALUES (75.00, 58125.10);
INSERT INTO `p4_scatter` VALUES (85.60, 65835.00);
INSERT INTO `p4_scatter` VALUES (94.77, 72748.00);
INSERT INTO `p4_scatter` VALUES (104.73, 80386.00);
INSERT INTO `p4_scatter` VALUES (103.81, 80519.00);
INSERT INTO `p4_scatter` VALUES (112.52, 87349.00);
INSERT INTO `p4_scatter` VALUES (101.18, 81341.26);
INSERT INTO `p4_scatter` VALUES (81.89, 46012.00);
INSERT INTO `p4_scatter` VALUES (83.49, 51624.99);
INSERT INTO `p4_scatter` VALUES (88.69, 53948.11);
INSERT INTO `p4_scatter` VALUES (90.37, 55081.00);
INSERT INTO `p4_scatter` VALUES (93.79, 57141.00);
INSERT INTO `p4_scatter` VALUES (32.53, 27400.10);
INSERT INTO `p4_scatter` VALUES (36.19, 50085.56);
INSERT INTO `p4_scatter` VALUES (32.53, 35100.00);
INSERT INTO `p4_scatter` VALUES (32.38, 19715.00);
INSERT INTO `p4_scatter` VALUES (50.29, 27094.60);
INSERT INTO `p4_scatter` VALUES (52.21, 43209.00);
INSERT INTO `p4_scatter` VALUES (49.17, 48877.90);
INSERT INTO `p4_scatter` VALUES (51.92, 48636.26);
INSERT INTO `p4_scatter` VALUES (32.31, 16402.50);
INSERT INTO `p4_scatter` VALUES (39.61, 21310.00);
INSERT INTO `p4_scatter` VALUES (48.65, 26642.20);
INSERT INTO `p4_scatter` VALUES (52.53, 24473.04);
INSERT INTO `p4_scatter` VALUES (59.89, 37232.00);
INSERT INTO `p4_scatter` VALUES (36.23, 14835.00);
INSERT INTO `p4_scatter` VALUES (48.91, 19833.00);
INSERT INTO `p4_scatter` VALUES (55.05, 18134.00);
INSERT INTO `p4_scatter` VALUES (61.62, 22857.09);
INSERT INTO `p4_scatter` VALUES (63.61, 24295.00);
INSERT INTO `p4_scatter` VALUES (41.46, 19668.18);
INSERT INTO `p4_scatter` VALUES (52.59, 26431.80);
INSERT INTO `p4_scatter` VALUES (53.66, 26084.00);
INSERT INTO `p4_scatter` VALUES (57.22, 35474.00);
INSERT INTO `p4_scatter` VALUES (63.61, 44347.00);
INSERT INTO `p4_scatter` VALUES (65.11, 41912.46);
INSERT INTO `p4_scatter` VALUES (55.09, 35024.93);
INSERT INTO `p4_scatter` VALUES (66.28, 45117.00);
INSERT INTO `p4_scatter` VALUES (70.89, 50830.00);
INSERT INTO `p4_scatter` VALUES (71.38, 51131.00);
INSERT INTO `p4_scatter` VALUES (74.30, 56442.00);
INSERT INTO `p4_scatter` VALUES (55.16, 19547.00);
INSERT INTO `p4_scatter` VALUES (34.15, 19855.00);
INSERT INTO `p4_scatter` VALUES (30.56, 24305.89);
INSERT INTO `p4_scatter` VALUES (31.44, 28901.84);
INSERT INTO `p4_scatter` VALUES (33.96, 31850.19);
INSERT INTO `p4_scatter` VALUES (35.66, 34398.21);
INSERT INTO `p4_scatter` VALUES (36.06, 35602.15);
INSERT INTO `p4_scatter` VALUES (35.05, 30061.22);
INSERT INTO `p4_scatter` VALUES (41.65, 22874.00);

-- ----------------------------
-- Table structure for p2_scatter
-- ----------------------------
DROP TABLE IF EXISTS `p2_scatter`;
CREATE TABLE `p2_scatter`  (
  `num` decimal(10, 2) NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of p2_scatter
-- ----------------------------
INSERT INTO `p2_scatter` VALUES (6496.20, 9009000.00);
INSERT INTO `p2_scatter` VALUES (7040.00, 10312000.00);
INSERT INTO `p2_scatter` VALUES (7688.90, 11684000.00);
INSERT INTO `p2_scatter` VALUES (8543.70, 13688000.00);
INSERT INTO `p2_scatter` VALUES (9544.20, 15519000.00);
INSERT INTO `p2_scatter` VALUES (7823.60, 10999000.00);
INSERT INTO `p2_scatter` VALUES (1413.26, 680900.00);
INSERT INTO `p2_scatter` VALUES (1787.00, 920900.00);
INSERT INTO `p2_scatter` VALUES (2206.27, 1213800.00);
INSERT INTO `p2_scatter` VALUES (2317.00, 1611600.00);
INSERT INTO `p2_scatter` VALUES (2582.00, 1824900.00);
INSERT INTO `p2_scatter` VALUES (1102.10, 787000.00);
INSERT INTO `p2_scatter` VALUES (1499.90, 650000.00);
INSERT INTO `p2_scatter` VALUES (23605.71, 28095000.00);
INSERT INTO `p2_scatter` VALUES (9992.66, 16121500.00);
INSERT INTO `p2_scatter` VALUES (10657.32, 18034500.00);
INSERT INTO `p2_scatter` VALUES (11383.32, 20204300.00);
INSERT INTO `p2_scatter` VALUES (12185.94, 22794200.00);
INSERT INTO `p2_scatter` VALUES (12718.85, 24122400.00);
INSERT INTO `p2_scatter` VALUES (8670.37, 17960801.00);
INSERT INTO `p2_scatter` VALUES (8043.33, 13562500.00);
INSERT INTO `p2_scatter` VALUES (8586.03, 15189100.00);
INSERT INTO `p2_scatter` VALUES (9179.34, 17026400.00);
INSERT INTO `p2_scatter` VALUES (9817.68, 19060200.00);
INSERT INTO `p2_scatter` VALUES (10236.93, 20157000.00);
INSERT INTO `p2_scatter` VALUES (6010.20, 10442258.00);
INSERT INTO `p2_scatter` VALUES (4005.31, 4859900.00);
INSERT INTO `p2_scatter` VALUES (4515.48, 5659000.00);
INSERT INTO `p2_scatter` VALUES (5097.77, 6589200.00);
INSERT INTO `p2_scatter` VALUES (5758.44, 7660300.00);
INSERT INTO `p2_scatter` VALUES (6337.14, 8444400.00);
INSERT INTO `p2_scatter` VALUES (2754.88, 3221754.00);
INSERT INTO `p2_scatter` VALUES (5443.00, 7183500.00);
INSERT INTO `p2_scatter` VALUES (5989.56, 8200400.00);
INSERT INTO `p2_scatter` VALUES (6582.71, 9367900.00);
INSERT INTO `p2_scatter` VALUES (7224.54, 10702500.00);
INSERT INTO `p2_scatter` VALUES (7947.05, 11780900.00);
INSERT INTO `p2_scatter` VALUES (5144.75, 8251402.00);
INSERT INTO `p2_scatter` VALUES (10605.45, 17287900.00);
INSERT INTO `p2_scatter` VALUES (11300.37, 19325000.00);
INSERT INTO `p2_scatter` VALUES (12046.42, 21613200.00);
INSERT INTO `p2_scatter` VALUES (12847.67, 24164800.00);
INSERT INTO `p2_scatter` VALUES (13374.10, 25592900.00);
INSERT INTO `p2_scatter` VALUES (8502.75, 17759500.00);
INSERT INTO `p2_scatter` VALUES (3387.24, 4530400.00);
INSERT INTO `p2_scatter` VALUES (3792.11, 5219800.00);
INSERT INTO `p2_scatter` VALUES (4247.00, 6014300.00);
INSERT INTO `p2_scatter` VALUES (4766.93, 6933300.00);
INSERT INTO `p2_scatter` VALUES (5251.21, 7654200.00);
INSERT INTO `p2_scatter` VALUES (1620.83, 2669980.00);
INSERT INTO `p2_scatter` VALUES (2682.74, 3387000.00);
INSERT INTO `p2_scatter` VALUES (3011.08, 3915800.00);
INSERT INTO `p2_scatter` VALUES (3384.18, 4541200.00);
INSERT INTO `p2_scatter` VALUES (3802.19, 5262000.00);
INSERT INTO `p2_scatter` VALUES (4199.36, 5820500.00);
INSERT INTO `p2_scatter` VALUES (2562.55, 2667345.00);
INSERT INTO `p2_scatter` VALUES (2323.79, 2640200.00);
INSERT INTO `p2_scatter` VALUES (2610.54, 3056400.00);
INSERT INTO `p2_scatter` VALUES (2931.74, 3536600.00);
INSERT INTO `p2_scatter` VALUES (3290.11, 4092300.00);
INSERT INTO `p2_scatter` VALUES (3658.47, 4656600.00);
INSERT INTO `p2_scatter` VALUES (2204.36, 2660448.00);
INSERT INTO `p2_scatter` VALUES (2266.34, 2262700.00);
INSERT INTO `p2_scatter` VALUES (2573.70, 2655600.00);
INSERT INTO `p2_scatter` VALUES (2926.83, 3117500.00);
INSERT INTO `p2_scatter` VALUES (3326.90, 3658900.00);
INSERT INTO `p2_scatter` VALUES (3703.84, 4132300.00);
INSERT INTO `p2_scatter` VALUES (2405.25, 1728412.00);
INSERT INTO `p2_scatter` VALUES (5027.21, 5920000.00);
INSERT INTO `p2_scatter` VALUES (5622.02, 6819100.00);
INSERT INTO `p2_scatter` VALUES (6290.60, 7852900.00);
INSERT INTO `p2_scatter` VALUES (7036.59, 9047600.00);
INSERT INTO `p2_scatter` VALUES (7739.11, 9963300.00);
INSERT INTO `p2_scatter` VALUES (3839.61, 6084088.00);
INSERT INTO `p2_scatter` VALUES (4802.68, 6141200.00);
INSERT INTO `p2_scatter` VALUES (5348.34, 7061900.00);
INSERT INTO `p2_scatter` VALUES (5964.56, 8128700.00);
INSERT INTO `p2_scatter` VALUES (6546.70, 9237700.00);
INSERT INTO `p2_scatter` VALUES (7120.71, 10123500.00);
INSERT INTO `p2_scatter` VALUES (3772.93, 4922035.00);
INSERT INTO `p2_scatter` VALUES (2037.34, 2415400.00);
INSERT INTO `p2_scatter` VALUES (2282.32, 2782200.00);
INSERT INTO `p2_scatter` VALUES (2558.32, 3213900.00);
INSERT INTO `p2_scatter` VALUES (2868.39, 3712300.00);
INSERT INTO `p2_scatter` VALUES (3156.72, 4093100.00);
INSERT INTO `p2_scatter` VALUES (1266.96, 1530075.00);
INSERT INTO `p2_scatter` VALUES (1316.56, 1380800.00);
INSERT INTO `p2_scatter` VALUES (1491.12, 1606000.00);
INSERT INTO `p2_scatter` VALUES (1694.52, 1869000.00);
INSERT INTO `p2_scatter` VALUES (1950.76, 2187100.00);
INSERT INTO `p2_scatter` VALUES (2168.21, 2481100.00);
INSERT INTO `p2_scatter` VALUES (1251.13, 1465034.00);
INSERT INTO `p2_scatter` VALUES (12040.00, 20197000.00);
INSERT INTO `p2_scatter` VALUES (13695.00, 23626000.00);
INSERT INTO `p2_scatter` VALUES (15884.00, 28021000.00);
INSERT INTO `p2_scatter` VALUES (17983.00, 33356000.00);
INSERT INTO `p2_scatter` VALUES (20700.00, 39537000.00);
INSERT INTO `p2_scatter` VALUES (17559.00, 33313000.00);
INSERT INTO `p2_scatter` VALUES (6300.00, 6640000.00);
INSERT INTO `p2_scatter` VALUES (7900.00, 8510000.00);
INSERT INTO `p2_scatter` VALUES (9100.00, 10110000.00);
INSERT INTO `p2_scatter` VALUES (10600.00, 12120000.00);
INSERT INTO `p2_scatter` VALUES (12000.00, 14010000.00);
INSERT INTO `p2_scatter` VALUES (10100.00, 11710000.00);
INSERT INTO `p2_scatter` VALUES (11211.00, 12840000.00);
INSERT INTO `p2_scatter` VALUES (4000.00, 5406000.00);
INSERT INTO `p2_scatter` VALUES (5000.00, 6455000.00);
INSERT INTO `p2_scatter` VALUES (5000.00, 7932000.00);
INSERT INTO `p2_scatter` VALUES (6000.00, 9306000.00);
INSERT INTO `p2_scatter` VALUES (7000.00, 10119000.00);
INSERT INTO `p2_scatter` VALUES (5236.00, 7310000.00);
INSERT INTO `p2_scatter` VALUES (7000.00, 7208100.00);
INSERT INTO `p2_scatter` VALUES (8600.00, 9144800.00);
INSERT INTO `p2_scatter` VALUES (10300.00, 11070000.00);
INSERT INTO `p2_scatter` VALUES (12000.00, 13180000.00);
INSERT INTO `p2_scatter` VALUES (13913.00, 15430000.00);
INSERT INTO `p2_scatter` VALUES (11812.00, 12970000.00);
INSERT INTO `p2_scatter` VALUES (9721.00, 10740000.00);
INSERT INTO `p2_scatter` VALUES (7575.75, 7703200.00);
INSERT INTO `p2_scatter` VALUES (8823.90, 9198200.00);
INSERT INTO `p2_scatter` VALUES (10237.06, 11037200.00);
INSERT INTO `p2_scatter` VALUES (11861.10, 13151000.00);
INSERT INTO `p2_scatter` VALUES (13669.60, 15286600.00);
INSERT INTO `p2_scatter` VALUES (11939.10, 12931000.00);
INSERT INTO `p2_scatter` VALUES (11414.00, 12470000.00);
INSERT INTO `p2_scatter` VALUES (6586.00, 6559412.00);
INSERT INTO `p2_scatter` VALUES (4400.00, 2843500.00);
INSERT INTO `p2_scatter` VALUES (5300.00, 3575100.00);
INSERT INTO `p2_scatter` VALUES (6500.00, 4490300.00);
INSERT INTO `p2_scatter` VALUES (7500.00, 5317900.00);
INSERT INTO `p2_scatter` VALUES (7900.00, 5953700.00);
INSERT INTO `p2_scatter` VALUES (6000.00, 4035300.00);
INSERT INTO `p2_scatter` VALUES (12524.00, 19980000.00);
INSERT INTO `p2_scatter` VALUES (7784.00, 9532200.00);
INSERT INTO `p2_scatter` VALUES (9237.00, 11563100.00);
INSERT INTO `p2_scatter` VALUES (11105.50, 14683100.00);
INSERT INTO `p2_scatter` VALUES (12852.00, 17216200.00);
INSERT INTO `p2_scatter` VALUES (14606.23, 20364300.00);
INSERT INTO `p2_scatter` VALUES (2628.00, 1598500.00);
INSERT INTO `p2_scatter` VALUES (3139.00, 1940000.00);
INSERT INTO `p2_scatter` VALUES (3801.00, 2461000.00);
INSERT INTO `p2_scatter` VALUES (4455.00, 2938000.00);
INSERT INTO `p2_scatter` VALUES (5111.00, 3517000.00);
INSERT INTO `p2_scatter` VALUES (3036.00, 1933000.00);
INSERT INTO `p2_scatter` VALUES (1518.10, 894200.00);
INSERT INTO `p2_scatter` VALUES (2109.90, 1340000.00);
INSERT INTO `p2_scatter` VALUES (2473.50, 1617000.00);
INSERT INTO `p2_scatter` VALUES (2784.50, 1850000.00);
INSERT INTO `p2_scatter` VALUES (2843.30, 2127000.00);
INSERT INTO `p2_scatter` VALUES (1752.90, 1063000.00);
INSERT INTO `p2_scatter` VALUES (1084.90, 721500.00);
INSERT INTO `p2_scatter` VALUES (1680.50, 1268000.00);
INSERT INTO `p2_scatter` VALUES (1984.90, 1566000.00);
INSERT INTO `p2_scatter` VALUES (2261.90, 1812000.00);
INSERT INTO `p2_scatter` VALUES (2535.10, 2114000.00);
INSERT INTO `p2_scatter` VALUES (1451.50, 1068000.00);
INSERT INTO `p2_scatter` VALUES (2389.59, 1701800.00);
INSERT INTO `p2_scatter` VALUES (2804.03, 2041000.00);
INSERT INTO `p2_scatter` VALUES (3363.31, 2547000.00);
INSERT INTO `p2_scatter` VALUES (3864.48, 3001000.00);
INSERT INTO `p2_scatter` VALUES (4418.07, 3550000.00);
INSERT INTO `p2_scatter` VALUES (2591.75, 1846000.00);
INSERT INTO `p2_scatter` VALUES (1477.40, 958000.00);
INSERT INTO `p2_scatter` VALUES (1666.40, 1095000.00);
INSERT INTO `p2_scatter` VALUES (1852.20, 1261000.00);
INSERT INTO `p2_scatter` VALUES (1015.80, 629000.00);
INSERT INTO `p2_scatter` VALUES (3339.00, 3776800.00);
INSERT INTO `p2_scatter` VALUES (3975.00, 4586000.00);
INSERT INTO `p2_scatter` VALUES (4839.04, 5895000.00);
INSERT INTO `p2_scatter` VALUES (5699.54, 7073000.00);
INSERT INTO `p2_scatter` VALUES (6595.00, 8495000.00);
INSERT INTO `p2_scatter` VALUES (3892.84, 4384000.00);
INSERT INTO `p2_scatter` VALUES (4470.00, 4094400.00);
INSERT INTO `p2_scatter` VALUES (5122.00, 4792000.00);
INSERT INTO `p2_scatter` VALUES (6089.00, 5993000.00);
INSERT INTO `p2_scatter` VALUES (6903.00, 6946000.00);
INSERT INTO `p2_scatter` VALUES (7724.00, 8052000.00);
INSERT INTO `p2_scatter` VALUES (4268.00, 3942000.00);
INSERT INTO `p2_scatter` VALUES (4470.80, 4919100.00);
INSERT INTO `p2_scatter` VALUES (4971.90, 5063000.00);
INSERT INTO `p2_scatter` VALUES (5539.60, 6318000.00);
INSERT INTO `p2_scatter` VALUES (6223.80, 7240000.00);
INSERT INTO `p2_scatter` VALUES (7115.30, 8405000.00);
INSERT INTO `p2_scatter` VALUES (4314.80, 4259000.00);
INSERT INTO `p2_scatter` VALUES (1504.40, 1084400.00);
INSERT INTO `p2_scatter` VALUES (1775.80, 1304000.00);
INSERT INTO `p2_scatter` VALUES (2278.70, 1705000.00);
INSERT INTO `p2_scatter` VALUES (2697.90, 2043000.00);
INSERT INTO `p2_scatter` VALUES (1946.71, 1470100.00);
INSERT INTO `p2_scatter` VALUES (2286.62, 1870500.00);
INSERT INTO `p2_scatter` VALUES (2749.23, 2411900.00);
INSERT INTO `p2_scatter` VALUES (3303.09, 3239000.00);
INSERT INTO `p2_scatter` VALUES (2896.18, 3632900.00);
INSERT INTO `p2_scatter` VALUES (3416.01, 4528600.00);
INSERT INTO `p2_scatter` VALUES (4112.73, 5747100.00);
INSERT INTO `p2_scatter` VALUES (4945.34, 7689300.00);
INSERT INTO `p2_scatter` VALUES (5780.54, 9621800.00);
INSERT INTO `p2_scatter` VALUES (4280.98, 6733600.00);
INSERT INTO `p2_scatter` VALUES (1834.86, 1494100.00);
INSERT INTO `p2_scatter` VALUES (2206.00, 1938000.00);
INSERT INTO `p2_scatter` VALUES (2648.99, 2524000.00);
INSERT INTO `p2_scatter` VALUES (3248.09, 3417200.00);
INSERT INTO `p2_scatter` VALUES (3835.00, 4362000.00);
INSERT INTO `p2_scatter` VALUES (2614.12, 2907300.00);
INSERT INTO `p2_scatter` VALUES (1949.36, 1446600.00);
INSERT INTO `p2_scatter` VALUES (2315.67, 1860100.00);
INSERT INTO `p2_scatter` VALUES (2795.73, 2382900.00);
INSERT INTO `p2_scatter` VALUES (3347.19, 3236800.00);
INSERT INTO `p2_scatter` VALUES (3921.55, 4069300.00);
INSERT INTO `p2_scatter` VALUES (2632.41, 2655400.00);
INSERT INTO `p2_scatter` VALUES (4903.46, 5327700.00);
INSERT INTO `p2_scatter` VALUES (5626.78, 6216400.00);
INSERT INTO `p2_scatter` VALUES (5329.23, 7525500.00);
INSERT INTO `p2_scatter` VALUES (6481.84, 9716200.00);
INSERT INTO `p2_scatter` VALUES (5138.32, 7299400.00);
INSERT INTO `p2_scatter` VALUES (2190.20, 2197200.00);
INSERT INTO `p2_scatter` VALUES (2605.08, 2767400.00);
INSERT INTO `p2_scatter` VALUES (3207.86, 3558600.00);
INSERT INTO `p2_scatter` VALUES (3881.96, 4833700.00);
INSERT INTO `p2_scatter` VALUES (4560.80, 6059200.00);
INSERT INTO `p2_scatter` VALUES (3324.67, 4240800.00);
INSERT INTO `p2_scatter` VALUES (2522.35, 1925500.00);
INSERT INTO `p2_scatter` VALUES (3045.22, 2476900.00);
INSERT INTO `p2_scatter` VALUES (3784.14, 3252100.00);
INSERT INTO `p2_scatter` VALUES (4588.29, 4436000.00);
INSERT INTO `p2_scatter` VALUES (5478.80, 5623700.00);
INSERT INTO `p2_scatter` VALUES (4033.00, 4007500.00);
INSERT INTO `p2_scatter` VALUES (5718.59, 7086100.00);
INSERT INTO `p2_scatter` VALUES (6412.35, 7883300.00);
INSERT INTO `p2_scatter` VALUES (7444.20, 9510900.00);
INSERT INTO `p2_scatter` VALUES (8469.89, 11413800.00);
INSERT INTO `p2_scatter` VALUES (9562.18, 13597800.00);
INSERT INTO `p2_scatter` VALUES (6897.86, 9801500.00);
INSERT INTO `p2_scatter` VALUES (5512.00, 5330000.00);
INSERT INTO `p2_scatter` VALUES (8276.00, 8110000.00);
INSERT INTO `p2_scatter` VALUES (12029.00, 11980000.00);
INSERT INTO `p2_scatter` VALUES (15044.00, 15120000.00);
INSERT INTO `p2_scatter` VALUES (17904.00, 18590000.00);
INSERT INTO `p2_scatter` VALUES (15119.00, 14710000.00);
INSERT INTO `p2_scatter` VALUES (3070.12, 2513200.00);
INSERT INTO `p2_scatter` VALUES (3937.60, 3480400.00);
INSERT INTO `p2_scatter` VALUES (5390.95, 5094700.00);
INSERT INTO `p2_scatter` VALUES (6662.01, 6814300.00);
INSERT INTO `p2_scatter` VALUES (7793.48, 8286300.00);
INSERT INTO `p2_scatter` VALUES (2247.45, 3633900.00);
INSERT INTO `p2_scatter` VALUES (2736.03, 1952700.00);
INSERT INTO `p2_scatter` VALUES (3415.79, 2621100.00);
INSERT INTO `p2_scatter` VALUES (4736.33, 4722100.00);
INSERT INTO `p2_scatter` VALUES (4956.70, 4290300.00);
INSERT INTO `p2_scatter` VALUES (5760.06, 5204800.00);
INSERT INTO `p2_scatter` VALUES (3936.49, 3747500.00);
INSERT INTO `p2_scatter` VALUES (5270.05, 5276100.00);
INSERT INTO `p2_scatter` VALUES (6428.95, 7368500.00);
INSERT INTO `p2_scatter` VALUES (6692.93, 8259400.00);
INSERT INTO `p2_scatter` VALUES (8018.66, 10131600.00);
INSERT INTO `p2_scatter` VALUES (9067.71, 11493200.00);
INSERT INTO `p2_scatter` VALUES (8300.88, 10068800.00);
INSERT INTO `p2_scatter` VALUES (1300.21, 1206300.00);
INSERT INTO `p2_scatter` VALUES (1576.80, 1392100.00);
INSERT INTO `p2_scatter` VALUES (3000.11, 2786300.00);
INSERT INTO `p2_scatter` VALUES (4293.15, 4408300.00);
INSERT INTO `p2_scatter` VALUES (5044.43, 5217500.00);
INSERT INTO `p2_scatter` VALUES (2462.29, 1647500.00);
INSERT INTO `p2_scatter` VALUES (2309.17, 2018600.00);
INSERT INTO `p2_scatter` VALUES (2786.38, 2689000.00);
INSERT INTO `p2_scatter` VALUES (3819.97, 3543900.00);
INSERT INTO `p2_scatter` VALUES (4390.48, 4772000.00);
INSERT INTO `p2_scatter` VALUES (5171.23, 5773200.00);
INSERT INTO `p2_scatter` VALUES (2500.58, 2453900.00);
INSERT INTO `p2_scatter` VALUES (4775.63, 3901900.00);
INSERT INTO `p2_scatter` VALUES (6709.86, 5820700.00);
INSERT INTO `p2_scatter` VALUES (8265.45, 7856500.00);
INSERT INTO `p2_scatter` VALUES (10758.00, 11095400.00);
INSERT INTO `p2_scatter` VALUES (13361.40, 13976700.00);
INSERT INTO `p2_scatter` VALUES (13556.00, 14130000.00);
INSERT INTO `p2_scatter` VALUES (2720.88, 2582200.00);
INSERT INTO `p2_scatter` VALUES (3359.17, 3710300.00);
INSERT INTO `p2_scatter` VALUES (5864.27, 6072600.00);
INSERT INTO `p2_scatter` VALUES (6876.28, 7475100.00);
INSERT INTO `p2_scatter` VALUES (7973.82, 9051200.00);
INSERT INTO `p2_scatter` VALUES (6899.32, 5147900.00);
INSERT INTO `p2_scatter` VALUES (9344.36, 7902776.00);
INSERT INTO `p2_scatter` VALUES (12200.00, 11260000.00);
INSERT INTO `p2_scatter` VALUES (15900.00, 14809000.00);
INSERT INTO `p2_scatter` VALUES (18100.00, 18206000.00);
INSERT INTO `p2_scatter` VALUES (20800.00, 21600000.00);
INSERT INTO `p2_scatter` VALUES (21100.00, 21945000.00);
INSERT INTO `p2_scatter` VALUES (4650.31, 4102800.00);
INSERT INTO `p2_scatter` VALUES (5668.70, 5636700.00);
INSERT INTO `p2_scatter` VALUES (5846.49, 6516800.00);
INSERT INTO `p2_scatter` VALUES (10372.30, 10588900.00);
INSERT INTO `p2_scatter` VALUES (10932.62, 10628100.00);
INSERT INTO `p2_scatter` VALUES (8745.68, 7837100.00);
INSERT INTO `p2_scatter` VALUES (2099.63, 1850500.00);
INSERT INTO `p2_scatter` VALUES (2633.52, 2609900.00);
INSERT INTO `p2_scatter` VALUES (3893.87, 3612800.00);
INSERT INTO `p2_scatter` VALUES (4545.08, 4570500.00);
INSERT INTO `p2_scatter` VALUES (5358.05, 5571600.00);
INSERT INTO `p2_scatter` VALUES (4104.97, 3868900.00);
INSERT INTO `p2_scatter` VALUES (1211.00, 653400.00);
INSERT INTO `p2_scatter` VALUES (1392.00, 762900.00);
INSERT INTO `p2_scatter` VALUES (1750.00, 1049100.00);
INSERT INTO `p2_scatter` VALUES (5356.00, 3634000.00);
INSERT INTO `p2_scatter` VALUES (6351.00, 4363800.00);
INSERT INTO `p2_scatter` VALUES (7952.00, 5748600.00);
INSERT INTO `p2_scatter` VALUES (4787.00, 2596700.00);
INSERT INTO `p2_scatter` VALUES (5328.00, 3168000.00);
INSERT INTO `p2_scatter` VALUES (4565.00, 2899000.00);
INSERT INTO `p2_scatter` VALUES (4200.00, 3238000.00);
INSERT INTO `p2_scatter` VALUES (4780.00, 3610000.00);
INSERT INTO `p2_scatter` VALUES (5311.20, 4260000.00);
INSERT INTO `p2_scatter` VALUES (2911.00, 1517000.00);
INSERT INTO `p2_scatter` VALUES (3256.00, 1720000.00);
INSERT INTO `p2_scatter` VALUES (4235.00, 2300000.00);
INSERT INTO `p2_scatter` VALUES (2849.00, 1438600.00);
INSERT INTO `p2_scatter` VALUES (3276.00, 1707900.00);
INSERT INTO `p2_scatter` VALUES (3788.00, 2285300.00);
INSERT INTO `p2_scatter` VALUES (3363.00, 1748700.00);
INSERT INTO `p2_scatter` VALUES (3734.77, 1998100.00);
INSERT INTO `p2_scatter` VALUES (4780.15, 2605200.00);
INSERT INTO `p2_scatter` VALUES (3501.00, 1926000.00);
INSERT INTO `p2_scatter` VALUES (4022.00, 2277400.00);
INSERT INTO `p2_scatter` VALUES (5055.00, 2984500.00);
INSERT INTO `p2_scatter` VALUES (1990.00, 1075000.00);
INSERT INTO `p2_scatter` VALUES (2480.00, 1420000.00);
INSERT INTO `p2_scatter` VALUES (3226.00, 1908400.00);
INSERT INTO `p2_scatter` VALUES (1047.90, 739023.00);
INSERT INTO `p2_scatter` VALUES (1317.41, 96411.00);
INSERT INTO `p2_scatter` VALUES (7322.00, 11325000.00);
INSERT INTO `p2_scatter` VALUES (7940.00, 12836000.00);
INSERT INTO `p2_scatter` VALUES (8672.00, 14681000.00);
INSERT INTO `p2_scatter` VALUES (9849.00, 16510000.00);
INSERT INTO `p2_scatter` VALUES (6293.50, 10107000.00);
INSERT INTO `p2_scatter` VALUES (6061.10, 6705000.00);
INSERT INTO `p2_scatter` VALUES (6583.30, 7629000.00);
INSERT INTO `p2_scatter` VALUES (7248.00, 8753000.00);
INSERT INTO `p2_scatter` VALUES (7967.80, 10547000.00);
INSERT INTO `p2_scatter` VALUES (9980.30, 12669000.00);
INSERT INTO `p2_scatter` VALUES (6037.90, 7005000.00);
INSERT INTO `p2_scatter` VALUES (4489.30, 4426000.00);
INSERT INTO `p2_scatter` VALUES (4865.40, 5036100.00);
INSERT INTO `p2_scatter` VALUES (5341.10, 5792000.00);
INSERT INTO `p2_scatter` VALUES (5857.90, 6581200.00);
INSERT INTO `p2_scatter` VALUES (6370.30, 7397000.00);
INSERT INTO `p2_scatter` VALUES (3913.30, 4062000.00);
INSERT INTO `p2_scatter` VALUES (1870.75, 1438300.00);
INSERT INTO `p2_scatter` VALUES (2040.21, 1637800.00);
INSERT INTO `p2_scatter` VALUES (2255.80, 1881600.00);
INSERT INTO `p2_scatter` VALUES (2478.62, 2179400.00);
INSERT INTO `p2_scatter` VALUES (2707.60, 2449500.00);
INSERT INTO `p2_scatter` VALUES (1553.26, 1325000.00);
INSERT INTO `p2_scatter` VALUES (5942.33, 6651600.00);
INSERT INTO `p2_scatter` VALUES (6448.32, 7563400.00);
INSERT INTO `p2_scatter` VALUES (7093.57, 8701400.00);
INSERT INTO `p2_scatter` VALUES (8001.34, 9823900.00);
INSERT INTO `p2_scatter` VALUES (8624.41, 11777600.00);
INSERT INTO `p2_scatter` VALUES (5337.90, 6229500.00);
INSERT INTO `p2_scatter` VALUES (5596.20, 5530000.00);
INSERT INTO `p2_scatter` VALUES (6080.30, 6293000.00);
INSERT INTO `p2_scatter` VALUES (6770.70, 7224000.00);
INSERT INTO `p2_scatter` VALUES (7550.20, 8238000.00);
INSERT INTO `p2_scatter` VALUES (8213.49, 9116800.00);
INSERT INTO `p2_scatter` VALUES (5618.71, 4958200.00);
INSERT INTO `p2_scatter` VALUES (6098.51, 5635100.00);
INSERT INTO `p2_scatter` VALUES (6728.21, 6461700.00);
INSERT INTO `p2_scatter` VALUES (7341.74, 7288700.00);
INSERT INTO `p2_scatter` VALUES (8012.41, 8196700.00);
INSERT INTO `p2_scatter` VALUES (5014.50, 4530000.00);
INSERT INTO `p2_scatter` VALUES (5646.00, 5288000.00);
INSERT INTO `p2_scatter` VALUES (6162.60, 6036000.00);
INSERT INTO `p2_scatter` VALUES (6780.80, 7182000.00);
INSERT INTO `p2_scatter` VALUES (7487.58, 7951200.00);
INSERT INTO `p2_scatter` VALUES (8151.00, 8447000.00);
INSERT INTO `p2_scatter` VALUES (5028.00, 4756000.00);
INSERT INTO `p2_scatter` VALUES (5753.40, 5537000.00);
INSERT INTO `p2_scatter` VALUES (6239.70, 6296000.00);
INSERT INTO `p2_scatter` VALUES (6855.40, 6951000.00);
INSERT INTO `p2_scatter` VALUES (7549.40, 7900000.00);
INSERT INTO `p2_scatter` VALUES (8222.70, 8944000.00);
INSERT INTO `p2_scatter` VALUES (5039.20, 4820000.00);
INSERT INTO `p2_scatter` VALUES (1955.67, 1384400.00);
INSERT INTO `p2_scatter` VALUES (2139.17, 1859300.00);
INSERT INTO `p2_scatter` VALUES (2365.33, 2083000.00);
INSERT INTO `p2_scatter` VALUES (1551.30, 1242000.00);
INSERT INTO `p2_scatter` VALUES (2304.00, 1337000.00);
INSERT INTO `p2_scatter` VALUES (2509.00, 1523000.00);
INSERT INTO `p2_scatter` VALUES (2770.00, 1734000.00);
INSERT INTO `p2_scatter` VALUES (3062.00, 1992000.00);
INSERT INTO `p2_scatter` VALUES (3393.00, 2264000.00);
INSERT INTO `p2_scatter` VALUES (2171.00, 1315000.00);
INSERT INTO `p2_scatter` VALUES (1389.54, 1054000.00);
INSERT INTO `p2_scatter` VALUES (1510.13, 1201800.00);
INSERT INTO `p2_scatter` VALUES (1696.47, 1382300.00);
INSERT INTO `p2_scatter` VALUES (1832.74, 1592200.00);
INSERT INTO `p2_scatter` VALUES (1998.41, 1799000.00);
INSERT INTO `p2_scatter` VALUES (1133.31, 929600.00);
INSERT INTO `p2_scatter` VALUES (3541.75, 4220300.00);
INSERT INTO `p2_scatter` VALUES (3861.46, 4810000.00);
INSERT INTO `p2_scatter` VALUES (4262.75, 5535500.00);
INSERT INTO `p2_scatter` VALUES (4632.00, 5983100.00);
INSERT INTO `p2_scatter` VALUES (5100.00, 6713300.00);
INSERT INTO `p2_scatter` VALUES (3233.00, 3919000.00);
INSERT INTO `p2_scatter` VALUES (3726.50, 263.20);
INSERT INTO `p2_scatter` VALUES (4053.55, 2996200.00);
INSERT INTO `p2_scatter` VALUES (4469.93, 3453900.00);
INSERT INTO `p2_scatter` VALUES (4906.13, 3683100.00);
INSERT INTO `p2_scatter` VALUES (5376.96, 4165600.00);
INSERT INTO `p2_scatter` VALUES (3171.60, 2217000.00);
INSERT INTO `p2_scatter` VALUES (4532.53, 2416000.00);
INSERT INTO `p2_scatter` VALUES (5303.00, 3941000.00);
INSERT INTO `p2_scatter` VALUES (6159.08, 4781000.00);
INSERT INTO `p2_scatter` VALUES (7190.00, 5967000.00);
INSERT INTO `p2_scatter` VALUES (8328.24, 7075000.00);
INSERT INTO `p2_scatter` VALUES (5312.30, 3342000.00);
INSERT INTO `p2_scatter` VALUES (2914.39, 2513100.00);
INSERT INTO `p2_scatter` VALUES (3386.00, 3330400.00);
INSERT INTO `p2_scatter` VALUES (4735.69, 4358600.00);
INSERT INTO `p2_scatter` VALUES (4934.00, 5805500.00);
INSERT INTO `p2_scatter` VALUES (5596.80, 5051500.00);
INSERT INTO `p2_scatter` VALUES (3813.09, 3564300.00);
INSERT INTO `p2_scatter` VALUES (1665.22, 87860.00);
INSERT INTO `p2_scatter` VALUES (1852.00, 160446.00);
INSERT INTO `p2_scatter` VALUES (1318.06, 230100.00);
INSERT INTO `p2_scatter` VALUES (2513.00, 300000.00);
INSERT INTO `p2_scatter` VALUES (2049.87, 396000.00);
INSERT INTO `p2_scatter` VALUES (3706.32, 2930000.00);
INSERT INTO `p2_scatter` VALUES (4170.00, 3330000.00);
INSERT INTO `p2_scatter` VALUES (4658.61, 3730000.00);
INSERT INTO `p2_scatter` VALUES (5628.00, 4230000.00);
INSERT INTO `p2_scatter` VALUES (6545.92, 4690000.00);
INSERT INTO `p2_scatter` VALUES (2891.16, 2240000.00);
INSERT INTO `p2_scatter` VALUES (3208.00, 2540000.00);
INSERT INTO `p2_scatter` VALUES (3457.89, 2960000.00);
INSERT INTO `p2_scatter` VALUES (4086.00, 3650000.00);
INSERT INTO `p2_scatter` VALUES (4378.51, 4256000.00);
INSERT INTO `p2_scatter` VALUES (20532.98, 21152300.00);
INSERT INTO `p2_scatter` VALUES (23096.10, 24051300.00);
INSERT INTO `p2_scatter` VALUES (25713.70, 26985300.00);
INSERT INTO `p2_scatter` VALUES (28512.47, 30375500.00);
INSERT INTO `p2_scatter` VALUES (31586.27, 34215200.00);
INSERT INTO `p2_scatter` VALUES (25895.99, 29010200.00);
INSERT INTO `p2_scatter` VALUES (1580.89, 970000.00);
INSERT INTO `p2_scatter` VALUES (1880.60, 1175000.00);
INSERT INTO `p2_scatter` VALUES (2220.30, 1412000.00);
INSERT INTO `p2_scatter` VALUES (2684.99, 1692000.00);
INSERT INTO `p2_scatter` VALUES (3222.00, 2005400.00);
INSERT INTO `p2_scatter` VALUES (1243.56, 541700.00);
INSERT INTO `p2_scatter` VALUES (4008.64, 2961700.00);
INSERT INTO `p2_scatter` VALUES (4683.96, 3612200.00);
INSERT INTO `p2_scatter` VALUES (5538.47, 4299900.00);
INSERT INTO `p2_scatter` VALUES (6494.11, 5827000.00);
INSERT INTO `p2_scatter` VALUES (7520.71, 7704300.00);
INSERT INTO `p2_scatter` VALUES (8001.60, 8198300.00);
INSERT INTO `p2_scatter` VALUES (2718.00, 1650000.00);
INSERT INTO `p2_scatter` VALUES (3268.00, 2000000.00);
INSERT INTO `p2_scatter` VALUES (4160.00, 3170000.00);
INSERT INTO `p2_scatter` VALUES (4306.00, 3170000.00);
INSERT INTO `p2_scatter` VALUES (5015.00, 3680000.00);
INSERT INTO `p2_scatter` VALUES (4017.00, 2500000.00);
INSERT INTO `p2_scatter` VALUES (4693.00, 4430000.00);
INSERT INTO `p2_scatter` VALUES (5612.00, 5920000.00);
INSERT INTO `p2_scatter` VALUES (6573.00, 7030000.00);
INSERT INTO `p2_scatter` VALUES (7691.00, 8560000.00);
INSERT INTO `p2_scatter` VALUES (8853.00, 9720000.00);
INSERT INTO `p2_scatter` VALUES (7753.00, 6950000.00);
INSERT INTO `p2_scatter` VALUES (3544.80, 2597500.00);
INSERT INTO `p2_scatter` VALUES (3990.20, 2947000.00);
INSERT INTO `p2_scatter` VALUES (4541.00, 3384300.00);
INSERT INTO `p2_scatter` VALUES (5494.50, 4150000.00);
INSERT INTO `p2_scatter` VALUES (6024.20, 4469800.00);
INSERT INTO `p2_scatter` VALUES (4074.32, 2561400.00);
INSERT INTO `p2_scatter` VALUES (2159.91, 1295800.00);
INSERT INTO `p2_scatter` VALUES (2436.12, 1462600.00);
INSERT INTO `p2_scatter` VALUES (2656.48, 1644100.00);
INSERT INTO `p2_scatter` VALUES (3054.52, 1879900.00);
INSERT INTO `p2_scatter` VALUES (3268.57, 1984600.00);
INSERT INTO `p2_scatter` VALUES (2047.05, 1102600.00);
INSERT INTO `p2_scatter` VALUES (1838.94, 1145700.00);
INSERT INTO `p2_scatter` VALUES (2114.90, 1315500.00);
INSERT INTO `p2_scatter` VALUES (2389.80, 1505600.00);
INSERT INTO `p2_scatter` VALUES (2673.51, 1695300.00);
INSERT INTO `p2_scatter` VALUES (3020.07, 1943800.00);
INSERT INTO `p2_scatter` VALUES (2175.43, 1360100.00);
INSERT INTO `p2_scatter` VALUES (4087.87, 2055200.00);
INSERT INTO `p2_scatter` VALUES (4747.00, 2420600.00);
INSERT INTO `p2_scatter` VALUES (5730.00, 2925000.00);
INSERT INTO `p2_scatter` VALUES (6703.00, 3420000.00);
INSERT INTO `p2_scatter` VALUES (7636.78, 3941400.00);
INSERT INTO `p2_scatter` VALUES (6840.00, 3550000.00);
INSERT INTO `p2_scatter` VALUES (1760.20, 1095000.00);
INSERT INTO `p2_scatter` VALUES (2025.00, 1248000.00);
INSERT INTO `p2_scatter` VALUES (2250.00, 1411000.00);
INSERT INTO `p2_scatter` VALUES (2500.00, 1550000.00);
INSERT INTO `p2_scatter` VALUES (2800.00, 1780000.00);
INSERT INTO `p2_scatter` VALUES (1235.00, 869300.00);
INSERT INTO `p2_scatter` VALUES (8121.00, 8080000.00);
INSERT INTO `p2_scatter` VALUES (9410.00, 9790000.00);
INSERT INTO `p2_scatter` VALUES (14089.55, 16599200.00);
INSERT INTO `p2_scatter` VALUES (14843.00, 17670000.00);
INSERT INTO `p2_scatter` VALUES (16699.63, 19834096.00);
INSERT INTO `p2_scatter` VALUES (15190.68, 16605634.00);
INSERT INTO `p2_scatter` VALUES (3739.00, 2540000.00);
INSERT INTO `p2_scatter` VALUES (4552.00, 3920000.00);
INSERT INTO `p2_scatter` VALUES (5411.16, 5385600.00);
INSERT INTO `p2_scatter` VALUES (5956.00, 6000000.00);
INSERT INTO `p2_scatter` VALUES (6459.93, 6367442.00);
INSERT INTO `p2_scatter` VALUES (5934.30, 5779109.00);
INSERT INTO `p2_scatter` VALUES (3779.00, 2450000.00);
INSERT INTO `p2_scatter` VALUES (4759.00, 3180000.00);
INSERT INTO `p2_scatter` VALUES (6093.80, 5619300.00);
INSERT INTO `p2_scatter` VALUES (6429.00, 6040000.00);
INSERT INTO `p2_scatter` VALUES (7018.93, 6440329.00);
INSERT INTO `p2_scatter` VALUES (5799.59, 5320897.00);
INSERT INTO `p2_scatter` VALUES (4095.00, 2690000.00);
INSERT INTO `p2_scatter` VALUES (4332.00, 3620000.00);
INSERT INTO `p2_scatter` VALUES (6197.15, 5680500.00);
INSERT INTO `p2_scatter` VALUES (6917.00, 6410000.00);
INSERT INTO `p2_scatter` VALUES (7683.59, 6782744.00);
INSERT INTO `p2_scatter` VALUES (6479.11, 5731859.00);
INSERT INTO `p2_scatter` VALUES (1569.00, 1380000.00);
INSERT INTO `p2_scatter` VALUES (2034.00, 1620000.00);
INSERT INTO `p2_scatter` VALUES (3794.81, 3321700.00);
INSERT INTO `p2_scatter` VALUES (5145.00, 4350000.00);
INSERT INTO `p2_scatter` VALUES (5608.64, 5204884.00);
INSERT INTO `p2_scatter` VALUES (4300.49, 4213358.00);
INSERT INTO `p2_scatter` VALUES (4278.00, 3120000.00);
INSERT INTO `p2_scatter` VALUES (5007.00, 4050000.00);
INSERT INTO `p2_scatter` VALUES (4862.48, 4277700.00);
INSERT INTO `p2_scatter` VALUES (5725.00, 5580000.00);
INSERT INTO `p2_scatter` VALUES (6817.97, 6532742.00);
INSERT INTO `p2_scatter` VALUES (5790.08, 5787408.00);
INSERT INTO `p2_scatter` VALUES (3064.00, 2250000.00);
INSERT INTO `p2_scatter` VALUES (3357.00, 2760000.00);
INSERT INTO `p2_scatter` VALUES (4380.30, 3621900.00);
INSERT INTO `p2_scatter` VALUES (5140.00, 4370000.00);
INSERT INTO `p2_scatter` VALUES (6060.52, 5162952.00);
INSERT INTO `p2_scatter` VALUES (5481.89, 4794180.00);
INSERT INTO `p2_scatter` VALUES (2036.00, 2390000.00);
INSERT INTO `p2_scatter` VALUES (2615.00, 3980000.00);
INSERT INTO `p2_scatter` VALUES (3324.72, 5265300.00);
INSERT INTO `p2_scatter` VALUES (3684.00, 5680000.00);
INSERT INTO `p2_scatter` VALUES (6584.24, 7706800.00);
INSERT INTO `p2_scatter` VALUES (4946.11, 5681537.00);
INSERT INTO `p2_scatter` VALUES (2178.00, 1460000.00);
INSERT INTO `p2_scatter` VALUES (2496.00, 1460000.00);
INSERT INTO `p2_scatter` VALUES (3003.21, 2597300.00);
INSERT INTO `p2_scatter` VALUES (3471.00, 2840000.00);
INSERT INTO `p2_scatter` VALUES (4295.74, 3830088.00);
INSERT INTO `p2_scatter` VALUES (3735.20, 3417340.00);
INSERT INTO `p2_scatter` VALUES (2215.00, 1570000.00);
INSERT INTO `p2_scatter` VALUES (2897.00, 1630000.00);
INSERT INTO `p2_scatter` VALUES (4979.48, 4067000.00);
INSERT INTO `p2_scatter` VALUES (5683.00, 4840000.00);
INSERT INTO `p2_scatter` VALUES (6325.47, 5412083.00);
INSERT INTO `p2_scatter` VALUES (5943.38, 5194631.00);
INSERT INTO `p2_scatter` VALUES (4423.00, 2930000.00);
INSERT INTO `p2_scatter` VALUES (4874.00, 3210000.00);
INSERT INTO `p2_scatter` VALUES (6127.47, 5337000.00);
INSERT INTO `p2_scatter` VALUES (7162.00, 6450000.00);
INSERT INTO `p2_scatter` VALUES (7951.22, 7712902.00);
INSERT INTO `p2_scatter` VALUES (6897.25, 6335567.00);
INSERT INTO `p2_scatter` VALUES (2374.00, 1690000.00);
INSERT INTO `p2_scatter` VALUES (3188.00, 2230000.00);
INSERT INTO `p2_scatter` VALUES (3263.67, 2513800.00);
INSERT INTO `p2_scatter` VALUES (4352.00, 3300000.00);
INSERT INTO `p2_scatter` VALUES (5285.77, 4516200.00);
INSERT INTO `p2_scatter` VALUES (4769.77, 4244281.00);
INSERT INTO `p2_scatter` VALUES (3316.00, 2260000.00);
INSERT INTO `p2_scatter` VALUES (4238.00, 2960000.00);
INSERT INTO `p2_scatter` VALUES (4990.09, 3939400.00);
INSERT INTO `p2_scatter` VALUES (5893.00, 4650000.00);
INSERT INTO `p2_scatter` VALUES (6712.48, 5370821.00);
INSERT INTO `p2_scatter` VALUES (5847.35, 4710595.00);
INSERT INTO `p2_scatter` VALUES (1917.00, 1780000.00);
INSERT INTO `p2_scatter` VALUES (2549.00, 1980000.00);
INSERT INTO `p2_scatter` VALUES (4094.79, 3500400.00);
INSERT INTO `p2_scatter` VALUES (5117.00, 4370000.00);
INSERT INTO `p2_scatter` VALUES (5723.30, 5259644.00);
INSERT INTO `p2_scatter` VALUES (5533.57, 4767813.00);
INSERT INTO `p2_scatter` VALUES (4854.37, 25205200.00);
INSERT INTO `p2_scatter` VALUES (5078.69, 28005800.00);
INSERT INTO `p2_scatter` VALUES (5375.15, 31878900.00);
INSERT INTO `p2_scatter` VALUES (5631.93, 35792400.00);
INSERT INTO `p2_scatter` VALUES (5873.70, 40033600.00);
INSERT INTO `p2_scatter` VALUES (3972.86, 25782969.00);
INSERT INTO `p2_scatter` VALUES (4156.50, 9382300.00);
INSERT INTO `p2_scatter` VALUES (4524.53, 10548100.00);
INSERT INTO `p2_scatter` VALUES (4808.38, 11488100.00);
INSERT INTO `p2_scatter` VALUES (5187.90, 12704400.00);
INSERT INTO `p2_scatter` VALUES (5501.08, 13694600.00);
INSERT INTO `p2_scatter` VALUES (1709.00, 2173300.00);
INSERT INTO `p2_scatter` VALUES (1909.18, 2477100.00);
INSERT INTO `p2_scatter` VALUES (1970.37, 2860000.00);
INSERT INTO `p2_scatter` VALUES (2126.65, 3689900.00);
INSERT INTO `p2_scatter` VALUES (2262.77, 4275300.00);
INSERT INTO `p2_scatter` VALUES (1426.30, 2546100.00);
INSERT INTO `p2_scatter` VALUES (1604.57, 3461200.00);
INSERT INTO `p2_scatter` VALUES (1850.57, 4345900.00);
INSERT INTO `p2_scatter` VALUES (2130.65, 5213200.00);
INSERT INTO `p2_scatter` VALUES (2306.87, 5539100.00);
INSERT INTO `p2_scatter` VALUES (1379.94, 2349200.00);
INSERT INTO `p2_scatter` VALUES (1115.66, 4613700.00);
INSERT INTO `p2_scatter` VALUES (1211.29, 5288100.00);
INSERT INTO `p2_scatter` VALUES (1351.72, 6085700.00);
INSERT INTO `p2_scatter` VALUES (1538.42, 7025200.00);
INSERT INTO `p2_scatter` VALUES (1831.70, 8172000.00);
INSERT INTO `p2_scatter` VALUES (1746.54, 3215100.00);
INSERT INTO `p2_scatter` VALUES (1296.34, 2701800.00);
INSERT INTO `p2_scatter` VALUES (1425.76, 3233200.00);
INSERT INTO `p2_scatter` VALUES (1646.12, 3885000.00);
INSERT INTO `p2_scatter` VALUES (1828.39, 4514400.00);
INSERT INTO `p2_scatter` VALUES (2001.11, 5099400.00);
INSERT INTO `p2_scatter` VALUES (2529.18, 2101300.00);
INSERT INTO `p2_scatter` VALUES (2846.99, 2366300.00);
INSERT INTO `p2_scatter` VALUES (3193.39, 2718000.00);
INSERT INTO `p2_scatter` VALUES (3578.31, 3153400.00);
INSERT INTO `p2_scatter` VALUES (4010.32, 3548300.00);
INSERT INTO `p2_scatter` VALUES (3006.18, 3070900.00);
INSERT INTO `p2_scatter` VALUES (3543.34, 3678100.00);
INSERT INTO `p2_scatter` VALUES (4133.61, 4347500.00);
INSERT INTO `p2_scatter` VALUES (4594.64, 4927400.00);
INSERT INTO `p2_scatter` VALUES (4953.09, 5365200.00);
INSERT INTO `p2_scatter` VALUES (1644.19, 2756000.00);
INSERT INTO `p2_scatter` VALUES (1805.40, 3026300.00);
INSERT INTO `p2_scatter` VALUES (2238.94, 3738000.00);
INSERT INTO `p2_scatter` VALUES (2440.63, 4313500.00);
INSERT INTO `p2_scatter` VALUES (1271.18, 5003700.00);
INSERT INTO `p2_scatter` VALUES (2826.00, 2977900.00);
INSERT INTO `p2_scatter` VALUES (3392.00, 3422300.00);
INSERT INTO `p2_scatter` VALUES (3738.00, 3811500.00);
INSERT INTO `p2_scatter` VALUES (4032.00, 4215000.00);
INSERT INTO `p2_scatter` VALUES (4344.00, 4642300.00);
INSERT INTO `p2_scatter` VALUES (1055.64, 2289400.00);
INSERT INTO `p2_scatter` VALUES (1267.41, 2635500.00);
INSERT INTO `p2_scatter` VALUES (1333.89, 2760900.00);
INSERT INTO `p2_scatter` VALUES (1050.59, 2826900.00);
INSERT INTO `p2_scatter` VALUES (1543.24, 2798100.00);
INSERT INTO `p2_scatter` VALUES (1777.86, 3373100.00);
INSERT INTO `p2_scatter` VALUES (2029.56, 4054000.00);
INSERT INTO `p2_scatter` VALUES (2471.48, 4972900.00);
INSERT INTO `p2_scatter` VALUES (2765.91, 5683700.00);
INSERT INTO `p2_scatter` VALUES (1024.05, 1790000.00);
INSERT INTO `p2_scatter` VALUES (1169.27, 2112700.00);
INSERT INTO `p2_scatter` VALUES (1310.48, 2647400.00);
INSERT INTO `p2_scatter` VALUES (1471.70, 3049900.00);
INSERT INTO `p2_scatter` VALUES (1622.85, 3460500.00);
INSERT INTO `p2_scatter` VALUES (3293.82, 2670535.41);
INSERT INTO `p2_scatter` VALUES (3745.80, 3442631.86);
INSERT INTO `p2_scatter` VALUES (4305.90, 4141584.90);
INSERT INTO `p2_scatter` VALUES (5121.97, 5031316.90);
INSERT INTO `p2_scatter` VALUES (5968.30, 5925735.30);
INSERT INTO `p2_scatter` VALUES (1056.66, 1470431.87);
INSERT INTO `p2_scatter` VALUES (1091.87, 3268600.00);
INSERT INTO `p2_scatter` VALUES (1393.54, 4239900.00);
INSERT INTO `p2_scatter` VALUES (1545.81, 4737800.00);
INSERT INTO `p2_scatter` VALUES (1078.15, 2217200.00);
INSERT INTO `p2_scatter` VALUES (1126.40, 2640100.00);
INSERT INTO `p2_scatter` VALUES (1277.83, 2846900.00);
INSERT INTO `p2_scatter` VALUES (1318.21, 2990700.00);
INSERT INTO `p2_scatter` VALUES (1386.10, 3256500.00);
INSERT INTO `p2_scatter` VALUES (1023.77, 2313500.00);
INSERT INTO `p2_scatter` VALUES (1078.59, 2589900.00);
INSERT INTO `p2_scatter` VALUES (1174.72, 3032300.00);
INSERT INTO `p2_scatter` VALUES (1274.75, 3394800.00);
INSERT INTO `p2_scatter` VALUES (1363.09, 3693500.00);
INSERT INTO `p2_scatter` VALUES (1117.32, 1659500.00);
INSERT INTO `p2_scatter` VALUES (1462.80, 2157400.00);
INSERT INTO `p2_scatter` VALUES (1919.46, 2833500.00);
INSERT INTO `p2_scatter` VALUES (2535.03, 3725300.00);
INSERT INTO `p2_scatter` VALUES (1401.74, 2058400.00);
INSERT INTO `p2_scatter` VALUES (1677.83, 2474000.00);
INSERT INTO `p2_scatter` VALUES (1928.42, 2909000.00);
INSERT INTO `p2_scatter` VALUES (2183.49, 3284000.00);
INSERT INTO `p2_scatter` VALUES (2347.52, 3604300.00);
INSERT INTO `p2_scatter` VALUES (1310.17, 2118600.00);
INSERT INTO `p2_scatter` VALUES (1418.41, 2300900.00);
INSERT INTO `p2_scatter` VALUES (1507.70, 2542000.00);
INSERT INTO `p2_scatter` VALUES (1641.56, 2829800.00);
INSERT INTO `p2_scatter` VALUES (1816.67, 3414300.00);
INSERT INTO `p2_scatter` VALUES (1098.60, 2197100.00);
INSERT INTO `p2_scatter` VALUES (8159.14, 7299300.00);
INSERT INTO `p2_scatter` VALUES (9499.62, 9032400.00);
INSERT INTO `p2_scatter` VALUES (11001.08, 11097981.00);
INSERT INTO `p2_scatter` VALUES (13094.60, 13684200.00);
INSERT INTO `p2_scatter` VALUES (15209.74, 16990200.00);
INSERT INTO `p2_scatter` VALUES (11584.60, 12154900.00);
INSERT INTO `p2_scatter` VALUES (2901.14, 2810200.00);
INSERT INTO `p2_scatter` VALUES (3297.26, 3514800.00);
INSERT INTO `p2_scatter` VALUES (4018.78, 4434904.00);
INSERT INTO `p2_scatter` VALUES (5336.40, 5981400.00);
INSERT INTO `p2_scatter` VALUES (6976.65, 8147500.00);
INSERT INTO `p2_scatter` VALUES (5452.29, 601.75);
INSERT INTO `p2_scatter` VALUES (4253.61, 4535100.00);
INSERT INTO `p2_scatter` VALUES (5152.55, 5588100.00);
INSERT INTO `p2_scatter` VALUES (7983.89, 8828883.00);
INSERT INTO `p2_scatter` VALUES (10640.61, 12908913.00);
INSERT INTO `p2_scatter` VALUES (13519.07, 17317466.64);
INSERT INTO `p2_scatter` VALUES (10231.37, 1231.09);
INSERT INTO `p2_scatter` VALUES (1527.79, 1537800.00);
INSERT INTO `p2_scatter` VALUES (1727.66, 1926800.00);
INSERT INTO `p2_scatter` VALUES (2205.06, 2403321.00);
INSERT INTO `p2_scatter` VALUES (3123.46, 3495500.00);
INSERT INTO `p2_scatter` VALUES (4197.05, 4638600.00);
INSERT INTO `p2_scatter` VALUES (3167.74, 331.00);
INSERT INTO `p2_scatter` VALUES (2143.69, 2197400.00);
INSERT INTO `p2_scatter` VALUES (2473.24, 2843400.00);
INSERT INTO `p2_scatter` VALUES (3069.82, 3645176.00);
INSERT INTO `p2_scatter` VALUES (3935.24, 4996700.00);
INSERT INTO `p2_scatter` VALUES (5278.85, 6946300.00);
INSERT INTO `p2_scatter` VALUES (4119.74, 514.27);
INSERT INTO `p2_scatter` VALUES (1345.77, 974000.00);
INSERT INTO `p2_scatter` VALUES (1568.79, 1253700.00);
INSERT INTO `p2_scatter` VALUES (2016.35, 1648324.00);
INSERT INTO `p2_scatter` VALUES (2746.71, 2353984.99);
INSERT INTO `p2_scatter` VALUES (3651.69, 3293939.31);
INSERT INTO `p2_scatter` VALUES (2767.39, 245.42);
INSERT INTO `p2_scatter` VALUES (1077.07, 1011200.00);
INSERT INTO `p2_scatter` VALUES (1801.21, 1720200.00);
INSERT INTO `p2_scatter` VALUES (2564.30, 2526801.00);
INSERT INTO `p2_scatter` VALUES (3641.70, 3700800.00);
INSERT INTO `p2_scatter` VALUES (4988.03, 5192100.00);
INSERT INTO `p2_scatter` VALUES (3875.58, 390.95);
INSERT INTO `p2_scatter` VALUES (1435.85, 1356200.00);
INSERT INTO `p2_scatter` VALUES (1666.60, 1767900.00);
INSERT INTO `p2_scatter` VALUES (2090.70, 2351582.00);
INSERT INTO `p2_scatter` VALUES (2733.31, 3196200.00);
INSERT INTO `p2_scatter` VALUES (3591.84, 4338100.00);
INSERT INTO `p2_scatter` VALUES (2701.83, 323.97);
INSERT INTO `p2_scatter` VALUES (2027.02, 1964400.00);
INSERT INTO `p2_scatter` VALUES (2787.85, 2777400.00);
INSERT INTO `p2_scatter` VALUES (3989.88, 4154877.00);
INSERT INTO `p2_scatter` VALUES (5243.63, 5766000.00);
INSERT INTO `p2_scatter` VALUES (6970.25, 8039400.00);
INSERT INTO `p2_scatter` VALUES (5111.37, 570.05);
INSERT INTO `p2_scatter` VALUES (1526.53, 1624400.00);
INSERT INTO `p2_scatter` VALUES (1775.52, 2083800.00);
INSERT INTO `p2_scatter` VALUES (2171.47, 2628442.00);
INSERT INTO `p2_scatter` VALUES (3210.58, 3849000.00);
INSERT INTO `p2_scatter` VALUES (4299.17, 5516700.00);
INSERT INTO `p2_scatter` VALUES (3309.29, 389.87);
INSERT INTO `p2_scatter` VALUES (2321.92, 2000200.00);
INSERT INTO `p2_scatter` VALUES (2716.69, 2595900.00);
INSERT INTO `p2_scatter` VALUES (3265.21, 3344611.00);
INSERT INTO `p2_scatter` VALUES (4208.38, 4560000.00);
INSERT INTO `p2_scatter` VALUES (5582.65, 6249900.00);
INSERT INTO `p2_scatter` VALUES (4281.82, 454.91);
INSERT INTO `p2_scatter` VALUES (1841.95, 1796000.00);
INSERT INTO `p2_scatter` VALUES (2154.20, 2305100.00);
INSERT INTO `p2_scatter` VALUES (2635.58, 2972234.00);
INSERT INTO `p2_scatter` VALUES (3410.39, 4070481.91);
INSERT INTO `p2_scatter` VALUES (4493.01, 5482160.61);
INSERT INTO `p2_scatter` VALUES (3446.45, 425.02);
INSERT INTO `p2_scatter` VALUES (1539.39, 1011800.00);
INSERT INTO `p2_scatter` VALUES (1806.63, 1331200.00);
INSERT INTO `p2_scatter` VALUES (2260.28, 1802318.00);
INSERT INTO `p2_scatter` VALUES (2830.02, 2421900.00);
INSERT INTO `p2_scatter` VALUES (3510.53, 3251400.00);
INSERT INTO `p2_scatter` VALUES (2568.46, 229.78);
INSERT INTO `p2_scatter` VALUES (1560.50, 1245900.00);
INSERT INTO `p2_scatter` VALUES (1991.54, 1735800.00);
INSERT INTO `p2_scatter` VALUES (2539.48, 2346651.00);
INSERT INTO `p2_scatter` VALUES (3612.36, 3437051.00);
INSERT INTO `p2_scatter` VALUES (4726.46, 4713769.84);
INSERT INTO `p2_scatter` VALUES (3474.18, 338.51);
INSERT INTO `p2_scatter` VALUES (1213.01, 1575400.00);
INSERT INTO `p2_scatter` VALUES (1315.54, 1780000.00);
INSERT INTO `p2_scatter` VALUES (1469.90, 2620500.00);
INSERT INTO `p2_scatter` VALUES (1639.21, 2926900.00);
INSERT INTO `p2_scatter` VALUES (1459.91, 2919000.00);
INSERT INTO `p2_scatter` VALUES (1606.69, 3055000.00);
INSERT INTO `p2_scatter` VALUES (1761.55, 3704000.00);
INSERT INTO `p2_scatter` VALUES (2028.08, 4699000.00);
INSERT INTO `p2_scatter` VALUES (2196.61, 5253000.00);
INSERT INTO `p2_scatter` VALUES (1739.79, 4177000.00);
INSERT INTO `p2_scatter` VALUES (18903.52, 19865700.00);
INSERT INTO `p2_scatter` VALUES (19756.48, 24255800.00);
INSERT INTO `p2_scatter` VALUES (20703.81, 29462400.00);
INSERT INTO `p2_scatter` VALUES (24017.29, 36168700.00);
INSERT INTO `p2_scatter` VALUES (27643.07, 45513400.00);
INSERT INTO `p2_scatter` VALUES (20395.32, 30021300.00);
INSERT INTO `p2_scatter` VALUES (2695.41, 2484900.00);
INSERT INTO `p2_scatter` VALUES (3186.27, 2836300.00);
INSERT INTO `p2_scatter` VALUES (4025.54, 3409000.00);
INSERT INTO `p2_scatter` VALUES (4620.41, 3916900.00);
INSERT INTO `p2_scatter` VALUES (4730.15, 4400600.00);
INSERT INTO `p2_scatter` VALUES (2732.13, 2355500.00);
INSERT INTO `p2_scatter` VALUES (1659.86, 2020800.00);
INSERT INTO `p2_scatter` VALUES (2062.56, 2425800.00);
INSERT INTO `p2_scatter` VALUES (2317.44, 2792800.00);
INSERT INTO `p2_scatter` VALUES (2566.36, 3374700.00);
INSERT INTO `p2_scatter` VALUES (3014.81, 4158600.00);
INSERT INTO `p2_scatter` VALUES (3257.68, 2530600.00);
INSERT INTO `p2_scatter` VALUES (3616.02, 3312200.00);
INSERT INTO `p2_scatter` VALUES (4934.58, 4418200.00);
INSERT INTO `p2_scatter` VALUES (5198.37, 5127500.00);
INSERT INTO `p2_scatter` VALUES (5546.82, 5964000.00);
INSERT INTO `p2_scatter` VALUES (3944.45, 4162800.00);
INSERT INTO `p2_scatter` VALUES (2304.96, 1555900.00);
INSERT INTO `p2_scatter` VALUES (2601.01, 1899100.00);
INSERT INTO `p2_scatter` VALUES (3341.13, 2849100.00);
INSERT INTO `p2_scatter` VALUES (4332.50, 3851700.00);
INSERT INTO `p2_scatter` VALUES (5156.15, 4624200.00);
INSERT INTO `p2_scatter` VALUES (3546.00, 2696100.00);
INSERT INTO `p2_scatter` VALUES (3385.70, 3434800.00);
INSERT INTO `p2_scatter` VALUES (4205.60, 4218400.00);
INSERT INTO `p2_scatter` VALUES (5292.32, 5331400.00);
INSERT INTO `p2_scatter` VALUES (6383.40, 6474000.00);
INSERT INTO `p2_scatter` VALUES (7414.84, 7213500.00);
INSERT INTO `p2_scatter` VALUES (6271.48, 6398400.00);
INSERT INTO `p2_scatter` VALUES (3251.97, 2071300.00);
INSERT INTO `p2_scatter` VALUES (3792.07, 2642200.00);
INSERT INTO `p2_scatter` VALUES (4514.47, 3345600.00);
INSERT INTO `p2_scatter` VALUES (5028.86, 4195300.00);
INSERT INTO `p2_scatter` VALUES (5623.45, 5026200.00);
INSERT INTO `p2_scatter` VALUES (4584.45, 4843800.00);
INSERT INTO `p2_scatter` VALUES (3106.25, 2510000.00);
INSERT INTO `p2_scatter` VALUES (3931.81, 3100100.00);
INSERT INTO `p2_scatter` VALUES (4356.51, 3851900.00);
INSERT INTO `p2_scatter` VALUES (4971.36, 4672100.00);
INSERT INTO `p2_scatter` VALUES (5831.41, 5631700.00);
INSERT INTO `p2_scatter` VALUES (2684.07, 1704700.00);
INSERT INTO `p2_scatter` VALUES (3304.80, 2154800.00);
INSERT INTO `p2_scatter` VALUES (3898.55, 2633500.00);
INSERT INTO `p2_scatter` VALUES (4286.88, 3110200.00);
INSERT INTO `p2_scatter` VALUES (4642.35, 3623200.00);
INSERT INTO `p2_scatter` VALUES (3895.68, 3106000.00);
INSERT INTO `p2_scatter` VALUES (3903.46, 4965200.00);
INSERT INTO `p2_scatter` VALUES (4359.69, 6225800.00);
INSERT INTO `p2_scatter` VALUES (5100.80, 7657200.00);
INSERT INTO `p2_scatter` VALUES (5710.22, 8894700.00);
INSERT INTO `p2_scatter` VALUES (6987.22, 10374800.00);
INSERT INTO `p2_scatter` VALUES (7071.29, 10403000.00);
INSERT INTO `p2_scatter` VALUES (3726.50, 3217200.00);
INSERT INTO `p2_scatter` VALUES (4251.50, 3745300.00);
INSERT INTO `p2_scatter` VALUES (4796.50, 4580200.00);
INSERT INTO `p2_scatter` VALUES (5736.50, 5786100.00);
INSERT INTO `p2_scatter` VALUES (7315.60, 7417500.00);
INSERT INTO `p2_scatter` VALUES (8316.50, 7812700.00);
INSERT INTO `p2_scatter` VALUES (3494.91, 3321700.00);
INSERT INTO `p2_scatter` VALUES (4277.74, 4207500.00);
INSERT INTO `p2_scatter` VALUES (5218.36, 5387100.00);
INSERT INTO `p2_scatter` VALUES (6535.10, 6872600.00);
INSERT INTO `p2_scatter` VALUES (7905.73, 8262900.00);
INSERT INTO `p2_scatter` VALUES (3269.75, 2455000.00);
INSERT INTO `p2_scatter` VALUES (3436.26, 3020100.00);
INSERT INTO `p2_scatter` VALUES (3879.23, 3507100.00);
INSERT INTO `p2_scatter` VALUES (4052.12, 4030900.00);
INSERT INTO `p2_scatter` VALUES (4485.69, 4631000.00);
INSERT INTO `p2_scatter` VALUES (1581.03, 1124200.00);
INSERT INTO `p2_scatter` VALUES (1912.79, 1408000.00);
INSERT INTO `p2_scatter` VALUES (2232.99, 1710800.00);
INSERT INTO `p2_scatter` VALUES (2831.08, 2088600.00);
INSERT INTO `p2_scatter` VALUES (4137.11, 3281100.00);
INSERT INTO `p2_scatter` VALUES (3794.92, 3025700.00);
INSERT INTO `p2_scatter` VALUES (3200.51, 2208000.00);
INSERT INTO `p2_scatter` VALUES (1897.01, 1401900.00);
INSERT INTO `p2_scatter` VALUES (2243.85, 1618900.00);
INSERT INTO `p2_scatter` VALUES (2549.97, 1899100.00);
INSERT INTO `p2_scatter` VALUES (2684.55, 2200300.00);
INSERT INTO `p2_scatter` VALUES (1876.83, 1456000.00);
INSERT INTO `p2_scatter` VALUES (3022.10, 2303700.00);
INSERT INTO `p2_scatter` VALUES (3746.00, 2950000.00);
INSERT INTO `p2_scatter` VALUES (4356.60, 3566500.00);
INSERT INTO `p2_scatter` VALUES (4790.71, 4042800.00);
INSERT INTO `p2_scatter` VALUES (5161.54, 4764000.00);
INSERT INTO `p2_scatter` VALUES (3994.78, 3631500.00);
INSERT INTO `p2_scatter` VALUES (1697.00, 1306200.00);
INSERT INTO `p2_scatter` VALUES (2171.00, 1666700.00);
INSERT INTO `p2_scatter` VALUES (2630.00, 2098800.00);
INSERT INTO `p2_scatter` VALUES (2936.81, 2485400.00);
INSERT INTO `p2_scatter` VALUES (3422.98, 3052100.00);
INSERT INTO `p2_scatter` VALUES (2162.72, 1523300.00);
INSERT INTO `p2_scatter` VALUES (2725.92, 2079000.00);
INSERT INTO `p2_scatter` VALUES (3192.25, 2550500.00);
INSERT INTO `p2_scatter` VALUES (3740.58, 3204200.00);
INSERT INTO `p2_scatter` VALUES (4414.62, 3919700.00);
INSERT INTO `p2_scatter` VALUES (3834.15, 3420800.00);
INSERT INTO `p2_scatter` VALUES (13631.43, 19005700.00);
INSERT INTO `p2_scatter` VALUES (2718.93, 2054800.00);
INSERT INTO `p2_scatter` VALUES (3249.46, 3676800.00);
INSERT INTO `p2_scatter` VALUES (3213.84, 2662100.00);
INSERT INTO `p2_scatter` VALUES (2059.31, 2119100.00);
INSERT INTO `p2_scatter` VALUES (2609.55, 2670300.00);
INSERT INTO `p2_scatter` VALUES (2620.10, 5104100.00);
INSERT INTO `p2_scatter` VALUES (1869.81, 1853100.00);
INSERT INTO `p2_scatter` VALUES (26859.00, 43200000.00);
INSERT INTO `p2_scatter` VALUES (28115.00, 46830000.00);
INSERT INTO `p2_scatter` VALUES (29353.60, 51224000.00);
INSERT INTO `p2_scatter` VALUES (30693.17, 55561683.78);
INSERT INTO `p2_scatter` VALUES (31833.00, 58662000.00);
INSERT INTO `p2_scatter` VALUES (18352.40, 28809000.00);
INSERT INTO `p2_scatter` VALUES (20769.00, 3292.13);
INSERT INTO `p2_scatter` VALUES (22651.00, 3840.89);
INSERT INTO `p2_scatter` VALUES (24497.00, 4235.22);
INSERT INTO `p2_scatter` VALUES (14124.00, 1331.42);
INSERT INTO `p2_scatter` VALUES (6763.40, 5847000.00);
INSERT INTO `p2_scatter` VALUES (7628.40, 7458000.00);
INSERT INTO `p2_scatter` VALUES (11037.80, 12442000.00);
INSERT INTO `p2_scatter` VALUES (10683.55, 12043400.00);
INSERT INTO `p2_scatter` VALUES (12275.40, 14717000.00);
INSERT INTO `p2_scatter` VALUES (6229.34, 6839000.00);
INSERT INTO `p2_scatter` VALUES (4238.00, 446.90);
INSERT INTO `p2_scatter` VALUES (3633.00, 3367000.00);
INSERT INTO `p2_scatter` VALUES (4734.00, 4882000.00);
INSERT INTO `p2_scatter` VALUES (5853.00, 6371000.00);
INSERT INTO `p2_scatter` VALUES (6986.00, 7973000.00);
INSERT INTO `p2_scatter` VALUES (8028.00, 9751000.00);
INSERT INTO `p2_scatter` VALUES (1473.50, 1231000.00);
INSERT INTO `p2_scatter` VALUES (1829.07, 1623800.00);
INSERT INTO `p2_scatter` VALUES (3318.41, 3352770.73);
INSERT INTO `p2_scatter` VALUES (4604.14, 4950300.00);
INSERT INTO `p2_scatter` VALUES (5761.59, 6710000.00);
INSERT INTO `p2_scatter` VALUES (6972.56, 8527000.00);
INSERT INTO `p2_scatter` VALUES (1731.23, 1343700.00);
INSERT INTO `p2_scatter` VALUES (2288.17, 1967000.00);
INSERT INTO `p2_scatter` VALUES (4891.47, 5833400.00);
INSERT INTO `p2_scatter` VALUES (5666.17, 6786600.00);
INSERT INTO `p2_scatter` VALUES (6757.77, 8157200.00);
INSERT INTO `p2_scatter` VALUES (8102.32, 9853000.00);
INSERT INTO `p2_scatter` VALUES (9629.59, 11634100.00);
INSERT INTO `p2_scatter` VALUES (3593.50, 3546100.00);
INSERT INTO `p2_scatter` VALUES (3195.00, 2789000.00);
INSERT INTO `p2_scatter` VALUES (4041.00, 3607100.00);
INSERT INTO `p2_scatter` VALUES (5384.00, 4803200.00);
INSERT INTO `p2_scatter` VALUES (6911.00, 6169300.00);
INSERT INTO `p2_scatter` VALUES (8386.00, 7584600.00);
INSERT INTO `p2_scatter` VALUES (2202.34, 1818900.00);
INSERT INTO `p2_scatter` VALUES (2733.30, 2256300.00);
INSERT INTO `p2_scatter` VALUES (3260.85, 3199600.00);
INSERT INTO `p2_scatter` VALUES (3750.95, 3681800.00);
INSERT INTO `p2_scatter` VALUES (4808.42, 4602200.00);
INSERT INTO `p2_scatter` VALUES (6018.97, 5761400.00);
INSERT INTO `p2_scatter` VALUES (6806.82, 6882600.00);
INSERT INTO `p2_scatter` VALUES (3244.14, 2945400.00);
INSERT INTO `p2_scatter` VALUES (3885.28, 3562400.00);
INSERT INTO `p2_scatter` VALUES (4848.30, 4440800.00);
INSERT INTO `p2_scatter` VALUES (6079.70, 5567900.00);
INSERT INTO `p2_scatter` VALUES (7326.80, 6682100.00);
INSERT INTO `p2_scatter` VALUES (3264.90, 2935000.00);
INSERT INTO `p2_scatter` VALUES (1415.72, 1334300.00);
INSERT INTO `p2_scatter` VALUES (1717.01, 1605700.00);
INSERT INTO `p2_scatter` VALUES (2890.60, 2829900.00);
INSERT INTO `p2_scatter` VALUES (3410.90, 3264700.00);
INSERT INTO `p2_scatter` VALUES (4214.30, 4071300.00);
INSERT INTO `p2_scatter` VALUES (5230.80, 5022800.00);
INSERT INTO `p2_scatter` VALUES (6273.90, 6120100.00);
INSERT INTO `p2_scatter` VALUES (3226.70, 281000.00);
INSERT INTO `p2_scatter` VALUES (5018.50, 5065600.00);
INSERT INTO `p2_scatter` VALUES (6335.10, 6507500.00);
INSERT INTO `p2_scatter` VALUES (7927.60, 8156000.00);
INSERT INTO `p2_scatter` VALUES (9789.40, 10043000.00);
INSERT INTO `p2_scatter` VALUES (11590.60, 11780100.00);
INSERT INTO `p2_scatter` VALUES (2677.55, 2269400.00);
INSERT INTO `p2_scatter` VALUES (3443.79, 2928000.00);
INSERT INTO `p2_scatter` VALUES (3176.00, 2940200.00);
INSERT INTO `p2_scatter` VALUES (4024.00, 3741400.00);
INSERT INTO `p2_scatter` VALUES (5251.00, 4829300.00);
INSERT INTO `p2_scatter` VALUES (6876.00, 6329000.00);
INSERT INTO `p2_scatter` VALUES (8343.00, 7668100.00);
INSERT INTO `p2_scatter` VALUES (3400.00, 3012000.00);
INSERT INTO `p2_scatter` VALUES (4035.80, 3264000.00);
INSERT INTO `p2_scatter` VALUES (5321.60, 4338000.00);
INSERT INTO `p2_scatter` VALUES (6704.20, 5559000.00);
INSERT INTO `p2_scatter` VALUES (8355.50, 7052000.00);
INSERT INTO `p2_scatter` VALUES (9768.20, 8303000.00);
INSERT INTO `p2_scatter` VALUES (2634.30, 2318000.00);
INSERT INTO `p2_scatter` VALUES (5654.48, 4973206.00);
INSERT INTO `p2_scatter` VALUES (6333.02, 5627534.00);
INSERT INTO `p2_scatter` VALUES (7164.10, 6362000.00);
INSERT INTO `p2_scatter` VALUES (8175.60, 7342000.00);
INSERT INTO `p2_scatter` VALUES (9424.40, 8475000.00);
INSERT INTO `p2_scatter` VALUES (5407.00, 5030000.00);
INSERT INTO `p2_scatter` VALUES (6828.11, 9772088.00);
INSERT INTO `p2_scatter` VALUES (7633.83, 11052391.00);
INSERT INTO `p2_scatter` VALUES (8410.00, 12429000.00);
INSERT INTO `p2_scatter` VALUES (9288.07, 14021900.00);
INSERT INTO `p2_scatter` VALUES (10268.25, 16159800.00);
INSERT INTO `p2_scatter` VALUES (3985.20, 6059000.00);
INSERT INTO `p2_scatter` VALUES (3514.36, 2899287.00);
INSERT INTO `p2_scatter` VALUES (3967.71, 3297146.00);
INSERT INTO `p2_scatter` VALUES (4523.20, 3703000.00);
INSERT INTO `p2_scatter` VALUES (5111.20, 4195000.00);
INSERT INTO `p2_scatter` VALUES (5884.80, 4899000.00);
INSERT INTO `p2_scatter` VALUES (3842.50, 2751000.00);
INSERT INTO `p2_scatter` VALUES (2682.21, 2160470.00);
INSERT INTO `p2_scatter` VALUES (3033.57, 2466962.00);
INSERT INTO `p2_scatter` VALUES (3458.30, 2763000.00);
INSERT INTO `p2_scatter` VALUES (3972.00, 3195100.00);
INSERT INTO `p2_scatter` VALUES (4569.04, 3686000.00);
INSERT INTO `p2_scatter` VALUES (3081.27, 2283423.00);
INSERT INTO `p2_scatter` VALUES (3491.08, 2601944.00);
INSERT INTO `p2_scatter` VALUES (3822.40, 2848000.00);
INSERT INTO `p2_scatter` VALUES (4273.40, 3201000.00);
INSERT INTO `p2_scatter` VALUES (4941.40, 3835100.00);
INSERT INTO `p2_scatter` VALUES (2502.70, 2057000.00);
INSERT INTO `p2_scatter` VALUES (3527.83, 3076663.00);
INSERT INTO `p2_scatter` VALUES (4014.67, 3562965.00);
INSERT INTO `p2_scatter` VALUES (4533.50, 4021000.00);
INSERT INTO `p2_scatter` VALUES (4986.90, 4512000.00);
INSERT INTO `p2_scatter` VALUES (5593.90, 5211300.00);
INSERT INTO `p2_scatter` VALUES (1745.90, 1106000.00);
INSERT INTO `p2_scatter` VALUES (2070.04, 1463571.00);
INSERT INTO `p2_scatter` VALUES (2347.43, 1677823.00);
INSERT INTO `p2_scatter` VALUES (2620.70, 1872000.00);
INSERT INTO `p2_scatter` VALUES (2935.00, 2112000.00);
INSERT INTO `p2_scatter` VALUES (3375.25, 2448400.00);
INSERT INTO `p2_scatter` VALUES (1310.00, 1001000.00);
INSERT INTO `p2_scatter` VALUES (2104.94, 1812771.00);
INSERT INTO `p2_scatter` VALUES (2399.64, 2067139.00);
INSERT INTO `p2_scatter` VALUES (2676.00, 2306000.00);
INSERT INTO `p2_scatter` VALUES (2756.00, 2590000.00);
INSERT INTO `p2_scatter` VALUES (3086.72, 3010000.00);
INSERT INTO `p2_scatter` VALUES (2034.20, 2104000.00);
INSERT INTO `p2_scatter` VALUES (1140.41, 777862.00);
INSERT INTO `p2_scatter` VALUES (1309.60, 894000.00);
INSERT INTO `p2_scatter` VALUES (1481.20, 1004000.00);
INSERT INTO `p2_scatter` VALUES (1629.50, 1170700.00);
INSERT INTO `p2_scatter` VALUES (1945.55, 1568031.00);
INSERT INTO `p2_scatter` VALUES (2215.99, 1779808.00);
INSERT INTO `p2_scatter` VALUES (2489.70, 1982000.00);
INSERT INTO `p2_scatter` VALUES (2671.40, 2247067.00);
INSERT INTO `p2_scatter` VALUES (2992.20, 2615600.00);
INSERT INTO `p2_scatter` VALUES (1270.20, 1204000.00);
INSERT INTO `p2_scatter` VALUES (1591.32, 1156298.00);
INSERT INTO `p2_scatter` VALUES (1799.79, 1311890.00);
INSERT INTO `p2_scatter` VALUES (2003.10, 1461000.00);
INSERT INTO `p2_scatter` VALUES (2229.00, 1640000.00);
INSERT INTO `p2_scatter` VALUES (2433.07, 1894000.00);
INSERT INTO `p2_scatter` VALUES (1897.55, 1290357.00);
INSERT INTO `p2_scatter` VALUES (2168.90, 1458951.00);
INSERT INTO `p2_scatter` VALUES (2438.20, 1641000.00);
INSERT INTO `p2_scatter` VALUES (2836.62, 1930800.00);
INSERT INTO `p2_scatter` VALUES (3231.17, 2258100.00);
INSERT INTO `p2_scatter` VALUES (1849.30, 1302000.00);
INSERT INTO `p2_scatter` VALUES (1993.08, 1621898.00);
INSERT INTO `p2_scatter` VALUES (2262.15, 1880787.00);
INSERT INTO `p2_scatter` VALUES (2624.60, 2132000.00);
INSERT INTO `p2_scatter` VALUES (3045.05, 2523700.00);
INSERT INTO `p2_scatter` VALUES (3594.90, 2918100.00);
INSERT INTO `p2_scatter` VALUES (2342.40, 1912000.00);
INSERT INTO `p2_scatter` VALUES (1823.97, 1435854.00);
INSERT INTO `p2_scatter` VALUES (2064.74, 1658815.00);
INSERT INTO `p2_scatter` VALUES (2245.00, 1793000.00);
INSERT INTO `p2_scatter` VALUES (2450.00, 2033000.00);
INSERT INTO `p2_scatter` VALUES (2851.00, 2445700.00);
INSERT INTO `p2_scatter` VALUES (1361.53, 4253100.00);
INSERT INTO `p2_scatter` VALUES (1486.32, 4789900.00);
INSERT INTO `p2_scatter` VALUES (1649.54, 5741300.00);
INSERT INTO `p2_scatter` VALUES (1792.94, 6500300.00);
INSERT INTO `p2_scatter` VALUES (2152.78, 6770200.00);
INSERT INTO `p2_scatter` VALUES (1294.08, 2655500.00);
INSERT INTO `p2_scatter` VALUES (1158.32, 2231100.00);
INSERT INTO `p2_scatter` VALUES (1277.00, 1980500.00);
INSERT INTO `p2_scatter` VALUES (1258.66, 1954000.00);
INSERT INTO `p2_scatter` VALUES (1037.10, 3003800.00);
INSERT INTO `p2_scatter` VALUES (1225.11, 3764400.00);
INSERT INTO `p2_scatter` VALUES (1412.25, 4594400.00);
INSERT INTO `p2_scatter` VALUES (2273.13, 5838900.00);
INSERT INTO `p2_scatter` VALUES (1580.84, 3205900.00);
INSERT INTO `p2_scatter` VALUES (1412.18, 4618900.00);
INSERT INTO `p2_scatter` VALUES (1621.23, 5640700.00);
INSERT INTO `p2_scatter` VALUES (1915.58, 7322200.00);
INSERT INTO `p2_scatter` VALUES (2236.62, 8869300.00);
INSERT INTO `p2_scatter` VALUES (3194.87, 9358000.00);
INSERT INTO `p2_scatter` VALUES (1820.36, 4087400.00);
INSERT INTO `p2_scatter` VALUES (1036.16, 3224100.00);
INSERT INTO `p2_scatter` VALUES (1209.25, 3984400.00);
INSERT INTO `p2_scatter` VALUES (1427.63, 5022100.00);
INSERT INTO `p2_scatter` VALUES (1596.12, 5770200.00);
INSERT INTO `p2_scatter` VALUES (2239.54, 6201700.00);
INSERT INTO `p2_scatter` VALUES (1185.62, 2346100.00);
INSERT INTO `p2_scatter` VALUES (1132.45, 2905500.00);
INSERT INTO `p2_scatter` VALUES (1320.31, 3437200.00);
INSERT INTO `p2_scatter` VALUES (1983.01, 4186200.00);
INSERT INTO `p2_scatter` VALUES (1383.92, 2661300.00);
INSERT INTO `p2_scatter` VALUES (5682.99, 10231800.00);
INSERT INTO `p2_scatter` VALUES (6655.22, 13187400.00);
INSERT INTO `p2_scatter` VALUES (7781.30, 15948000.00);
INSERT INTO `p2_scatter` VALUES (8942.80, 18837000.00);
INSERT INTO `p2_scatter` VALUES (10115.00, 21722400.00);
INSERT INTO `p2_scatter` VALUES (3798.12, 5334000.00);
INSERT INTO `p2_scatter` VALUES (4465.43, 6753900.00);
INSERT INTO `p2_scatter` VALUES (5070.80, 7982000.00);
INSERT INTO `p2_scatter` VALUES (5932.90, 10010100.00);
INSERT INTO `p2_scatter` VALUES (7345.00, 11844200.00);
INSERT INTO `p2_scatter` VALUES (3730.00, 5471600.00);
INSERT INTO `p2_scatter` VALUES (1009.85, 1508800.00);
INSERT INTO `p2_scatter` VALUES (1213.10, 1911000.00);
INSERT INTO `p2_scatter` VALUES (1450.80, 2484300.00);
INSERT INTO `p2_scatter` VALUES (1727.00, 3081500.00);
INSERT INTO `p2_scatter` VALUES (1004.00, 668000.00);
INSERT INTO `p2_scatter` VALUES (1063.90, 1570000.00);
INSERT INTO `p2_scatter` VALUES (1191.70, 1893100.00);
INSERT INTO `p2_scatter` VALUES (1242.00, 1973700.00);
INSERT INTO `p2_scatter` VALUES (1078.00, 1791200.00);
INSERT INTO `p2_scatter` VALUES (1606.53, 1564600.00);
INSERT INTO `p2_scatter` VALUES (1852.53, 1958100.00);
INSERT INTO `p2_scatter` VALUES (2138.29, 2509700.00);
INSERT INTO `p2_scatter` VALUES (2460.65, 3124300.00);
INSERT INTO `p2_scatter` VALUES (2855.70, 3730000.00);
INSERT INTO `p2_scatter` VALUES (1161.37, 446900.00);
INSERT INTO `p2_scatter` VALUES (1375.17, 550700.00);
INSERT INTO `p2_scatter` VALUES (1767.50, 727000.00);

SET FOREIGN_KEY_CHECKS = 1;
