create database tour_analysis;
use tour_analysis;

-- 创建旅游指标表
drop table if exists tour_quota;
CREATE EXTERNAL TABLE tour_quota (
    province STRING COMMENT '省份',
    region STRING COMMENT '地区',
    city_code STRING COMMENT '地级市行政区划代码',
    year INT COMMENT '年份',
    inbound_tourists FLOAT COMMENT '接待入境旅游者人数（万人次）',
    foreign_tourists FLOAT COMMENT '外国人入境旅游者人数（万人次）',
    international_revenue FLOAT COMMENT '国际旅游外汇收入（万美元）',
    domestic_tourists FLOAT COMMENT '国内旅游人数（万人次）',
    domestic_revenue float COMMENT '国内旅游收入（万元）',
    star_hotels float COMMENT '星级饭店数（个）'
) COMMENT '旅游指标表'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
LOCATION '/TourAnalysis/1-ODS/tour_quota';

select *from tour_quota;


