package tour.analysis.spark.dwd.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, IntegerType, StringType, StructField, StructType}

object regionMarkDwd {
  def main(array: Array[String]): Unit={
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("region_mark_dwd")
      .master("local")
      .config("spark.sql.shuffle.partitions", "4")
      .enableHiveSupport()//开启hive语法的支持
      .getOrCreate()
    val sc: SparkContext = sparkSession.sparkContext
    sc.setLogLevel("WARN")

    import sparkSession.implicits._
    import org.apache.spark.sql.functions._

    val schema = StructType(Array(
      StructField("id", StringType, nullable = true),
      StructField("province", StringType, nullable = true),
      StructField("scenic_spot", StringType, nullable = true),
      StructField("star", StringType, nullable = true),
      StructField("score", DoubleType, nullable = true),
      StructField("price", DoubleType, nullable = true),
      StructField("sale", IntegerType, nullable = true)
    ))

    // 从HDFS获取CSV数据
    val dataFrame = sparkSession.read
      .schema(schema)
      .option("firstRowAsOptions",true)
      .csv("/TourAnalysis/1-ODS/TourView/tour_view.csv")
    // 去除表名
    val Table = dataFrame.toDF("id", "province", "scenic_spot", "star", "score", "price", "sale")

    // 过滤掉sale、score、price列值为null或零的行
    val filterTable = Table
      .filter(col("sale").isNotNull &&
        col("sale") =!= 0.0f &&
        col("score").isNotNull &&
        col("score") =!= 0.0f &&
        col("price").isNotNull &&
        col("price") =!= 0.0f)




    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_view/region_mark")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    filterTable.write
      .option("header", value = true) // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)

    // 将DataFrame保存为Table到Hive
    val useDB = "use tour"
    val delTable = "drop table if exists tour.regionMark_dwd"
    sparkSession.sql(useDB)
    sparkSession.sql(delTable)

    filterTable
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.regionMark_dwd")

    sparkSession.close()
  }
}
