package tour.analysis.spark.dws.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.{col, sum}
import org.apache.spark.sql.types.{DoubleType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author 阿进Pablo
 * @create 2024/7/15 21:57
 */
object DomesticTourismRevenueDws {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("DomesticTourismRevenue_dws")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .option("header", false)
            .csv("/TourAnalysis/2-DWD/tour_income/domestic_province_income/part-00000-df6c365f-33fc-4d3a-ac13-43f96f5d6a19-c000.csv")

        val table = dataFrame.select(
              col("_c0").cast(StringType).as("province"), // 将 _c0 列转换为 StringType 并重命名为 "province"
              col("_c1").cast(DoubleType)
          ).groupBy("province")
          .agg(
              sum("_c1").as("sum_c1")
          )
          .orderBy(col("sum_c1").desc) // 按 sum_c1 列降序排序
          .filter(col("province") =!= "province") // 过滤掉 province 列值等于 "province" 的行
          .limit(10) // 只取前10项



        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_income/domestic_province_income")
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
