package tour.analysis.spark.dwd.TourPeople

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, StringType}

object totalQuotaDwd {
  def main(array: Array[String]):Unit={
    System.setProperty("HADOOP_USER_NAME", "root")
    val conf = new SparkConf().setAppName("RDD").setMaster("local")

    val sparkSession = SparkSession
      .builder()
      .appName("totalQuota_dwd")
      .config(conf)
      .getOrCreate()

    //  隐式转换
    // 获取dataFrame
    val dataFrame = sparkSession.read
      .option("firstRowAsOptions",true)
      .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

    //  处理
    // 选择_c3和_c7列并进行类型转换
    val table = dataFrame.select(
      col("_c4").cast(DoubleType).as("arrivals"),
      col("_c5").cast(DoubleType).as("foreigner"),
      col("_c6").cast(DoubleType).as("foreign_income"),
      col("_c7").cast(DoubleType).as("num"),
      col("_c8").cast(DoubleType).as("domestic_income")
    ).filter(col("arrivals").isNotNull &&
      col("foreigner").isNotNull &&
      col("foreign_income").isNotNull &&
      col("num").isNotNull &&
      col("domestic_income").isNotNull &&
      col("arrivals")=!= 0.0f &&
      col("foreigner")=!= 0.0f &&
      col("foreign_income")=!= 0.0f &&
      col("num")=!= 0.0f &&
      col("domestic_income")=!= 0.0f
    )


    //  设置hdfs输出路径
    val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
    val outPutPath = new Path("/TourAnalysis/2-DWD/tour_people/totalquota")
    if (fs.exists(outPutPath)){
      fs.delete(outPutPath,true)
    }

    // 将DataFrame保存为CSV到HDFS
    val outPutPathStr = outPutPath.toString
    table.write
      .option("header", "true") // 写入文件时包含头部
      .mode(SaveMode.Overwrite) // 覆盖已存在的文件
      .csv(outPutPathStr)

    sparkSession.stop()
  }
}
