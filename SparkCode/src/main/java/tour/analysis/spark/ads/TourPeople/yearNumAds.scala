package tour.analysis.spark.ads.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.DoubleType
import org.apache.spark.sql.{SaveMode, SparkSession}

object yearNumAds {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("yearNum_ads")
      .config(conf)
      .getOrCreate()

    import sparkSession.implicits._

    val dataFrame = sparkSession.read
      .option("header",true)
      .csv("/TourAnalysis/3-DWS/tour_people/year_num/part-00000-9c22c8ce-9d67-461c-b2bb-7fa3f999269f-c000.csv")

    //        dataFrame.show(5, truncate = false)

    val table = dataFrame
      .withColumnRenamed("sum(_c1)", "num")
      .withColumn("num", col("num").cast(DoubleType))

      // 升序
      .orderBy($"year".asc)

    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/tour_people/p4_line")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    val outPutPathStr = outPutPath.toString
    table.write
      .option("header", "true") // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)
    sparkSession.stop()
  }
}
