package tour.analysis.spark.dws.TourView

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

/**
 * @author 阿进Pablo
 * @create 2024/7/17 9:37
 */
object ProvinceViewNumDws {
    def main(array: Array[String]): Unit={
        System.setProperty("HADOOP_USER_NAME", "root")

        val sparkSession: SparkSession = SparkSession.builder()
            .appName("province_viewNum_dws")
            .master("local")
            .config("spark.sql.shuffle.partitions", "4")
            .enableHiveSupport()//开启hive语法的支持
            .getOrCreate()
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel("WARN")

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        // 从Hive表中获取数据
        val selectDB = "select province,count(*) as viewNum from tour.province_viewNum_dwd group by province"
        val table = sparkSession.sql(selectDB)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/TourView/province_viewNum")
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
        val delTable = "drop table if exists tour.province_viewNum_dws"
        sparkSession.sql(delTable)

        table
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable("tour.province_viewNum_dws")

        sparkSession.close()
    }
}
