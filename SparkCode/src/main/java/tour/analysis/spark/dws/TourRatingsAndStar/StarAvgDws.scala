package tour.analysis.spark.dws.TourRatingsAndStar

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{col, lit, substring}
import org.apache.spark.sql.types.{DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession, functions}

object StarAvgDws {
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
      .csv("/TourAnalysis/2-DWD/tour_view_clear/")

    //  dataFrame.printSchema()

    //  处理
    val table = dataFrame.select(
      functions.concat(substring(col("star"), 1, 1),lit("A")).cast(StringType).as("star"),
      col("score").cast(DoubleType).as("score"),
      col("price").cast(DoubleType).as("price"),
      col("sales").cast(DoubleType).as("sale"),
    )
//      .withColumnRenamed("sum(star)", "sum_star")
//      .orderBy(col("sum_star").desc)
    //        table.foreach(println)

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/star_avg")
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