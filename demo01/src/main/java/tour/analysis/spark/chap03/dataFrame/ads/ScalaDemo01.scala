package tour.analysis.spark.chap03.dataFrame.ads

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col

/**
 * @author 阿进Pablo
 * @create 2024/7/15 16:06
 */
object ScalaDemo01 {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("example_dws")
            .config(conf)
            .getOrCreate()

        import sparkSession.implicits._

        val dataFrame = sparkSession.read
            .option("header",true)
            .csv("/TourAnalysis/3-DWS/tour_quota/part-00000-9ae25e25-359c-4562-b35c-c19dcfbbdcce-c000.csv")

        dataFrame.show(5, truncate = false)

        val table = dataFrame
            .withColumnRenamed("sum(income)", "sum_income")
            .orderBy(col("sum_income").desc)

        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_quota")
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
