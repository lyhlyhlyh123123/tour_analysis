package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{col, sum}
import org.apache.spark.sql.types.{DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

object foreignerAbroadDws {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("foreignerAbroad_dws")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("header", false)
      .csv("/TourAnalysis/2-DWD/tour_people/foreigner_abroad/part-00000-155ed246-982e-4cb6-92a7-ea89a72279ce-c000.csv")

    val table = dataFrame.select(
        col("_c0").cast(DoubleType).as("foreigner"),
        col("_c1").cast(DoubleType).as("abroad") // 直接使用默认类型，假设 _c1 已经是数字类型
      ).filter(col("foreigner").isNotNull &&
      col("foreigner") =!= 0.0f &&
      col("abroad").isNotNull &&
      col("abroad") =!= 0.0f)
      .filter(col("foreigner") > 30) // 筛选入境旅游者人数大于30的数据



    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/foreigner_abroad")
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
