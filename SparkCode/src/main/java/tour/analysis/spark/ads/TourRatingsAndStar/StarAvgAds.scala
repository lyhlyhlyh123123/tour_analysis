package tour.analysis.spark.ads.TourRatingsAndStar

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{avg, round}
import org.apache.spark.sql.{SaveMode, SparkSession}

object StarAvgAds {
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
      .csv("/TourAnalysis/3-DWS/star_avg/")

    //  dataFrame.printSchema()

    //  处理
    val table = dataFrame
      .groupBy("star")
      .agg(
        round(avg("score"), 2).cast("decimal(10,2)").as("avg_score"),
        round(avg("price"), 2).cast("decimal(10,2)").as("avg_price"),
        round(avg("sale"), 2).cast("decimal(10,2)").as("avg_sale")
      )
//      .withColumnRenamed("sum(star)", "sum_star")
//      .orderBy(col("sum_star").desc)
    //        table.foreach(println)

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/p3_radar")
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