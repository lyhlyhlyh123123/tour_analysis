package tour.analysis.spark.dws.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object regionDataDws {
  def main(array: Array[String]):Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("region_data_dws")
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
    val selectTable = "SELECT \n  CASE \n    WHEN province IN ('黑龙江省', '辽宁省', '吉林省') THEN 'northeast'\n    WHEN province IN ('安徽省', '江西省', '河南省', '湖北省', '湖南省', '山西省') THEN 'central'\n    WHEN province IN ('江苏省', '上海市', '浙江省', '福建省', '山东省', '广东省', '海南省', '北京', '天津', '河北省') THEN 'east'\n    WHEN province IN ('陕西省', '甘肃省', '西藏', '广西', '重庆市', '四川省', '贵州省', '云南省', '内蒙古', '宁夏', '新疆', '青海省') THEN 'west'\n  END AS region_group,\n  SUM(`number_of_inbound`) AS arrivals,\n  SUM(`number_of_inbound_foreign`) AS foreigners,\n  SUM(`number_of_domestic`) AS domestic_trips,\n  SUM(`international_tour_foreign_income`) AS international_income,\n  SUM(`income_of_domestic`) AS domestic_income\nFROM \n  regiondata_dwd\nGROUP BY \n  CASE \n    WHEN province IN ('黑龙江省', '辽宁省', '吉林省') THEN 'northeast'\n    WHEN province IN ('安徽省', '江西省', '河南省', '湖北省', '湖南省', '山西省') THEN 'central'\n    WHEN province IN ('江苏省', '上海市', '浙江省', '福建省', '山东省', '广东省', '海南省', '北京', '天津', '河北省') THEN 'east'\n    WHEN province IN ('陕西省', '甘肃省', '西藏', '广西', '重庆市', '四川省', '贵州省', '云南省', '内蒙古', '宁夏', '新疆', '青海省') THEN 'west'\n  END;"
    sparkSession.sql(useDB)
    val dataFrame = sparkSession.sql(selectTable)


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_people/region_data")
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
    val delTable = "drop table if exists tour.regionData_dws"
    sparkSession.sql(delTable)

    dataFrame
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.regionData_dws")

    sparkSession.close()
  }
}
