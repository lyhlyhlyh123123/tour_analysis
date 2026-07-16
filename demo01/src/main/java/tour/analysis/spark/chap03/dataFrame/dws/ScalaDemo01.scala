package tour.analysis.spark.chap03.dataFrame.dws

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{FloatType, StringType}
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author 阿进Pablo
 * @create 2024/7/15 15:15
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
            .csv("/TourAnalysis/2-DWD/tour_quota/part-00000-eed4cfdc-ff6d-47b3-b181-a6e87e526d94-c000.csv")

         dataFrame.show(5, truncate = false)

        // 按省份分组得到收入
        val table = dataFrame.select(
            col("province").cast(StringType).as("province"),
            col("income").cast(FloatType).as("income")
        ).groupBy("province").sum("income")

        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_quota")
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
