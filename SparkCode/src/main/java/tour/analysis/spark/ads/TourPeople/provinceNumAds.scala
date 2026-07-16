package tour.analysis.spark.ads.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.parquet.format.IntType
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{IntegerType, StringType}

object provinceNumAds {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("foreignerAbroad_ads")
      .config(conf)
      .getOrCreate()

    import sparkSession.implicits._

    val dataFrame = sparkSession.read
      .option("header",true)
      .csv("/TourAnalysis/3-DWS/tour_people/province_num/part-00000-548929db-ce05-4671-8752-e006504eb2c4-c000.csv")

    //        dataFrame.show(5, truncate = false)

    val table = dataFrame
      .withColumnRenamed("province", "province")
      .withColumnRenamed("num", "num")
      .withColumn("province", col("province").cast(StringType))
      .withColumn("num",col("num").cast(IntegerType))
    // 升序


    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/tour_people/p4_wordcloud")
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
