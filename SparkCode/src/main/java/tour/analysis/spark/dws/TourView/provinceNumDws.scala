package tour.analysis.spark.dws.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.StringType
import org.apache.spark.sql.{SaveMode, SparkSession, functions}


object provinceNumDws {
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
      .option("header", true)
      .csv("/TourAnalysis/2-DWD/province_num2/")

    //  dataFrame.printSchema()

    //  处理
    val table = dataFrame.select(
      col("province").as("province")
    ).filter(
      col("province") =!= "所属省份"


    )
//      .withColumnRenamed("sum(star)", "sum_star")
//      .orderBy(col("sum_star").desc)
    //        table.foreach(println)

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/province_num2")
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