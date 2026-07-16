package tour.analysis.spark.ads.TourIncome

import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.SparkContext
import org.apache.spark.sql.{SaveMode, SparkSession}

object ProvYrTourismDistAds {
    def main(array: Array[String]): Unit = {
        System.setProperty("HADOOP_USER_NAME", "root")

        val sparkSession: SparkSession = SparkSession.builder()
          .appName("ProvYrTourismDist_ads")
          .master("local")
          .config("spark.sql.shuffle.partitions", "4")
          .enableHiveSupport() //开启hive语法的支持
          .getOrCreate()
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel("WARN")


        // 从Hive获取数据
        // 将DataFrame保存为Table到Hive
        val useDB = "use tour"
        val selectTable = """SELECT province,
                            |       MAX(CASE WHEN year="2000" THEN all_income ELSE NULL END) AS `2000`,
                            |       MAX(CASE WHEN year="2001" THEN all_income ELSE NULL END) AS `2001`,
                            |       MAX(CASE WHEN year="2002" THEN all_income ELSE NULL END) AS `2002`,
                            |       MAX(CASE WHEN year="2003" THEN all_income ELSE NULL END) AS `2003`,
                            |       MAX(CASE WHEN year="2004" THEN all_income ELSE NULL END) AS `2004`,
                            |       MAX(CASE WHEN year="2005" THEN all_income ELSE NULL END) AS `2005`,
                            |       MAX(CASE WHEN year="2006" THEN all_income ELSE NULL END) AS `2006`,
                            |       MAX(CASE WHEN year="2007" THEN all_income ELSE NULL END) AS `2007`,
                            |       MAX(CASE WHEN year="2008" THEN all_income ELSE NULL END) AS `2008`,
                            |       MAX(CASE WHEN year="2009" THEN all_income ELSE NULL END) AS `2009`,
                            |       MAX(CASE WHEN year="2010" THEN all_income ELSE NULL END) AS `2010`,
                            |       MAX(CASE WHEN year="2011" THEN all_income ELSE NULL END) AS `2011`,
                            |       MAX(CASE WHEN year="2012" THEN all_income ELSE NULL END) AS `2012`,
                            |       MAX(CASE WHEN year="2013" THEN all_income ELSE NULL END) AS `2013`,
                            |       MAX(CASE WHEN year="2014" THEN all_income ELSE NULL END) AS `2014`,
                            |       MAX(CASE WHEN year="2015" THEN all_income ELSE NULL END) AS `2015`,
                            |       MAX(CASE WHEN year="2016" THEN all_income ELSE NULL END) AS `2016`,
                            |       MAX(CASE WHEN year="2017" THEN all_income ELSE NULL END) AS `2017`,
                            |       MAX(CASE WHEN year="2018" THEN all_income ELSE NULL END) AS `2018`,
                            |       MAX(CASE WHEN year="2019" THEN all_income ELSE NULL END) AS `2019`,
                            |       MAX(CASE WHEN year="2020" THEN all_income ELSE NULL END) AS `2020`
                            |FROM p5_thermal_dws
                            |group by province;""".stripMargin
        sparkSession.sql(useDB)
        val dataFrame = sparkSession.sql(selectTable)


        //  设置hdfs输出路径
        val fs = FileSystem.get(sparkSession.sparkContext.hadoopConfiguration)
        val outPutPath = new Path("/TourAnalysis/5-ADS/tour_income/p5_thermal")
        if (fs.exists(outPutPath)) {
            fs.delete(outPutPath, true)
        }

        // 将DataFrame保存为CSV到HDFS
        val outPutPathStr = outPutPath.toString
        dataFrame.write
          .option("header", value = true) // 写入文件时包含头部
          .mode(SaveMode.Overwrite) // 覆盖已存在的文件
          .csv(outPutPathStr)

        // 将DataFrame保存为Table到Hive
        val delTable = "drop table if exists tour.p5_thermal"
        sparkSession.sql(delTable)

        dataFrame
          .write
          .mode(SaveMode.Overwrite)
          .saveAsTable("tour.p5_thermal")

        sparkSession.close()
    }
}
