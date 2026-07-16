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
object TourismIncomeDistDws {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("TourismIncomeDist_dws")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .option("header", false)
            .csv("/TourAnalysis/2-DWD/tour_income/tourism_income_dist/part-00000-476a20b8-365a-453d-a239-e23d5812121b-c000.csv")


        val table = dataFrame.select(
              col("_c0").cast(StringType).as("province"),
              col("_c1").cast(DoubleType),
              col("_c2").cast(DoubleType)
          )
          .groupBy("province")
          .agg(
              sum("_c1").as("sum_c1"),
              sum("_c2").as("sum_c2")
          )
          .filter(col("province") =!= "province")
          .withColumn("c1_plus_c2", col("sum_c1")*7 + col("sum_c2"))



        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_income/tourism_income_dist")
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
