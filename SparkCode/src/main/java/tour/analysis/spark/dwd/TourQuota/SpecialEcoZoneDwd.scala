package tour.analysis.spark.dwd.TourQuota

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{Column, SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

/**
 * SparkOnHive
 *
 * @author 阿进Pablo
 * @create 2024/7/16 16:46
 */
object SpecialEcoZoneDwd {
    def main(array: Array[String]): Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("SpecialEcoZoneDwd")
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

        // 从HDFS获取CSV数据
        val dataFrame = sparkSession.read
            .schema(schema)
            .option("header",false)
            .csv("/TourAnalysis/1-ODS/tour_quota/tour-quota.csv")

        //清洗去除空值和0值及首行
        val table = dataFrame
            .filter(col("province") =!= "省份")
            .select(
                col("province").as("province"),
                col("number_of_inbound").as("arrivals"),
                col("number_of_inbound_foreign").as("foreigner"),
                col("number_of_domestic").as("num"),
                col("International_tour_foreign_income").as("abroad"),
                col("income_of_domestic").as("domestic")
            )
            .filter(!dataFrame.schema.fieldNames
                .map(colName => dataFrame(colName).isNull)
                .reduce(_ || _)
            )


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/tour_quota/special_zone")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", value = true) // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable(DbConstant.TABLE_P2_RADAR_DWD)

        sparkSession.close()
    }
}
