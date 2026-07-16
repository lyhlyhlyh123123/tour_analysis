package tour.analysis.spark.ads.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object regionMarkAds {
  def main(array: Array[String]):Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("region_mark_ads")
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
    val selectTable = "SELECT region,avg_score as mark,avg_price as price,avg_sale as sale\nFROM regionmark_dws\nWHERE region IN ('northeast', 'central', 'east', 'west');"
    sparkSession.sql(useDB)
    val dataFrame = sparkSession.sql(selectTable)


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/5-ADS/tour_view/p1_radar")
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
    val delTable = "drop table if exists tour.p1_radar"
    sparkSession.sql(delTable)

    dataFrame
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.p1_radar")

    sparkSession.close()
  }
}
