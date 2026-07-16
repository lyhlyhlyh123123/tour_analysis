package tour.analysis.spark.dws.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{col, lit, sum}
import org.apache.spark.sql.types.{DoubleType, IntegerType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.SparkSession
import org.apache.spark.sql.functions._
import org.apache.spark.sql.expressions.Window

/**
 * @author 阿进Pablo
 * @create 2024/7/15 21:57
 */
object TourismRevenueGrowthRateDws {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("TourismRevenueGrowthRate_dws")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .option("header", false)
            .csv("/TourAnalysis/2-DWD/tour_income/tourism_revenue_growth_rate/part-00000-2ff3732c-3b19-426e-959d-77c8471d3b4b-c000.csv")

        // 转换列类型并按 year 列分组，对分组后的 foreign*7 + internal 求和操作，并命名为 income
        val table = dataFrame.select(
              col("_c0").cast(IntegerType).as("year"), // 将 year 列转换为 IntegerType 并重命名为 "year"
              col("_c1").cast(DoubleType).as("foreign"),
              col("_c2").cast(DoubleType).as("internal")
          ).groupBy("year")
          .agg(
              sum(col("foreign") * 7 + col("internal")).as("income") // 对 foreign*7 + internal 进行求和，并命名为 income
          )
          .orderBy(col("year").asc) // 按 year 列升序排序
          .withColumn("year_rate", // 计算 year_rate
              when(row_number().over(Window.orderBy("year")) === 1, lit(null))
                .otherwise(((col("income") - lag("income", 1).over(Window.orderBy("year"))) / lag("income", 1).over(Window.orderBy("year")) * 100).cast(DoubleType))
          )
        // 使用子查询排除前两行数据
        val filteredTable = table
          .withColumn("row_num", row_number().over(Window.orderBy("year")))
          .where("row_num > 2")
          .drop("row_num")





        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_income/tourism_revenue_growth_rate")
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
