package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.{col, sum,count}
import org.apache.spark.sql.types.{DoubleType, StringType}

object provinceNumDws {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("provinceNum_dws")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("header", false)
      .csv("/TourAnalysis/2-DWD/tour_people/province_num/part-00000-c2da08d3-65ca-470b-a349-b84d5a31ec6b-c000.csv")

    val table = dataFrame.select(
        col("_c0").cast(StringType).as("province"),
        col("_c1").cast(DoubleType).as("score") // 直接使用默认类型，假设 _c1 已经是数字类型
      )
      .filter(col("score") > 3.5)
      .groupBy("province")
      // 统计个数
      .agg(count("*").as("num"))

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/province_num")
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
