package tour.analysis.spark.chap02

import org.apache.spark.{SparkConf, SparkContext}

/**
 * 计算国内各省份的国内旅游收入总和
 *
 * @author 阿进Pablo
 * @create 2024/7/14 21:57
 */
object ScalaDemo {
    def main(args: Array[String]): Unit = {
        System.setProperty("HADOOP_USER_NAME", "root")
        val conf = new SparkConf().setAppName("RDD").setMaster("local")
        val sparkContext = new SparkContext(conf)

        val inputPath = "/tour/input/旅游指标.csv" // 在HDFS中的输入路径
        val outputPath = "/tour/result" // 在HDFS中的结果输出路径

        try {
            // 从HDFS读取数据
            val data = sparkContext.textFile(inputPath)


            // 解析CSV数据
            val parsedData = data.map(line => {
                val fields = line.split(",")
                if (fields.length >= 9) {
                    val province = fields(0)
                    val domesticRevenue = fields(8).toDouble // 提取国内旅游收入
                    (province, domesticRevenue)
                } else {
                    // 如果字段数不正确，可以忽略该行或抛出异常
                    (null, 0.0)
                }
            })

            // 删除第九个字段为空的行数据
            val filteredData = parsedData.filter { case (_, revenue) =>
                revenue!=null && revenue != "0.0"
            }

            // 计算每个省份的国内旅游收入总和
            val totalIncomeByProvince = filteredData.reduceByKey(_ + _)

            // 保存结果到HDFS
            totalIncomeByProvince.saveAsTextFile(outputPath)

            // 打印结果，可选
            totalIncomeByProvince.collect().foreach { case (province, totalIncome) =>
                println(s"省份 $province 的国内旅游收入总和为$totalIncome 万元。")
            }
        } finally {
            // 关闭SparkContext
            sparkContext.stop()
        }
    }
}
