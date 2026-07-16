package tour.analysis.spark.dwt.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/16 20:47
 */
object SpecialEcoZoneDwt {
    def main(array: Array[String]):Unit = {
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("SpecialEcoZoneDwt")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 从Hive获取数据
        // 将DataFrame保存为Table到Hive
        val selectTable = s"""SELECT
                            |    region,
                            |    avg(arrivals) AS total_arrivals,
                            |    avg(foreigner) AS total_foreigner,
                            |    avg(num) AS total_num,
                            |    avg(abroad) AS total_abroad,
                            |    avg(domestic) AS total_domestic
                            |FROM
                            |    (
                            |        SELECT
                            |            province,
                            |            arrivals,
                            |            foreigner,
                            |            num,
                            |            abroad,
                            |            domestic,
                            |            CASE
                            |                WHEN province IN ("黑龙江省", "辽宁省", "吉林省") THEN '东北地区'
                            |                WHEN province IN ("安徽省", "江西省", "河南省", "湖北省", "湖南省", "山西省") THEN '中部地区'
                            |                WHEN province IN ("陕西省", "甘肃省", "西藏", "广西", "重庆市", "四川省", "贵州省", "云南省", "内蒙古", "宁夏", "新疆", "青海省") THEN '西部地区'
                            |                WHEN province IN ("江苏省", "上海市", "浙江省", "福建省", "山东省", "广东省", "海南省", "北京", "天津", "河北省") THEN '东部地区'
                            |                ELSE '其他地区'
                            |            END AS region
                            |        FROM
                            |            ${DbConstant.TABLE_P2_RADAR_DWS}
                            |    ) t
                            |GROUP BY
                            |    region;""".stripMargin
        val dataFrame = sparkSession.sql(selectTable)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/4-DWT/tour_quota/special_zone")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        dataFrame.write
            .option("header", value = true) // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        dataFrame
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_RADAR_DWT)

        sparkSession.close()
    }
}
