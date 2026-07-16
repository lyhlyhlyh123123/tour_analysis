package tour.analysis.spark.trans.TourQuota

import org.apache.spark.SparkContext
import org.apache.spark.sql.{DataFrame, SparkSession}
import tour.analysis.constant.{AppConfigConstant, DbConstant}
import tour.analysis.utils.SparkSessionUtil

import java.sql.{Connection, DriverManager, Statement}

/**
 * @author 阿进Pablo
 * @create 2024/7/19 20:43
 */
object DomesticAbroadTrans {
    def main(array: Array[String]):Unit={
        System.setProperty(AppConfigConstant.HADOOP_USER_NAME, AppConfigConstant.HADOOP_USER_NAME_CONFIG)
        // 使用辅助对象创建 SparkSession
        val sparkSession: SparkSession = SparkSessionUtil.createSparkSession("forex_year_ads")
        val sc: SparkContext = sparkSession.sparkContext
        sc.setLogLevel(AppConfigConstant.SPARK_LOG_LEVEL)

        import sparkSession.implicits._
        import org.apache.spark.sql.functions._

        val hiveTableDF: DataFrame = sparkSession.table(DbConstant.TABLE_P2_BAR2)

        // 注册 JDBC 驱动
        Class.forName(DbConstant.MYSQL_JDBC_DRIVER)

        // 建立数据库连接
        val connection: Connection = DriverManager.getConnection(
            DbConstant.MYSQL_URL,
            DbConstant.MYSQL_USERNAME,
            DbConstant.MYSQL_PASSWORD)

        try {
            // 传输数据
            hiveTableDF.write
                .mode(DbConstant.MYSQL_MODE_OVERWRITE) // 用 overwrite 模式来确保数据是新的
                .format(DbConstant.MYSQL_FORMAT_JDBC)
                .option(DbConstant.MYSQL_URL_OPTION, DbConstant.MYSQL_URL)
                .option(DbConstant.MYSQL_JDBC_DRIVER_OPTION, DbConstant.MYSQL_JDBC_DRIVER)
                .option(DbConstant.MYSQL_USERNAME_OPTION, DbConstant.MYSQL_USERNAME)
                .option(DbConstant.MYSQL_PASSWORD_OPTION, DbConstant.MYSQL_PASSWORD)
                .option(DbConstant.MYSQL_DB_TABLE_OPTION, DbConstant.TABLE_P2_BAR2)
                .save()
        } catch {
            case e: Exception => {
                println("Error occurred: " + e.getMessage)
            }
        } finally {
            // 关闭 JDBC 连接
            if (connection != null) connection.close()
        }
        sparkSession.stop()
    }
}
