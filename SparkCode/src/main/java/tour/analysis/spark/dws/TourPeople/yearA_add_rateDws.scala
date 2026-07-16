package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object yearA_add_rateDws {
  def main(array: Array[String]):Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("year_a_add_rate_dws")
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
    val selectTable = "SELECT   year,  SUM(number_of_domestic) AS total_domestic,   SUM(number_of_inbound) AS total_inbound FROM yeara_add_rate_dwd WHERE  year BETWEEN 2010 AND 2020 GROUP BY  year ORDER BY  year;"
    sparkSession.sql(useDB)
    val dataFrame = sparkSession.sql(selectTable)


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/year_a_add_rate")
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
    val delTable = "drop table if exists tour.yearA_add_rate_dws"
    sparkSession.sql(delTable)

    dataFrame
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.yearA_add_rate_dws")

    sparkSession.close()
  }
}
