package tour.analysis.spark.ads.TourRatingsAndStar

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{avg, col, lit, max, percentile_approx, round}
import org.apache.spark.sql.{SaveMode, SparkSession, functions}

object StarLocatAds {
  def main(array: Array[String]): Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("example_dwd")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("header", true)
      .csv("/TourAnalysis/3-DWS/star_locat/")

    //  dataFrame.printSchema()

    //  处理

    val table = dataFrame
      .groupBy("star")
      .agg(
        round(functions.min("score"), 2).cast("decimal(10,2)").as("star_min"),
        round(percentile_approx(col("score"), lit(0.75), lit(100)), 2).cast("decimal(10,2)").as("star_Q3"),
        round(percentile_approx(col("score"), lit(0.5), lit(100)), 2).cast("decimal(10,2)").as("star_median"),
        round(percentile_approx(col("score"), lit(0.25), lit(100)), 2).cast("decimal(10,2)").as("star_Q1"),
        round(max("score"), 2).cast("decimal(10,2)").as("star_max")
      )
//      .withColumnRenamed("sum(star)", "sum_star")
//      .orderBy(col("sum_star").desc)

    //        table.foreach(println)

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/p3_box")
    if (fs.exists(outPutPath)) {
      fs.delete(outPutPath, true)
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