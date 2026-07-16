<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "page2"
});

// 使用ref来引用DOM元素
const chart1Ref = ref(null);
const chart2Ref = ref(null);
const chart3Ref = ref(null);
const chart4Ref = ref(null);
const chart5Ref = ref(null);
const chart6Ref = ref(null);
//图表1
onMounted(async () => {
  const myChart = echarts.init(chart1Ref.value);
  try {
    const response = await fetch('http://localhost:8080/p2_bar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.province);
      const data = result.data.map(item => (item.num/10000).toFixed(2));
      const yMax = Math.max(...data) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(data.length).fill(yMax);

      const option = {
        title: {
          text: '各省的接待旅游者人数分布（亿人）',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'axis',
          axisPointer: {
            type: 'shadow'
          }
        },
        xAxis: {
          data: dataAxis,
          axisLabel: {
            inside: false,
            color: '#fff',
            rotate: 45, // 旋转角度
            align: 'right'
          },
          axisTick: {
            show: false
          },
          axisLine: {
            show: true
          },
          z: 10
        },
        yAxis: {
          axisLine: {
            show: false
          },
          axisTick: {
            show: false
          },
          axisLabel: {
            color: '#fff'
          },
          name: '人数',
          nameTextStyle: {
            color: '#fff'
          },
        },
        dataZoom: [
          {
            type: 'inside'
          }
        ],
        series: [
          {
            type: 'bar',
            showBackground: true,
            itemStyle: {
              color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                { offset: 0, color: '#83bff6' },
                { offset: 0.5, color: '#188df0' },
                { offset: 1, color: '#188df0' }
              ])
            },
            emphasis: {
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: '#2378f7' },
                  { offset: 0.7, color: '#2378f7' },
                  { offset: 1, color: '#83bff6' }
                ])
              }
            },
            data: data
          }
        ]
      };

      myChart.setOption(option);

      const zoomSize = 10;
      myChart.on('click', function (params) {
        myChart.dispatchAction({
          type: 'dataZoom',
          startValue: dataAxis[Math.max(params.dataIndex - zoomSize / 2, 0)],
          endValue: dataAxis[Math.min(params.dataIndex + zoomSize / 2, data.length - 1)]
        });
      });
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表2
onMounted(async () => {
const myChart = echarts.init(chart2Ref.value);

try {
  const response = await fetch('http://localhost:8080/p2_radar/find');
  if (!response.ok) {
    throw new Error('Network response was not ok');
  }
  const result = await response.json();

  if (result.code === 0) {
    const data = result.data;

    const radarData = data.map(item => ({
      value: [
        item.arrivals,
        item.foreigner,
        item.num,
        item.abroad,
        item.domestic
      ],
      name: item.region,

    }));

    const option = {
      title: {
        text: '各经济特区旅游指标表现',
        x: 'center',
        textStyle: {
          color: '#fff',
          fontSize: 18,
          fontWeight: 'bold',
        }
      },
      legend: {
        y:'bottom',
        left: 'right',
        padding:[0, 0, 30, 0],
        textStyle: {
          color: '#fff'
        }
      },
      tooltip: {},
      color:['red','blue','black','white'],
      radar: [
        {
          indicator: [
            { text: '接待旅游' },
            { text: '外国人旅游' },
            { text: '国内旅游' },
            { text: '旅游外汇收入' },
            { text: '国内旅游收入' }
          ],
          center: ['50%', '50%'],
          radius: 120,
          startAngle: 90,
          splitNumber: 4,
          shape: 'circle',
          axisName: {
            formatter: '{value}',
            color: '#fff'
          },
          splitArea: {
            areaStyle: {
              color: ['#77EADF', '#26C3BE', '#64AFE9', '#428BD4'],
              shadowColor: 'rgba(0, 0, 0, 0.2)',
              shadowBlur: 10
            }
          },
          axisLine: {
            lineStyle: {
              color: 'rgba(211, 253, 250, 0.8)'
            }
          },
          splitLine: {
            lineStyle: {
              color: 'rgba(211, 253, 250, 0.8)'
            }
          }
        }
      ],
      series: [
        {
          type: 'radar',
          radarIndex: 0,
          data: radarData,
          symbolSize: 1
        }
      ]
    };

    myChart.setOption(option);
  }
} catch (error) {
  console.error('Failed to fetch data:', error);
}
});
//图表3
onMounted(async () => {
  const myChart = echarts.init(chart3Ref.value);

  try {
    const response = await axios.get('http://localhost:8080/p2_line/find');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }
    const result = await response.data;

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.year).reverse();
      const data = result.data.map(item => (item.forex/10000).toFixed(2)).reverse();

      const option = {
        title: {
          text: '全国每年的国际旅游外汇收入变化趋势（亿美元）',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        grid: {
          left: "3%",
          right: "4%",
          top: "20%",
          bottom: "2%",
          containLabel: true,
        },
        tooltip: {
          show: true,
          trigger: "axis",
          transitionDuration: 0,
          axisPointer: {
            type: "line",
            lineStyle: {
              color: "rgba(50, 216, 205, 1)",
            },
          },
        },
        xAxis: [
          {
            type: "category",
            boundaryGap: false,
            axisTick: {
              show: true,
              alignWithLabel: true,
            },
            axisLine: {
              lineStyle: {
                color: '#0f5681',
              },
            },
            splitLine: {
              show: false,
              lineStyle: {
                color: '#0f5681',
                type: 'dotted',
              },
            },
            axisLabel: {
              show: true,
              interval: 0,
              textStyle: {
                color: '#fff',
                fontSize: 12,
              }
            },
            data: dataAxis,
          },
        ],
        yAxis: [
          {
            type: "value",
            nameTextStyle: {
              color: '#fff',
              align: 'right',
            },
            name: '收入',
            axisLine: {
              lineStyle: {
                color: '#0f5681',
              },
            },
            axisTick: {
              show: true,
              alignWithLabel: true,
            },
            splitLine: {
              lineStyle: {
                color: '#0f5681',
                type: 'dashed',
              },
            },
            axisLabel: {
              show: true,
              align: 'right',
              textStyle: {
                color: '#fff',
                fontSize: 12,
              }
            },
          },
        ],
        series: [
          {
            type: "line",
            smooth: true,
            symbolSize: 5,
            showSymbol: false,
            itemStyle: {
              normal: {
                color: "#23D0C4",
                lineStyle: {
                  color: '#16c694',
                  width: 2,
                },
              },
            },
            areaStyle: {
              normal: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: "#0f942c" },
                  { offset: 0.7, color: "#031233" },
                  { offset: 1, color: "#031233" },
                ]),
              },
            },
            data: data,
          },
        ],
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表4
onMounted(async () => {
  const myChart = echarts.init(chart4Ref.value);

  try {
    const response = await axios.get('http://localhost:8080/p2_bar2/find');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }
    const result = response.data;

    if (result.code === 0) {
      // 计算每个省份的总值
      const dataWithTotal = result.data.map(item => ({
        province: item.province,
        domestic: item.domestic,
        abroad: item.abroad,
        total: item.domestic + item.abroad
      }));

      // 排序并取前十个
      const top10Data = dataWithTotal.sort((a, b) => b.total - a.total).slice(0, 10);

      const dataAxis = top10Data.map(item => item.province);
      const domesticData = top10Data.map(item => (item.domestic/10000).toFixed(2));
      const abroadData = top10Data.map(item => (item.abroad/10000).toFixed(2));

      var series = [
        {
          data: domesticData,
          type: 'bar',
          stack: 'a',
          name: '国内'
        },
        {
          data: abroadData,
          type: 'bar',
          stack: 'a',
          name: '国外'
        }
      ];

      const stackInfo = {};
      for (let i = 0; i < series[0].data.length; ++i) {
        for (let j = 0; j < series.length; ++j) {
          const stackName = series[j].stack;
          if (!stackName) {
            continue;
          }
          if (!stackInfo[stackName]) {
            stackInfo[stackName] = {
              stackStart: [],
              stackEnd: []
            };
          }
          const info = stackInfo[stackName];
          const data = series[j].data[i];
          if (data && data !== '-') {
            if (info.stackStart[i] == null) {
              info.stackStart[i] = j;
            }
            info.stackEnd[i] = j;
          }
        }
      }
      for (let i = 0; i < series.length; ++i) {
        const data = series[i].data;
        const info = stackInfo[series[i].stack];
        for (let j = 0; j < series[i].data.length; ++j) {
          const isEnd = info.stackEnd[j] === i;
          const topBorder = isEnd ? 20 : 0;
          const bottomBorder = 0;
          data[j] = {
            value: data[j],
            itemStyle: {
              borderRadius: [topBorder, topBorder, bottomBorder, bottomBorder]
            }
          };
        }
      }

      const option = {
        title: {
          text: '各省国内旅游收入与国际旅游收入的分布（亿元）',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'axis',
          axisPointer: {
            type: 'shadow'
          }
        },
        grid: {
          left: "3%",
          right: "4%",
          top: "20%",
          bottom: "2%",
          containLabel: true,
        },
        xAxis: {
          type: 'category',
          data: dataAxis,
          axisLabel: {
            rotate: 45,
            align: 'right'
          },
          axisTick: {
            show: true,
            alignWithLabel: true
          },
          axisLine: {
            lineStyle: {
              color: '#fff'
            }
          },
          splitLine: {
            show: false,
            lineStyle: {
              color: '#0f5681',
              type: 'dotted'
            }
          },
        },
        yAxis: {
          type: 'value',
          axisLine: {
            lineStyle: {
              color: '#fff'
            }
          },
          name: '收入',
          nameTextStyle: {
            color: '#fff'
          },
          axisTick: {
            show: true,
            alignWithLabel: true
          },
          splitLine: {
            lineStyle: {
              color: '#0f5681',
              type: 'dashed'
            }
          },
          axisLabel: {
            show: true,
            align: 'right'
          },
        },
        series: series
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图片5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p2_scatter/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => {
        // Scale the data values for the scatter plot
        return [item.num / 1000, item.income / 1000000]; // Adjust scale as needed
      });

      const option = {
        title: {
          text: '国内旅游人数(k万人)与收入(M万元)之间的关系',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'item',
          formatter: function (params) {
            return `人数: ${params.value[0]}k<br>收入: ${params.value[1]}M`;
          }
        },
        xAxis: {
          type: 'value',
          name: '人数',
          nameTextStyle: {
            color: '#fff'
          },
          axisLine: {
            lineStyle: {
              color: '#ccc'
            }
          },
          splitLine: {
            show: false
          }
        },
        yAxis: {
          type: 'value',
          name: '收入',
          nameTextStyle: {
            color: '#fff'
          },
          axisLine: {
            lineStyle: {
              color: '#ccc'
            }
          },
          splitLine: {
            show: false
          }
        },
        series: [
          {
            symbolSize: 20,
            data: data,
            type: 'scatter',
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图片6
onMounted(async () => {
  const myChart = echarts.init(chart6Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p2_box/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => item.income/10000);

      const option = {
        title: [
          {
            text: '各省的国内旅游收入情况(亿元)',
            left: 'center',
            textStyle: {
              color: '#fff'
            }
          },
          {
            text: 'upper: Q3 + 1.5 * IQR \nlower: Q1 - 1.5 * IQR',
            borderWidth: 1,
            textStyle: {
              fontWeight: 'normal',
              fontSize: 14,
              lineHeight: 20,
              color:'#fff'
            },
            left: '10%',
            top: '70%'
          }
        ],
        dataset: [
          {
            source: [
              data
            ]
          },
          {
            transform: {
              type: 'boxplot',
              config: { itemNameFormatter: '{value}' }
            }
          },
          {
            fromDatasetIndex: 1,
            fromTransformResult: 1
          }
        ],
        tooltip: {
          trigger: 'item',
          axisPointer: {
            type: 'shadow'
          }
        },
        grid: {
          left: '10%',
          right: '10%',
          bottom: '15%'
        },
        xAxis: {
          type: 'category',
          boundaryGap: true,
          nameGap: 30,
          splitArea: {
            show: false
          },
          splitLine: {
            show: false
          },
          axisLine: {
            lineStyle: {
              color: '#fff'
            }
          }
        },
        yAxis: {
          type: 'value',
          name: '收入',
          splitArea: {
            show: true
          },
          axisLine: {
            lineStyle: {
              color: '#fff'
            }
          }
        },
        series: [
          {
            name: 'boxplot',
            type: 'boxplot',
            datasetIndex: 1
          },
          {
            name: 'outlier',
            type: 'scatter',
            datasetIndex: 2
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});

</script>

<template>
  <div class="container">
    <div class="main-panel">
      <div class="corp-title-text">

        <div class="corp-title-text2">
          <center>旅游指标分析</center>
        </div>
      </div>

      <el-card class="chart-section">
        <div class="view-charts">
          <el-row>
            <el-col :span="8">
              <div class="dialogDiv">
                <span class="dialog-rect"></span>
                <div class="box flex-row j_c">
                  <div class="chart1" ref="chart1Ref">
                    <!-- 图表1的内容 -->
                  </div>
                </div>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="zhongjian">
                <div class="dialogDiv">
                  <span class="dialog-rect"></span>
                  <div class="box flex-row j_c">
                    <div class="chart2" ref="chart2Ref">
                      <!-- 图表2的内容 -->
                    </div>
                  </div>
                </div>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="dialogDiv">
                <span class="dialog-rect"></span>
                <div class="box flex-row j_c">
                  <div class="chart3" ref="chart3Ref">
                    <!-- 图表3的内容 -->
                  </div>
                </div>
              </div>
            </el-col>
          </el-row>
        </div>
        <div class="view-charts bottom-charts">
          <el-row>
            <el-col :span="8">
              <div class="dialogDiv">
                <span class="dialog-rect"></span>
                <div class="box flex-row j_c">
                  <div class="chart4" ref="chart4Ref">
                    <!-- 图表4的内容 -->
                  </div>
                </div>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="dialogDiv">
                <span class="dialog-rect"></span>
                <div class="box flex-row j_c">
                  <div class="chart5" ref="chart5Ref">
                    <!-- 图表5的内容 -->
                  </div>
                </div>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="dialogDiv">
                <span class="dialog-rect"></span>
                <div class="box flex-row j_c">
                  <div class="chart6" ref="chart6Ref">
                    <!-- 图表6的内容 -->
                  </div>
                </div>
              </div>
            </el-col>
          </el-row>
        </div>
      </el-card>
    </div>
  </div>
</template>
<style>
.container {
  margin:auto auto auto auto;
  display: flex;
  width: 100%;
  align-items: center;
  justify-content: center;
}

.main-panel {
  width: 150%; /* 确保main-panel的宽度合适 */
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  margin-left: 120px;
}
.corp-title-text{
  min-width: 210px;
  height: 100%;
  position: relative;
  top: -4px;
  background: #4FA6E5;
  border-bottom: 1px solid #4FA6E5;
  clip-path:polygon(0 0, 10px 100%,calc(100% - 10px) 100%,100% 0);
  box-sizing: border-box;
}
.corp-title-text2{
  padding: 0 20px;
  width: 100%;
  height: 100%;
  box-sizing: border-box;
  background: #082F4C;
  clip-path:polygon(1px 0, 11px 100%,calc(100% - 11px) 100%,calc(100% - 1px) 0);
}
.chart-section {

  width: 115%;
  height:810px;
}
.dialogDiv {
  margin-top: 0px;
  position: absolute;
  margin-left: 10px;
  width: 500px;
  height: 350px;
  z-index: 99;
  background-repeat: no-repeat;
  background-size: 100% 100%;
  color: #fff;
  display: flex;
  align-items: center; /* 垂直居中 */
  justify-content: center; /* 水平居中 */
  padding-left: 20px;
  padding-top: 40px;
  &::after {
    content: "";
    border: 3px solid #32c5ff;
    width: 40%;
    height: 70%;
    position: absolute;
    left: -1px;
    top: -1px;
    z-index: 1;
    border-right: none;
    border-bottom: none;
    border-radius: 6px 0 0 0;
  }
  .box::after {
    content: "";
    width: calc(100% - 4px);
    height: calc(100% - 4px);
    position: absolute;
    /* 定义背景色 */
    background:  linear-gradient(181deg, #021734 0%, #3d1328 100%);
    /* 水平垂直 居中 */
    left: 50%;
    top: 50%;
    transform: translate(-50%, -50%);
    z-index: -1;
    /* 添加圆角 */
    border-radius: 4px;
  }
  .dialog-rect {
    width: 80%;
    height: 90%;
    position: absolute;
    right: -8px;
    bottom: -8px;
    border-radius: 6px;
    background: #66b5f3;
    clip-path: polygon(
      0 0,
      calc(100% - 10px) 0,
      100% 10px,
      100% 100%,
      10px 100%,
      0 calc(100% - 10px)
    );
    z-index: -2;
  }
  .dialog-rect::after {
    content: "";
    position: absolute;
    width: calc(100% - 3px);
    height: calc(100% - 3px);
    /* 水平垂直 居中 */
    left: 50%;
    top: 50%;
    transform: translate(-50%, -50%);
    z-index: -1;
    background: #093258;
    border-radius: 4px;
    clip-path: polygon(
      0 0,
      calc(100% - 10px) 0,
      100% 10px,
      100% 100%,
      10px 100%,
      0 calc(100% - 10px)
    );

  }


}

.h3 {
  margin-top: 10px;
  margin-bottom: 10px;
}
.bottom-charts{
  margin-top: 50px;
}

.chart1{
  margin-left: 10px;
  width: 500px;
  height: 350px;
}
.chart2{
  width: 450px;
  height: 350px;
}
.chart3{
  width: 500px;
  height: 310px;
}
.chart4{
  width: 480px;
  height: 330px;
}
.chart5{
  width: 450px;
  height: 330px;
  margin-right: 40px;
}
.chart6{
  width: 450px;
  height: 350px;
}
.zhongjian {
  width: 450px;
  height: 350px;
}
</style>
