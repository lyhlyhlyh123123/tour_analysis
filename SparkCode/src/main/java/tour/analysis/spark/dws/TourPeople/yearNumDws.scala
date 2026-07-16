package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{col, sum}
import org.apache.spark.sql.types.{DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

object yearNumDws {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("yearNum_dws")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("header", false)
      .csv("/TourAnalysis/2-DWD/tour_people/year_num/part-00000-0d7d3ea6-a21a-4199-a3b9-a90fc2682101-c000.csv")

    val table = dataFrame.select(
        col("_c0").cast(StringType).as("year"),
        col("_c1").cast(DoubleType) // 直接使用默认类型，假设 _c1 已经是数字类型
      ).groupBy("year")
      .agg(sum("_c1"))
      .filter(col("year") =!= "year") // 这个过滤条件可能需要调整，假设你想过滤掉 "year" 这个字符串


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/year_num")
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
