package tour.analysis.spark.ads.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DecimalType, DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author 阿进Pablo
 * @create 2024/7/15 22:09
 */
object TourismIncomeDistAds {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("TourismIncomeDist_ads")
            .config(conf)
            .getOrCreate()

        val dataFrame = sparkSession.read
            .option("header",true)
            .csv("/TourAnalysis/3-DWS/tour_income/tourism_income_dist/part-00000-3bedaad7-d9c4-4553-bc6f-47d62de7dfa2-c000.csv")

        val table = dataFrame.select(
            col("province").cast(StringType).as("province"),
            col("c1_plus_c2").cast(DoubleType).as("income")
        )

        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_income/p5_pie2")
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
