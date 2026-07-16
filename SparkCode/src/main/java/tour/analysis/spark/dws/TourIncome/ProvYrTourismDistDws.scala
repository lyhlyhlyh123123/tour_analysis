package tour.analysis.spark.dws.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object ProvYrTourismDistDws {
    def main(array: Array[String]):Unit = {
        System.setProperty("HADOOP_USER_NAME", "root")

        val sparkSession: SparkSession = SparkSession.builder()
            .appName("ProvYrTourismDist_dws")
            .master("local")
            .config("spark.sql.shuffle.partitions", "4")
            .enableHiveSupport()//开启hive语法的支持
            .getOrCreate()
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel("WARN")


        // 从Hive获取数据
        // 将DataFrame保存为Table到Hive
        val useDB = "use tour"
        val selectTable = "SELECT\n    year,\n    province,\n    SUM(foreign * 7 + internal) AS all_income\nFROM (\n    SELECT\n        year,\n        province,\n        SUM(foreign) AS foreign,\n        SUM(internal) AS internal\n    FROM\n        p5_thermal_dwd\n    GROUP BY\n        year, province\n) AS summed_data\nGROUP BY\n    year, province;"
        sparkSession.sql(useDB)
        val dataFrame = sparkSession.sql(selectTable)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/3-DWS/tour_income/p5_thermal")
        if (fs.exists(outPutPath)){
            fs.delete(outPutPath,true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        dataFrame.write
            .option("header", value = true) // 写入文件时包含头部
            .mode(SaveMode.Overwrite) // 覆盖已存在的文件
            .csv(outPutPathStr)

        // 将DataFrame保存为Table到Hive
        val delTable = "drop table if exists tour.p5_thermal_dws"
        sparkSession.sql(delTable)

        dataFrame
            .write
            .mode(SaveMode.Overwrite)
            .saveAsTable("tour.p5_thermal_dws")

        sparkSession.close()
    }
}
