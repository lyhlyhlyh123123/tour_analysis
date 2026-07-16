package tour.analysis.spark.dwd.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author wl
 * @create 2024/7/15 21:48
 */
object TourismRevenueGrowthRateDwd {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("TourismRevenueGrowthRate_dwd")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .option("firstRowAsOptions",true)
            .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

        // 处理
        // 选择并重命名第3列（year）、第6列（foreign）、第8列（internal），并进行数据类型转换
        // 过滤掉 foreign 和 internal 列中值为 null 或零的行
        val table = dataFrame.select(
            col("_c3").cast(StringType).as("year"), // 将 _c3 列转换为 StringType 并重命名为 "year"
            col("_c6").cast(DoubleType).as("foreign"), // 将 _c6 列转换为 DoubleType 并重命名为 "foreign"
            col("_c8").cast(DoubleType).as("internal") // 将 _c8 列转换为 DoubleType 并重命名为 "internal"
        ).filter(
            col("foreign").isNotNull &&
              col("foreign") =!= 0.0 &&
              col("internal").isNotNull &&
              col("internal") =!= 0.0
        )



        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/tour_income/tourism_revenue_growth_rate")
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
