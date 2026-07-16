package tour.analysis.spark.dwd.TourRatingsAndStar

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.expressions.UserDefinedFunction
import org.apache.spark.sql.functions.{col, udf}
import org.apache.spark.sql.types.{DoubleType, FloatType, StringType, StructField, StructType}
import org.apache.spark.sql.{Encoders, SaveMode, SparkSession}

import javax.print.DocFlavor.STRING

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.expressions.UserDefinedFunction
import org.apache.spark.sql.functions.{col, udf}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}
import org.apache.spark.sql.{Encoders, SaveMode, SparkSession}

import javax.print.DocFlavor.STRING

object TourEvaluateClear {
  def main(array: Array[String]): Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("example_dwd")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    import sparkSession.implicits._
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .csv("/TourAnalysis/1-ODS/tour_evaluate/2023A_scenic_data.csv")

    //  dataFrame.printSchema()

    //  处理
    val table = dataFrame.select(
      col("_c1").cast(StringType).as("star")
    ).filter(col("star")==="1A"||col("star")==="2A"||col("star")==="3A"||col("star")==="4A"||col("star")==="5A")

    //        table.foreach(println)

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_evaluate_clear/")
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