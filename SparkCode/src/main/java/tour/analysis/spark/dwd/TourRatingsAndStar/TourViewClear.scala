package tour.analysis.spark.dwd.TourRatingsAndStar

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.expressions.UserDefinedFunction
import org.apache.spark.sql.functions.{col, udf}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}
import org.apache.spark.sql.{Encoders, SaveMode, SparkSession}

import javax.print.DocFlavor.STRING

object TourViewClear {
  def main(array: Array[String]): Unit = {
    System.setProperty("HADOOP_USER_NAME", "root")
//    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("people_income_dwd")
      .master("local")
      .config("spark.sql.shuffle.partitions", "4")
      .enableHiveSupport() //开启hive语法的支持
      .getOrCreate()

    val sc: SparkContext = sparkSession.sparkContext
    sc.setLogLevel("WARN")

//    val schema = StructType(Array(
//      StructField("number", StringType, nullable = true),
//      StructField("city", StringType, nullable = true),
//      StructField("name", StringType, nullable = true),
//      StructField("star", StringType, nullable = true),
//      StructField("score", DoubleType, nullable = true),
//      StructField("price", DoubleType, nullable = true),
//      StructField("sales", DoubleType, nullable = true),
//      StructField("province", StringType, nullable = true),
//      StructField("area", StringType, nullable = true),
//      StructField("longitude", DoubleType, nullable = true),
//      StructField("latitude", DoubleType, nullable = true),
//      StructField("intro", StringType, nullable = true),
//      StructField("free", StringType, nullable = true),
//      StructField("address", StringType, nullable = true)
//    ))

//    // 定义一个UDF来处理星标字段，例如将空字符串转换为默认值
//    val starUDF : UserDefinedFunction= sparkSession.udf.register("starUDF",(star: String) => if (star.isEmpty) "0" else star(0))
//
//    // 定义一个UDF来处理省份字段
//    val provinceUDF = udf((province: String) => {
//      val parts = province.split("·")
//      if (parts.length > 1) {
//        parts(0)
//      } else {
//        null
//      }
//    })
//
//    // 定义一个UDF来处理区域字段
//    val areaUDF = udf((area: String) => {
//      val parts = area.split("·")
//      if ( parts.length> 2) {
//        parts(parts.length-1)
//      } else {
//        null
//      }
//    })
//
//    // 定义一个UDF来处理经度字段
//    val longitudeUDF = udf((longitude: String) => {
//      val parts = longitude.split(",")
//      parts(0).toDouble
//    })
//
//    // 定义一个UDF来处经度字段
//    val latitudeUDF = udf((longitude: String) => {
//      val parts = longitude.split(",")
//      parts(1).toDouble
//    })
//
    val schema = StructType(Array(
      StructField("number", StringType, nullable = true),
      StructField("city", StringType, nullable = true),
      StructField("name", StringType, nullable = true),
      StructField("star", StringType, nullable = true),
      StructField("score", DoubleType, nullable = true),
      StructField("price", DoubleType, nullable = true),
      StructField("sales", DoubleType, nullable = true),
      StructField("province", StringType, nullable = true),
      StructField("local", StringType, nullable = true),
      StructField("intro", StringType, nullable = true),
      StructField("free", StringType, nullable = true),
      StructField("address", StringType, nullable = true)
    ))

    val dataFrame = sparkSession.read
      .schema(schema)
      .option("firstRowAsOptions", true)
      .csv("/TourAnalysis/1-ODS/TourView/tour_view.csv")
//      .withColumn("star", starUDF(col("_c3")))
//      .withColumn("province", provinceUDF(col("_c7")))
//      .withColumn("area", areaUDF(col("_c7")))
//      .withColumn("longitude", longitudeUDF(col("_c8")))
//      .withColumn("latitude", latitudeUDF(col("_c8")))


    val table = dataFrame


    val filterTable = dataFrame
      .filter(!table.schema.fieldNames
        .map(colName => table(colName).isNull)
        .reduce(_ || _))
//      .filter((col("year") >= (currentYear - yearsAgo)) && (col("year") <= currentYear))

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_view_clear/")

    if (fs.exists(outPutPath)) {
      fs.delete(outPutPath, true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    filterTable.write
      .option("header", value = true) // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)

    // 将DataFrame保存为Table到Hive
    val useDB = "use tour"
    val delTable = "drop table if exists tour.peopleIncome_dwd"
    sparkSession.sql(useDB)
    sparkSession.sql(delTable)

    filterTable
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.peopleIncome_dwd")

    sparkSession.close()

  }
}