package tour.analysis.utils

import org.apache.spark.sql.SparkSession
import tour.analysis.constant.AppConfigConstant

/**
 * @author 阿进Pablo
 * @create 2024/7/19 20:07
 */
object SparkSessionUtil {
    def createSparkSession(appName: String): SparkSession = {
        SparkSession.builder()
            .appName(appName)
            .master(AppConfigConstant.SPARK_MASTER)
            .config(AppConfigConstant.SPARK_SQL_SHUFFLE_PARTITIONS_NAME,
                AppConfigConstant.SPARK_SQL_SHUFFLE_PARTITIONS)
            .enableHiveSupport()
            .getOrCreate()
    }
}
