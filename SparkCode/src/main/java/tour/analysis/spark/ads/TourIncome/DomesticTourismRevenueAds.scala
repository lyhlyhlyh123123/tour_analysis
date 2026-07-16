package tour.analysis.spark.ads.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.DoubleType
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author 阿进Pablo
 * @create 2024/7/15 22:09
 */
object DomesticTourismRevenueAds {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("DomesticTourismRevenue_ads")
            .config(conf)
            .getOrCreate()

        val dataFrame = sparkSession.read
            .option("header",true)
            .csv("/TourAnalysis/3-DWS/tour_income/domestic_province_income/part-00000-d386e57e-1bef-4ae7-9536-70a549dad733-c000.csv")

        val table = dataFrame
            .withColumnRenamed("sum_c1", "income")
            .withColumn("income", col("income").cast(DoubleType))

        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_income/p5_bar2")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)
        sparkSession.stop()
    }
}
