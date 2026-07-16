package tour.analysis.spark.chap03.dataFrame.dwd

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkConf
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.functions.col
import org.apache.spark.sql.types.{FloatType, StringType}


/**
 * @author 阿进Pablo
 * @create 2024/7/15 14:47
 */
object ScalaDemo01 {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("example_dwd")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        import sparkSession.implicits._
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

        //  dataFrame.printSchema()

        //  处理
        val table = dataFrame.select(
            col("_c0").cast(StringType).as("province"),
            col("_c8").cast(FloatType).as("income")
        ).filter(col("income").isNotNull && col("income") =!= 0.0f)
        //        table.foreach(println)

        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/tour_quota/")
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
