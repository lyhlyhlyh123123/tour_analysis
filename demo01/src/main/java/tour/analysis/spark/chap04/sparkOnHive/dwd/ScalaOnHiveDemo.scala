package tour.analysis.spark.chap04.sparkOnHive.dwd

import org.apache.spark.{SparkConf, SparkContext}
import org.apache.spark.sql.SparkSession

/**
 * @author 阿进Pablo
 * @create 2024/7/15 23:11
 */
object ScalaOnHiveDemo {
    def main(array: Array[String]): Unit={
        System.setProperty("HADOOP_USER_NAME", "root")

        val spark: SparkSession = SparkSession.builder()
            .appName(this.getClass.getSimpleName.stripSuffix("$"))
            .master("local[*]")
            .config("spark.sql.shuffle.partitions", "4")
            .enableHiveSupport()//开启hive语法的支持
            .getOrCreate()
        val sc: SparkContext = spark.sparkContext
        sc.setLogLevel("WARN")

        import spark.implicits._
        import org.apache.spark.sql.functions._

        //查看有哪些表
        spark.sql("show tables").show()
        // 使用 tour_analysis 数据库
        spark.sql("use tour_analysis")
        //如果表存在则删除表
        spark.sql("DROP TABLE IF EXISTS tour_quota")
        // 创建旅游指标表的 SQL 语句
        val createTableSQL = """
            CREATE EXTERNAL TABLE tour_quota (
              province STRING COMMENT '省份',
              region STRING COMMENT '地区',
              city_code STRING COMMENT '地级市行政区划代码',
              year INT COMMENT '年份',
              inbound_tourists FLOAT COMMENT '接待入境旅游者人数（万人次）',
              foreign_tourists FLOAT COMMENT '外国人入境旅游者人数（万人次）',
              international_revenue FLOAT COMMENT '国际旅游外汇收入（万美元）',
              domestic_tourists FLOAT COMMENT '国内旅游人数（万人次）',
              domestic_revenue FLOAT COMMENT '国内旅游收入（万元）',
              star_hotels FLOAT COMMENT '星级饭店数（个）'
            )
            COMMENT '旅游指标表'
            ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
            LINES TERMINATED BY '\n'
            LOCATION '/TourAnalysis/1-ODS/tour_quota/';
        """

        // 执行 SQL 语句
        spark.sql(createTableSQL)

        // 查询旅游指标表的所有数据
        val selectSQL = "SELECT * FROM tour_quota"
        // 显示查询结果
        val tourQuotaDF = spark.sql(selectSQL).show()

        //查看有哪些表
        spark.sql("show tables").show()
    }
}
