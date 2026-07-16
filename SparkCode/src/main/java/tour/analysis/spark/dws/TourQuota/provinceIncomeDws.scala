package tour.analysis.spark.dws.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.functions.{col, sum}
import org.apache.spark.sql.types.{FloatType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/15 15:15
 */
object provinceIncomeDws {
    def main(array: Array[String]):Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("provinceIncomeDws")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        val selectTable = s"select * from ${DbConstant.TABLE_P2_BOX_DWD}"
        val dataFrame = sparkSession.sql(selectTable)

        // 按省份分组得到收入
        val table = dataFrame.select(
                col("province").cast(StringType),
                col("income").cast(FloatType)
            ).groupBy("province")
            .agg(
                sum("income").as("income")
            )


        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_quota/province_income")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_BOX_DWS)
        sparkSession.stop()
    }
}
