package tour.analysis.spark.dws.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/16 14:10
 */
object peopleIncomeDws {
    def main(array: Array[String]):Unit = {
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("peopleIncomeDws")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._


        // 从Hive获取数据
        // 将DataFrame保存为Table到Hive
        val selectTable = s"select * from ${DbConstant.TABLE_P2_SCATTER_DWD} where number_of_domestic>1000"
        val dataFrame = sparkSession.sql(selectTable)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_quota/people_income")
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
            .saveAsTable(DbConstant.TABLE_P2_SCATTER_DWS)

        sparkSession.close()
    }
}
