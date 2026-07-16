package tour.analysis.spark.dwd.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, NumericType, StringType, StructField, StructType}
import org.apache.spark.sql.functions._


// SparkONHive
object yearA_add_rateDwd {
  def main(array: Array[String]): Unit={
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("year_a_add_rate_dwd")
      .master("local")
      .config("spark.sql.shuffle.partitions", "4")
      .enableHiveSupport()//开启hive语法的支持
      .getOrCreate()
    val sc: SparkContext = sparkSession.sparkContext
    sc.setLogLevel("WARN")

    import sparkSession.implicits._
    import org.apache.spark.sql.functions._

    // 定义 schema
    val schema = StructType(Array(
      StructField("province", StringType, nullable = true),
      StructField("area", StringType, nullable = true),
      StructField("administrative_division_code", StringType, nullable = true),
      StructField("year", StringType, nullable = true),
      StructField("number_of_inbound", DoubleType, nullable = true),
      StructField("number_of_inbound_foreign", DoubleType, nullable = true),
      StructField("International_tour_foreign_income", DoubleType, nullable = true), // 这里指定为 FloatType
      StructField("number_of_domestic", DoubleType, nullable = true), // 这里指定为 FloatType
      StructField("income_of_domestic", DoubleType, nullable = true),
      StructField("number_of_star_hotel", DoubleType, nullable = true)
    ))

    // 从HDFS获取CSV数据
    val dataFrame = sparkSession.read
      .schema(schema)
      .option("firstRowAsOptions",true)
      .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

    val filterTable = dataFrame
      .filter(col("province") =!= "省份")


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_people/year_a_add_rate")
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
    val delTable = "drop table if exists tour.yearA_add_rate_dwd"
    sparkSession.sql(useDB)
    sparkSession.sql(delTable)

    filterTable
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.yearA_add_rate_dwd")

    sparkSession.close()
  }
}
