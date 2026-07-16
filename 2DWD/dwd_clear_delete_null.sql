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











--DWD

drop function if exists clear_data_delete_null;
create function clear_data_delete_null
    as 'tour.analysis.dwd.DeleNull' using jar 'hdfs://spark01:8020//TourAnalysis/jars/HiveOnSpark-1.0.6.jar';

select clear_data_delete_null('黑龙江省','哈尔滨市',230100,2000,'nuol',2,4442,0,0,0) ;
select clear_data_delete_null('黑龙江省','哈尔滨市',230100,2000,'null',null,4442,0,0,0) ;
create external table dwd_clear_tour_quoto(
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
LOCATION '/TourAnalysis/1-ODS/dwd_clear_tour_quoto';

insert overwrite table dwd_clear_tour_quoto
select     province,
    region,
    city_code,
    year ,
    inbound_tourists ,
    foreign_tourists ,
    international_revenue,
    domestic_tourists ,
    domestic_revenue ,
    star_hotels
from tour_quota
where clear_data_delete_null(province,
    region,
    city_code,
    year ,
    inbound_tourists ,
    foreign_tourists ,
    international_revenue,
    domestic_tourists ,
    domestic_revenue ,
    star_hotels) is not null ;

select * from dwd_clear_tour_quoto;


-- select *
-- from tour_quota
-- where clear_data_delete_null(province,
--     region,
--     city_code,
--     year ,
--     inbound_tourists ,
--     foreign_tourists ,
--     international_revenue,
--     domestic_tourists ,
--     domestic_revenue ,
--     star_hotels) is not null ;
