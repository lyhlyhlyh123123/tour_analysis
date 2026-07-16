package tour.analysis.spark.dwd.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * @author 阿进Pablo
 * @create 2024/7/15 21:48
 */
object domesticAbroadDwd {
    def main(array: Array[String]):Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("domesticAbroadDwd")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 定义 schema
        val schema = StructType(Array(
            StructField("province", StringType, nullable = true),
            StructField("area", StringType, nullable = true),
            StructField("administrative_division_code", StringType, nullable = true),
            StructField("year", StringType, nullable = true),
            StructField("number_of_inbound", DoubleType, nullable = true),
            StructField("number_of_inbound_foreign", DoubleType, nullable = true),
            StructField("International_tour_foreign_income", DoubleType, nullable = true), // 这里指定为 FloatType
            StructField("number_of_domestic", DoubleType, nullable = true), // 这里指定为 FloatType
            StructField("income_of_domestic", DoubleType, nullable = true),
            StructField("number_of_star_hotel", DoubleType, nullable = true)
        ))

        // 获取dataFrame
        val dataFrame = sparkSession.read
            .schema(schema)
            .option("header",true)
            .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

        //  处理
        val table = dataFrame.select(
            col("province").cast(StringType).as("province"),
            col("income_of_domestic").cast(DoubleType).as("domestic"),
            col("International_tour_foreign_income").cast(DoubleType).as("abroad")
        ).filter(col("domestic").isNotNull &&
                col("domestic") =!= 0.0f &&
                col("abroad").isNotNull &&
                col("abroad") =!= 0.0f)

        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/tour_quota/domestic_abroad")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", "true") // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)


        // 将DataFrame保存为Table到Hive
        val delTable = "drop table if exists " + DbConstant.TABLE_P2_BAR2_DWD
        sparkSession.sql(delTable)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_BAR2_DWD)

        sparkSession.stop()
    }
}
