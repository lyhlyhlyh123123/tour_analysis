package tour.analysis.spark.ads.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, FloatType, StringType, StructField, StructType}
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/15 16:06
 */
object provinceIncomeAds {
    def main(array: Array[String]):Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("provinceIncomeAds")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        val selectTable = s"select * from ${DbConstant.TABLE_P2_BOX_DWS}"
        val dataFrame = sparkSession.sql(selectTable)

        val table = dataFrame
            .filter(col("province")=!="province")
            .orderBy(col("income").desc)

        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_quota/p2_box")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        table.write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_BOX)

        sparkSession.stop()
    }
}
