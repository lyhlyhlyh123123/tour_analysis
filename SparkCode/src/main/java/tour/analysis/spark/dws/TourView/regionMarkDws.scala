package tour.analysis.spark.dws.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object regionMarkDws {
  def main(array: Array[String]):Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("region_mark_dws")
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
    val selectTable = "SELECT \n  CASE \n    WHEN province IN ('黑龙江', '辽宁', '吉林') THEN 'northeast'\n    WHEN province IN ('安徽', '江西', '河南', '湖北', '湖南', '山西') THEN 'central'\n    WHEN province IN ('陕西', '甘肃', '西藏', '广西', '重庆', '四川', '贵州', '云南', '内蒙古', '宁夏', '新疆', '青海') THEN 'east'\n    WHEN province IN ('江苏', '上海', '浙江', '福建', '山东', '广东', '海南', '北京', '天津', '河北') THEN 'west'\n    ELSE 'other' -- 这里将不在指定分组的省份归为'other'，不会参与平均值计算\n  END AS region,\n  AVG(CASE WHEN score > 0 THEN score ELSE NULL END) AS avg_score,\n  AVG(CASE WHEN price > 0 THEN price ELSE NULL END) AS avg_price,\n  AVG(CASE WHEN sale > 0 THEN sale ELSE NULL END) AS avg_sale\nFROM \n  regionmark_dwd\nGROUP BY \n  CASE \n    WHEN province IN ('黑龙江', '辽宁', '吉林') THEN 'northeast'\n    WHEN province IN ('安徽', '江西', '河南', '湖北', '湖南', '山西') THEN 'central'\n    WHEN province IN ('陕西', '甘肃', '西藏', '广西', '重庆', '四川', '贵州', '云南', '内蒙古', '宁夏', '新疆', '青海') THEN 'east'\n    WHEN province IN ('江苏', '上海', '浙江', '福建', '山东', '广东', '海南', '北京', '天津', '河北') THEN 'west'\n    ELSE 'other'\n  END;"
    sparkSession.sql(useDB)
    val dataFrame = sparkSession.sql(selectTable)


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/3-DWS/tour_view/region_mark")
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
    val delTable = "drop table if exists tour.regionMark_dws"
    sparkSession.sql(delTable)

    dataFrame
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.regionMark_dws")

    sparkSession.close()
  }
}
