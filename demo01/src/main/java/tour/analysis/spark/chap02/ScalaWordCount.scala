package tour.analysis.spark.chap02
import org.apache.hadoop.fs.{FileSystem, Path}
import org.apache.spark.{SparkConf, SparkContext}

/**
 * @author 阿进Pablo
 * @create 2024/7/15 11:43
 */
object ScalaWordCount {
    def main(args: Array[String]): Unit = {
        System.setProperty("HADOOP_USER_NAME", "root")

        val dwdPath: String = "/TourAnalysis/2-DWD/word_count/"
        val conf = new SparkConf().setAppName("ScalaWordCount").setMaster("local")
        val sparkContext = new SparkContext(conf)

        val content = sparkContext.textFile("/TourAnalysis/1-ODS/word_count/words.txt")

        val pathsToDelete = List(
            new Path("/TourAnalysis/2-DWD/word_count"),
            new Path("/TourAnalysis/3-DWS/word_count"),
            new Path("/TourAnalysis/5-ADS/word_count/")
        )

        pathsToDelete.foreach { path =>
            val fs = FileSystem.get(sparkContext.hadoopConfiguration)
            if (fs.exists(path)) {
                val isDeleted = fs.delete(path, true) // true 表示递归删除目录
                if (isDeleted) {
                    println(s"Deleted directory: ${path}")
                } else {
                    println(s"Failed to delete directory: ${path}")
                }
            } else {
                println(s"Directory does not exist: ${path}")
            }
        }

        // DWD
        val words = content.flatMap(_.split(" "))
        words.saveAsTextFile(dwdPath)

        // DWS
        val wordGroup = words.groupBy(word => word)
        wordGroup.saveAsTextFile("/TourAnalysis/3-DWS/word_count/")

        // ADS
        val wordCount = wordGroup.mapValues(_.size)
        wordCount.saveAsTextFile("/TourAnalysis/5-ADS/word_count/")
    }
}
