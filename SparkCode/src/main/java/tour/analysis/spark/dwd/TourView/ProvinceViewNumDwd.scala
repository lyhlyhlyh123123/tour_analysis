package tour.analysis.spark.dwd.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}
import org.apache.spark.sql.types.{DoubleType, StringType, StructField, StructType}

/**
 * SparkOnHive
 *
 * @author 阿进Pablo
 * @create 2024/7/17 9:12
 */
object ProvinceViewNumDwd {
    def main(array: Array[String]): Unit={
        System.setProperty("HADOOP_USER_NAME", "root")

        val sparkSession: SparkSession = SparkSession.builder()
            .appName("province_viewNum_dwd")
            .master("local")
            .config("spark.sql.shuffle.partitions", "4")
            .enableHiveSupport()//开启hive语法的支持
            .getOrCreate()
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel("WARN")

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 从HDFS获取CSV数据
        val dataFrame = sparkSession.read
            .option("header",false)
            .csv("/TourAnalysis/1-ODS/TourView/tour_view.csv")

        //清洗去除空值和0值及首行
        val table = dataFrame
            .filter(col("_c1") =!= "城市")
            .select(
                col("_c1").as("province")
            )
            .filter(!dataFrame.schema.fieldNames
                .map(colName => dataFrame(colName).isNull)
                .reduce(_ || _)
            )

        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/2-DWD/TourView/province_viewNum")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        table.write
            .option("header", value = true) // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        // 将DataFrame保存为Table到Hive
        val useDB = "use tour"
        val delTable = "drop table if exists tour.province_viewNum_dwd"
        sparkSession.sql(useDB)
        sparkSession.sql(delTable)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable("tour.province_viewNum_dwd")

        sparkSession.close()
    }
}
