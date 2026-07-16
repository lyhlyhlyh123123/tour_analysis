package tour.analysis.spark.ads.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.DoubleType

object totalQuotaAds {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("totalQuota_ads")
      .config(conf)
      .getOrCreate()

    import sparkSession.implicits._

    val dataFrame = sparkSession.read
      .option("header",true)
      .csv("/TourAnalysis/3-DWS/tour_people/totalquota/part-00000-7065df3e-2287-4729-9a66-37f55d0a3e62-c000.csv")

    //        dataFrame.show(5, truncate = false)

    // 将dataFrame中的foreign_income和domestic_income列相加,命名为income
    val table = dataFrame
      .withColumn("arrivals", col("arrivals").cast(DoubleType))
      .withColumn("foreigner", col("foreigner").cast(DoubleType))
      .withColumn("num", col("num").cast(DoubleType))
      .withColumn("income", col("foreign_income") + col("domestic_income"))
      .select("arrivals", "foreigner", "num", "income")





    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/tour_people/p4_sum")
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
