package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.{col, sum}
import org.apache.spark.sql.types.{DoubleType, StringType}

object totalQuotaDws {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("totalQuota_dws")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("header", false)
      .csv("/TourAnalysis/2-DWD/tour_people/totalquota/part-00000-fea5aa9b-62c3-429a-8ed3-83e53c315fe6-c000.csv")

    val table = dataFrame.select(
        col("_c0").cast(DoubleType),
        col("_c1").cast(DoubleType),
        col("_c2").cast(DoubleType),
        col("_c3").cast(DoubleType),
        col("_c4").cast(DoubleType)
      )
      .groupBy()
      .agg(
        sum(col("_c0")).as("arrivals"),
        sum(col("_c1")).as("foreigner"),
        sum(col("_c2")*7).as("foreign_income"),
        sum(col("_c3")).as("num"),
        sum(col("_c4")).as("domestic_income")
      )



    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/totalquota")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    table.write
      .option("header", "true") // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)

    sparkSession.stop()
  }
}
