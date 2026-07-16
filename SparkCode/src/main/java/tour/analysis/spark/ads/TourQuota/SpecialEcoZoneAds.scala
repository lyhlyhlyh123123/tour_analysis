package tour.analysis.spark.ads.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.types.DoubleType
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/16 21:28
 */
object SpecialEcoZoneAds {
    def main(array: Array[String]):Unit = {
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("SpecialEcoZoneAds")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 从Hive获取数据
        // 将DataFrame保存为Table到Hive
        val selectTable = s"select * from ${DbConstant.TABLE_P2_RADAR_DWT}"
        val dataFrame = sparkSession.sql(selectTable)

        val table = dataFrame.select(
            col("region"),
            col("total_arrivals").cast(DoubleType).as("arrivals"),
            col("total_foreigner").cast(DoubleType).as("foreigner"),
            col("total_num").cast(DoubleType).as("num"),
            col("total_abroad").cast(DoubleType).as("abroad"),
            col("total_domestic").cast(DoubleType).as("domestic")
        )

        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_quota/p2_radar")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", value = true) // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_RADAR)

        sparkSession.close()
    }
}
