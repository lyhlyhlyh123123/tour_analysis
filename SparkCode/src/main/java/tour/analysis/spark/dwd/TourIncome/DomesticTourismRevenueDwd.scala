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
object DomesticTourismRevenueDwd {
    def main(array: Array[String]):Unit={
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")

        val sparkSession = SparkSession
            .builder()
            .appName("DomesticTourismRevenue_dwd")
            .config(conf)
            .getOrCreate()

        //  隐式转换
        // 获取dataFrame
        val dataFrame = sparkSession.read
            .option("firstRowAsOptions",true)
            .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

        //  处理
        //选择并重命名了第0列（province）和第8列（domestic）。
        //过滤掉domestic列中值为null或零的行。
        val table = dataFrame.select(
            col("_c0").cast(StringType).as("province"),
            col("_c8").cast(DoubleType).as("domestic")
        ).filter(col("domestic").isNotNull &&
          col("domestic") =!= 0.0f)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/tour_income/domestic_province_income")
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
