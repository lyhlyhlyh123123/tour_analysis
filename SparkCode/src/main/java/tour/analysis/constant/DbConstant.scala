package tour.analysis.constant

/**
 * @author 阿进Pablo
 * @create 2024/7/19 20:19
 */
object DbConstant {
    val USE_HIVE_DATABASE = "use tour"

    val MYSQL_URL = sys.env.getOrElse("MYSQL_URL", "jdbc:mysql://localhost:3306/tour")
    val MYSQL_USERNAME = sys.env.getOrElse("MYSQL_USERNAME", "root")
    val MYSQL_PASSWORD = sys.env.getOrElse("MYSQL_PASSWORD", "password")
    val MYSQL_JDBC_DRIVER = "com.mysql.cj.jdbc.Driver"

    val MYSQL_MODE_OVERWRITE = "overwrite"
    val MYSQL_FORMAT_JDBC = "jdbc"
    val MYSQL_URL_OPTION = "url"
    val MYSQL_USERNAME_OPTION = "user"
    val MYSQL_PASSWORD_OPTION = "password"
    val MYSQL_JDBC_DRIVER_OPTION = "driver"
    val MYSQL_DB_TABLE_OPTION = "dbtable"

    val TABLE_P2_BAR = "tour.p2_bar"
    val TABLE_P2_BAR2 = "tour.p2_bar2"
    val TABLE_P2_BOX = "tour.p2_box"
    val TABLE_P2_LINE = "tour.p2_line"
    val TABLE_P2_RADAR = "tour.p2_radar"
    val TABLE_P2_SCATTER = "tour.p2_scatter"

    val TABLE_P2_BAR_DWD = "tour.p2_bar_dwd"
    val TABLE_P2_BAR_DWS = "tour.p2_bar_dws"
    val TABLE_P2_BAR_DWT = "tour.p2_bar_dwt"

    val TABLE_P2_BAR2_DWD = "tour.p2_bar2_dwd"
    val TABLE_P2_BAR2_DWS = "tour.p2_bar2_dws"
    val TABLE_P2_BAR2_DWT = "tour.p2_bar2_dwt"

    val TABLE_P2_BOX_DWD = "tour.p2_box_dwd"
    val TABLE_P2_BOX_DWS = "tour.p2_box_dws"
    val TABLE_P2_BOX_DWT = "tour.p2_box_dwt"

    val TABLE_P2_LINE_DWD = "tour.p2_line_dwd"
    val TABLE_P2_LINE_DWS = "tour.p2_line_dws"
    val TABLE_P2_LINE_DWT = "tour.p2_line_dwt"

    val TABLE_P2_RADAR_DWD = "tour.p2_radar_dwd"
    val TABLE_P2_RADAR_DWS = "tour.p2_radar_dws"
    val TABLE_P2_RADAR_DWT = "tour.p2_radar_dwt"

    val TABLE_P2_SCATTER_DWD = "tour.p2_scatter_dwd"
    val TABLE_P2_SCATTER_DWS = "tour.p2_scatter_dws"
    val TABLE_P2_SCATTER_DWT = "tour.p2_scatter_dwt"
}
