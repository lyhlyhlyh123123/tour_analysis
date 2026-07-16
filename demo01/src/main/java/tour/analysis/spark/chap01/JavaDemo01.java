package tour.analysis.spark.chap01;

import org.apache.spark.SparkConf;
import org.apache.spark.api.java.JavaRDD;
import org.apache.spark.api.java.JavaSparkContext;

import java.util.Arrays;
import java.util.List;

/**
 * 数据集构建RDD
 * RDD代表弹性分布式数据集。它是记录的只读分区集合。 RDD是Spark的基本数据结构。它允许程序员以容错方式在大型集群上执行内存计算。
 *
 * @author 阿进Pablo
 * @create 2024/7/14 9:54
 */
public class JavaDemo01 {
    public static void main(String[] args) {
        // SparkConf conf = new SparkConf().setAppName("RDD").setMaster("local");
        // spark基础配置
        SparkConf conf = new SparkConf().setAppName("RDD");
        // 本地运行
        conf.setMaster("local");
        try (JavaSparkContext sparkContext = new JavaSparkContext(conf)) {
            // 数据集
            List<Integer> list = Arrays.asList(1, 2, 3, 4, 5);
            // 从集合中创建 RDD
            JavaRDD<Integer> javaRDD = sparkContext.parallelize(list);
            // 将 spark RDD 转为 java 对象
            List<Integer> collect = javaRDD.collect();
            // lambda 表达式
            collect.forEach(System.out::println);
        }
    }
}
