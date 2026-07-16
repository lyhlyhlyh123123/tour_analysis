package tour.analysis.spark.dwd.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.types._
import org.apache.spark.sql.{SaveMode, SparkSession}

object provinceNumDwd {
  def main(array: Array[String]): Unit={
    System.setProperty("HADOOP_USER_NAME", "root")

    val sparkSession: SparkSession = SparkSession.builder()
      .appName("price_sale_dwd")
      .master("local")
      .config("spark.sql.shuffle.partitions", "4")
      .enableHiveSupport()//开启hive语法的支持
      .getOrCreate()
    val sc: SparkContext = sparkSession.sparkContext
    sc.setLogLevel("WARN")

    import org.apache.spark.sql.functions._

    val schema = StructType(Array(
      StructField("name", StringType, nullable = true),
      StructField("grade", StringType, nullable = true),
      StructField("province", StringType, nullable = true)

    ))

    // 从HDFS获取CSV数据
    val dataFrame = sparkSession.read
      .schema(schema)
      .option("firstRowAsOptions",true)
      .csv("/TourAnalysis/1-ODS/tour_evaluate/")

    val Table = dataFrame.toDF("name","grade","province")
    // 过滤掉price列或sale列值为null或零的行。
    val filterTable = Table
      .filter(col("name").isNotNull &&
        col("province") .isNotNull  &&
        col("grade").isNotNull
      )


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/province_num2")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    filterTable.write
      .option("header", value = true) // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)


    filterTable
      .write
      .mode(SaveMode.Overwrite)
      .saveAsTable("tour.pricesale_dwd")

    sparkSession.close()
  }
}
