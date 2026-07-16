use tour;

select *
from peopleIncome_dwd
where number_of_domestic > 1000
  and income_of_domestic > 0;

select number_of_domestic num, income_of_domestic income
from peopleincome_dws
where number_of_domestic > 1000
  and income_of_domestic > 0;

select *
from peopleincome_dws;

select *
from p2_line;
select *
from p2_bar;
select *
from p2_box;
select *
from p2_scatter;
select *
from specialzone_dwd;

select
    province,
    sum(arrivals) arrivals,
    sum(foreigner) foreigner,
    sum(num) num,
    sum(abroad) abroad,
    sum(domestic) domestic
from specialzone_dwd
group by province;



SELECT
    region,
    avg(arrivals) AS total_arrivals,
    avg(foreigner) AS total_foreigner,
    avg(num) AS total_num,
    avg(abroad) AS total_abroad,
    avg(domestic) AS total_domestic
FROM
    (
        SELECT
            province,
            arrivals,
            foreigner,
            num,
            abroad,
            domestic,
            CASE
                WHEN province IN ("黑龙江省", "辽宁省", "吉林省") THEN '东北地区'
                WHEN province IN ("安徽省", "江西省", "河南省", "湖北省", "湖南省", "山西省") THEN '中部地区'
                WHEN province IN ("陕西省", "甘肃省", "西藏", "广西", "重庆市", "四川省", "贵州省", "云南省", "内蒙古", "宁夏", "新疆", "青海省") THEN '西部地区'
                WHEN province IN ("江苏省", "上海市", "浙江省", "福建省", "山东省", "广东省", "海南省", "北京", "天津", "河北省") THEN '东部地区'
                ELSE '其他地区'
                END AS region
        FROM
            specialzone_dws
    ) t
GROUP BY
    region;

SELECT
    region,
    sum(arrivals) AS total_arrivals,
    sum(foreigner) AS total_foreigner,
    sum(num) AS total_num,
    sum(abroad) AS total_abroad,
    sum(domestic) AS total_domestic
FROM
    (
        SELECT
            province,
            arrivals,
            foreigner,
            num,
            abroad,
            domestic,
            CASE
                WHEN province IN ("黑龙江省", "辽宁省", "吉林省") THEN '东北地区'
                WHEN province IN ("安徽省", "江西省", "河南省", "湖北省", "湖南省", "山西省") THEN '中部地区'
                WHEN province IN ("陕西省", "甘肃省", "西藏", "广西", "重庆市", "四川省", "贵州省", "云南省", "内蒙古", "宁夏", "新疆", "青海省") THEN '西部地区'
                WHEN province IN ("江苏省", "上海市", "浙江省", "福建省", "山东省", "广东省", "海南省", "北京", "天津", "河北省") THEN '东部地区'
                ELSE '其他地区'
                END AS region
        FROM
            specialzone_dws
    ) t
GROUP BY
    region;

select * from p2_radar;


