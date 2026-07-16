<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
import { useTransition } from '@vueuse/core';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "page4"
});
// onMounted(async () => {
//   if (location.href.indexOf("#reloaded") == -1) {
//     location.href = location.href + "#reloaded";
//     location.reload();
//   }
// });


const arrivals = ref(0);
const foreigner = ref(0);
const num = ref(0);
const income = ref(0);

const outputArrivals = useTransition(arrivals, { duration: 1500 });
const outputForeigner = useTransition(foreigner, { duration: 1500 });
const outputNum = useTransition(num, { duration: 1500 });
const outputIncome = useTransition(income, { duration: 1500 });
onMounted(async () => {
  try {
    const response = await axios.get('http://localhost:8080/p4_sum/find');
    if (response.data.code === 0) {
      const data = response.data.data[0];
      arrivals.value = data.arrivals;
      foreigner.value = data.foreigner;
      num.value = data.num;
      income.value = data.income;
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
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
    const response = await axios.get('http://localhost:8080/p4_line/find');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }
    const result = await response.data;

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.year);
      const data = result.data.map(item => (item.num/10000).toFixed(2));

      const option = {
        title: {
          text: '国内旅游人数变化趋势（亿人）',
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
              interval: 1,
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
            nameTextStyle: {
              color: '#fff'
            },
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
//图片3
onMounted(async () => {
  const myChart = echarts.init(chart3Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p4_bar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.region);
      const arrivals = result.data.map(item => (item.arrivals/10000).toFixed(2));
      const foreigner = result.data.map(item => (item.foreigner/10000).toFixed(2));
      const num = result.data.map(item => (item.num / 1000000).toFixed(2));
      const abroad = result.data.map(item => (item.abroad / 10000000).toFixed(2));
      const domestic = result.data.map(item => (item.domestic / 10000000).toFixed(2));

      const option = {
        title: {
          text: '经济特区旅游总情况',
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
          left: '3%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        xAxis: {
          type: 'category',
          data: dataAxis,
          axisLabel: {
            rotate: 45, // 旋转角度
            align: 'right'
          },
          axisTick: {
            show: false
          },
          axisLine: {
            show: true
          }
        },
        yAxis: {
          type: 'value',
          nameTextStyle: {
            color: '#fff'
          },
          axisLine: {
            show: false
          },
          axisTick: {
            show: false
          },
          axisLabel: {
            color: '#fff'
          }
        },
        series: [
          {
            name: '接待入境旅游(亿人次)',
            type: 'bar',
            stack: '入境',
            emphasis: {
              focus: 'series'
            },
            data: arrivals
          },
          {
            name: '外国人入境旅游(亿人次)',
            type: 'bar',
            stack: '入境',
            emphasis: {
              focus: 'series'
            },
            data: foreigner
          },
          {
            name: '国内旅游人数(百亿人次)',
            type: 'bar',
            emphasis: {
              focus: 'series'
            },
            data: num
          },
          {
            name: '国际旅游外汇收入(千亿元)',
            type: 'bar',
            stack: '收入',
            emphasis: {
              focus: 'series'
            },
            data: abroad
          },
          {
            name: '国内旅游收入(千亿元)',
            type: 'bar',
            stack: '收入',
            emphasis: {
              focus: 'series'
            },
            data: domestic
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表4
onMounted(async () => {
  if (chart4Ref.value) {
    const myChart = echarts.init(chart4Ref.value);

    try {
      const response = await fetch('http://localhost:8080/p4_wordcloud/find');
      if (!response.ok) {
        throw new Error('Network response was not ok');
      }
      const result = await response.json();

      if (result.code === 0) {
        // 将获取到的数据转换为词云需要的数据格式
        const wordCloudData = result.data.map((item: { province: string, num: number }) => {
          return { name: item.province, value: item.num };
        });

        const option = {
          title: {
            text: '各省高分（评分>3.5）景点个数',
            x: 'center',
            textStyle: {
              color: '#fff',
              fontSize: 18,
              fontWeight: 'bold',
            }
          },
          tooltip: {
            show: true,
            formatter: function (params: any) {
              return `${params.name}高分景点: ${params.value}个`;
            }
          },
          series: [
            {
              type: 'wordCloud',
              shape: 'circle',
              sizeRange: [12, 60],
              rotationRange: [-90, 90],
              rotationStep: 45,
              gridSize: 8,
              drawOutOfBound: false,
              layoutAnimation: true,
              textStyle: {
                fontFamily: 'sans-serif',
                fontWeight: 'bold',
                color: function () {
                  // 随机颜色
                  return 'rgb(' + [
                    Math.round(Math.random() * 160),
                    Math.round(Math.random() * 160),
                    Math.round(Math.random() * 160)
                  ].join(',') + ')';
                }
              },
              emphasis: {
                focus: 'self',
                textStyle: {
                  textShadowBlur: 10,
                  textShadowColor: '#333'
                }
              },
              data: wordCloudData
            }
          ]
        };

        myChart.setOption(option);
      }
    } catch (error) {
      console.error('Failed to fetch data:', error);
    }
  }
});
//图表5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p4_scatter/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => {
        // Scale the data values for the scatter plot
        return [item.foreigner, item.abroad / 10000]; // Adjust scale as needed
      });

      const option = {
        title: {
          text: '外国人入境旅游人次与国际旅游外汇收入之间的关系',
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
            return `人次: ${params.value[0]}万<br>收入: ${params.value[1]}亿`;
          }
        },
        xAxis: {
          type: 'value',
          name: '人次',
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
            symbolSize: 10
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表6
onMounted(async () => {
  const myChart = echarts.init(chart6Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p4_line2/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.year);
      const dAddRate = result.data.map(item => item.d_add_rate);
      const aAddRate = result.data.map(item => item.a_add_rate);

      const option = {
        title: {
          text: '国内游客增长率和外国人入境旅游人数增长率(%)',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'axis'
        },
        grid: {
          left: '3%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        xAxis: {
          type: 'category',
          boundaryGap: false,
          data: dataAxis,
          axisLabel: {
            color: '#fff'
          }
        },
        yAxis: {
          type: 'value',
          nameTextStyle: {
            color: '#fff'
          },
          name: '增长率',
          axisLabel: {
            color: '#fff'
          }
        },
        series: [
          {
            name: '国内游客增长率',
            type: 'line',
            stack: 'Total',
            data: dAddRate
          },
          {
            name: '外国人入游客增长率',
            type: 'line',
            stack: 'Total',
            data: aAddRate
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
          <center>旅游游客分析</center>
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
              <div class="chart2">
                <div class="dialogDiv">
                  <span class="dialog-rect"></span>
                  <div class="box flex-row j_c">
                    <el-row>
                      <el-col :span="12">
                        <el-card class="yibiao yibiaozuo">
                          <center><p>总接待入境旅游人数</p></center>
                          <center><p>{{ Math.round(outputArrivals) }}&nbsp;万</p></center>
                        </el-card>
                      </el-col>
                      <el-col :span="12">
                        <el-card class="yibiao">
                          <center><p>总外国入境旅游人数</p></center>
                          <center><p>{{ Math.round(outputForeigner) }}&nbsp;万</p></center>
                        </el-card>
                      </el-col>
                    </el-row>
                    <el-row>
                      <el-col :span="12">
                        <el-card class="yibiao yibiaozuo">
                          <center><p>总国内旅游人数</p></center>
                          <center><p>{{ Math.round(outputNum) }}&nbsp;万</p></center>
                        </el-card>
                      </el-col>
                      <el-col :span="12">
                        <el-card class="yibiao">
                          <center><p>总收入</p></center>
                          <center><p>{{ Math.round(outputIncome) }}&nbsp;万</p></center>
                        </el-card>
                      </el-col>
                    </el-row>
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
  width: 500px;
  height: 310px;
  margin-bottom: 20px;
}
.chart3{
  width: 500px;
  height: 310px;
}
.chart4{
  width: 550px;
  height: 330px;
}
.chart5{
  width: 450px;
  height: 330px;
  margin-right: 40px;
}
.chart6{
  width: 480px;
  height: 300px;
}
.yibiao{
  margin-top: -5px;
  margin-bottom: 25px;

  width:220px;
  height:125px;
  background:  linear-gradient(181deg, #021734 0%, #3d1328 100%);
}
.yibiao p{
  margin-top: 10px;
  font-size: 18px;
  font-weight: bold;
}
.yibiaozuo{
  margin-left: -25px;
}
.yibiaoyou{
  margin-left: 18px;
}
.chart2{
  width: 450px;
  height: 350px;
}
</style>
