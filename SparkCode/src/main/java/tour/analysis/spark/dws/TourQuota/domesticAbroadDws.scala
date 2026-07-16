package tour.analysis.spark.dws.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

object domesticAbroadDws {
    def main(array: Array[String]): Unit = {
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("domesticAbroadDws")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 获取dataFrame
        val selectTable = s"select * from ${DbConstant.TABLE_P2_BAR2_DWD}"
        val dataFrame = sparkSession.sql(selectTable)

        val table = dataFrame
            .groupBy("province")
            .agg(
                sum("domestic").as("domestic"),
                sum("abroad").as("abroad")
            )
            .filter(col("province") =!= "某个省份") // 替换为正确的省份名称

        table.show()
        // 设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_quota/domestic_abroad")
        if (fs.exists(outPutPath)) {
            fs.delete(outPutPath, true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        // 将DataFrame保存为Table到Hive
        val delTable = s"drop table if exists ${DbConstant.TABLE_P2_BAR2_DWS}"
        sparkSession.sql(delTable)

        table.write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_BAR2_DWS)

        sparkSession.stop()
    }
}
