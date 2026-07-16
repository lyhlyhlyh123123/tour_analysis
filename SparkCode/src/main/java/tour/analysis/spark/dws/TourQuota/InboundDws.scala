package tour.analysis.spark.dws.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{FloatType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/15 20:12
 */
object InboundDws {
    def main(array: Array[String]):Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("InboundDwd")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 获取dataFrame
        val selectTable = s"select *from ${DbConstant.TABLE_P2_BAR_DWD}"
        val dataFrame = sparkSession.sql(selectTable)

        val table = dataFrame
            .groupBy("province")
            .agg(
                sum(col("inbound_number")).as("num")
            )
            .filter(col("province") =!= "province")

        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_quota/inbound_number")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)
        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_BAR_DWS)
        sparkSession.stop()
    }
}
