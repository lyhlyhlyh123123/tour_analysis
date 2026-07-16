package tour.analysis.spark.dwd.TourRatingsAndStar
import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, FloatType, StringType, StructField, StructType}
import org.apache.spark.sql.{SaveMode, SparkSession}
object TourQuotaClear {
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

    val dataFrame = sparkSession.read
      .schema(schema)
      .option("firstRowAsOptions", true)
      .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

    val table = dataFrame
      .filter(col("province") =!= "省份")

    val yearsAgo = 5
    val currentYear = 2020
    val filterTable = table
      .filter(!table.schema.fieldNames
        .map(colName => table(colName).isNull)
        .reduce(_ || _))
      .filter((col("year") >= (currentYear - yearsAgo)) && (col("year") <= currentYear))

    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_quota_clear/")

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