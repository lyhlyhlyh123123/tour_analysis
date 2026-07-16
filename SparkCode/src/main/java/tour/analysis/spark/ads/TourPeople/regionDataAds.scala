package tour.analysis.spark.ads.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object regionDataAds {
  def main(array: Array[String]):Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("region_data_ads")
      .master("local")
      .config("spark.sql.shuffle.partitions", "4")
      .enableHiveSupport()//开启hive语法的支持
      .getOrCreate()
    val sc: SparkContext = sparkSession.sparkContext
    sc.setLogLevel("WARN")

    import sparkSession.implicits._
    import org.apache.spark.sql.functions._


    // 从Hive获取数据
    // 将DataFrame保存为Table到Hive
    val useDB = "use tour"
    val selectTable = "SELECT    region_group AS region,  arrivals AS arrivals,  foreigners AS foreigner,  domestic_trips AS num,   international_income AS abroad,  domestic_income AS domestic FROM     regiondata_dws;"
    sparkSession.sql(useDB)
    val dataFrame = sparkSession.sql(selectTable)


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/tour_people/p4_bar")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    dataFrame.write
      .option("header", value = true) // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)

    // 将DataFrame保存为Table到Hive
    val delTable = "drop table if exists tour.p4_bar"
    sparkSession.sql(delTable)

    dataFrame
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.p4_bar")

    sparkSession.close()
  }
}
