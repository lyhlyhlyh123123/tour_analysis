package tour.analysis.spark.dwd.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, StringType}

object provinceNumDwd {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("provinceNum_dwd")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("firstRowAsOptions",true)
      .csv("/TourAnalysis/1-ODS/TourView/tour_view.csv")

    //  处理
    // 选择_c3和_c7列并进行类型转换
    val table = dataFrame.select(
      col("_c1").cast(StringType).as("province"),
      col("_c4").cast(DoubleType).as("score")
    ).filter(col("province").isNotNull &&
      col("score").isNotNull)




    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_people/province_num")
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
