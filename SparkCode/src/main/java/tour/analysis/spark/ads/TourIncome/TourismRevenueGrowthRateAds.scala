package tour.analysis.spark.ads.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, IntegerType}
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.expressions.Window

/**
 * @author 阿进Pablo
 * @create 2024/7/15 22:09
 */
object TourismRevenueGrowthRateAds {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("TourismRevenueGrowthRate_ads")
            .config(conf)
            .getOrCreate()

        val dataFrame = sparkSession.read
            .option("header",true)
            .csv("/TourAnalysis/3-DWS/tour_income/tourism_revenue_growth_rate/part-00000-d26fb531-bd07-4cc7-acf2-f15675441f10-c000.csv")

        import org.apache.spark.sql.functions._
        import org.apache.spark.sql.types.DecimalType

        // 选择第0列重命名为 year，选择第3列重命名为 add_rate，并设置数据类型
        val table = dataFrame.select(
            col("year").cast(IntegerType).as("year"), // 将第0列转换为 IntegerType 并重命名为 "year"
            col("year_rate").cast(DecimalType(10, 2)).as("add_rate") // 将第2列转换为 DecimalType(10, 2) 并重命名为 "add_rate"
        ).filter(
            col("add_rate").isNotNull &&
              col("add_rate") =!= 0.0
        )




        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_income/p5_line2")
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
