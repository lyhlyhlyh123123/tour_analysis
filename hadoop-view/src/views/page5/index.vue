<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "page5"
});
// 使用ref来引用DOM元素
const chart1Ref = ref(null);
const chart2Ref = ref(null);
const chart3Ref = ref(null);
const chart4Ref = ref(null);
const chart5Ref = ref(null);
const chart6Ref = ref(null);
//图片1
onMounted(async () => {
  const myChart = echarts.init(chart1Ref.value);

  try {
    const response = await axios.get('http://localhost:8080/p5_line/find');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }
    const result = await response.data;

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.year).reverse();
      const data = result.data.map(item => (item.income/10000).toFixed(2)).reverse();

      const option = {
        title: {
          text: '全国旅游总收入变化趋势（亿元）',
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
//图表2
onMounted(async () => {
  const myChart = echarts.init(chart2Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p5_thermal/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const xData = result.data.map(item => item.province); // 获取省份名称
      const yData = Array.from({ length: 9 }, (_, i) => `201${i + 1}`);
      let data = [];

      let min = Infinity;
      let max = -Infinity;

      result.data.forEach((item, index) => {
        for (let i = 1; i <= 9; i++) {
          const income = item[`income201${i}`];
          if (income !== undefined && income !== null) {
            data.push([index, i - 1, income]);

            if (income < min) min = income;
            if (income > max) max = income;
          }
        }
      });

      console.log("xData: ", xData);
      console.log("yData: ", yData);
      console.log("data: ", data);
      console.log("min: ", min, "max: ", max);

      const option = {
        title: {
          text: '各省各年份的旅游收入分布情况',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {},
        xAxis: {
          type: 'category',
          data: xData,
          name: '省',
          nameTextStyle: {
            color: '#fff'
          },
          axisLabel: {
            show: true,
            rotate: 90, // 旋转角度设置为90度
            textStyle: {
              color: '#fff',
              fontSize: 8, // 字号调整为更小
            }
          },
        },
        yAxis: {
          type: 'category',
          data: yData,
          name: '年',
          nameTextStyle: {
            color: '#fff'
          },
          axisLabel: {
            show: true,
            textStyle: {
              color: '#fff',
              fontSize: 12,
            }
          },
        },
        visualMap: {
          min: min,
          max: max,
          calculable: true,
          realtime: false,
          inRange: {
            color: [
              '#313695',
              '#4575b4',
              '#74add1',
              '#abd9e9',
              '#e0f3f8',
              '#ffffbf',
              '#fee090',
              '#fdae61',
              '#f46d43',
              '#d73027',
              '#a50026'
            ]
          },
          right: 0, // 调整 visualMap 到左边
          top: 'middle' // 垂直居中
        },
        series: [
          {
            name: 'Income',
            type: 'heatmap',
            data: data,
            emphasis: {
              itemStyle: {
                borderColor: '#333',
                borderWidth: 1
              }
            },
            progressive: 1000,
            animation: false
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
    const response = await fetch('http://localhost:8080/p5_bar2/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      let data = result.data.map(item => ({
        province: item.province,
        income: (item.income / 10000).toFixed(2)
      }));

      // 对数据进行从大到小排序
      data.sort((a, b) => b.income - a.income);

      const dataAxis = data.map(item => item.province);
      const incomeData = data.map(item => item.income);
      const yMax = Math.max(...incomeData) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(incomeData.length).fill(yMax);

      const option = {
        title: {
          text: '各省的国内旅游收入排行（亿元）',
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
        yAxis: {
          type: 'category',
          data: dataAxis,
          axisLabel: {
            inside: false,
            color: '#fff',
            interval: 0, // 显示所有标签
            align: 'center', // 标签居中对齐
            margin: 25 // 标签与轴线的距离
          },
          axisTick: {
            show: false
          },
          axisLine: {
            show: true,
            lineStyle: {
              color: '#0f5681',
            },
            offset: 10 // 将轴线向左移动
          },
          z: 10
        },
        xAxis: {
          type: 'value',
          axisLine: {
            show: false
          },
          axisTick: {
            show: false
          },
          axisLabel: {
            color: '#fff'
          },
          name: '收入',
          nameTextStyle: {
            color: '#fff'
          },
          splitLine: {
            show: true,
            lineStyle: {
              color: '#0f5681',
              type: 'dotted',
            },
          }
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
              color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                { offset: 0, color: '#83bff6' },
                { offset: 0.5, color: '#188df0' },
                { offset: 1, color: '#188df0' }
              ])
            },
            emphasis: {
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                  { offset: 0, color: '#2378f7' },
                  { offset: 0.7, color: '#2378f7' },
                  { offset: 1, color: '#83bff6' }
                ])
              }
            },
            data: incomeData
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
//图表4
onMounted(async () => {
  const myChart = echarts.init(chart4Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p5_pie/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      let data = result.data.map(item => ({
        value: (item.income/10000).toFixed(2),
        name: item.province
      }));

      data = data.sort((a, b) => b.value - a.value);


      const option = {
        title: {
          text: '各省的旅游总收入分布(亿元)',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'item'
        },
        series: [
          {
            name: '收入来源',
            type: 'pie',
            radius: '65%',
            data: data,
            emphasis: {
              itemStyle: {
                shadowBlur: 10,
                shadowOffsetX: 0,
                shadowColor: 'rgba(0, 0, 0, 0.5)'
              }
            }
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p5_bar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.province);
      const data = result.data.map(item => (item.income / 10000).toFixed(2));
      const yMax = Math.max(...data) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(data.length).fill(yMax);

      const option = {
        title: {
          text: '各省国际外汇收入排行（亿元）',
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
        yAxis: {
          type: 'category',
          data: dataAxis,
          axisLabel: {
            inside: false,
            color: '#fff',
            interval: 0, // 显示所有标签
            align: 'center', // 标签居中对齐
            margin: 25 // 标签与轴线的距离
          },
          axisTick: {
            show: false
          },
          axisLine: {
            show: true,
            lineStyle: {
              color: '#0f5681',
            },
            offset: 10 // 将轴线向左移动
          },
          z: 10
        },
        xAxis: {
          type: 'value',
          axisLine: {
            show: false
          },
          axisTick: {
            show: false
          },
          axisLabel: {
            color: '#fff'
          },
          name: '收入',
          nameTextStyle: {
            color: '#fff'
          },
          splitLine: {
            show: true,
            lineStyle: {
              color: '#0f5681',
              type: 'dotted',
            },
          }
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
              color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                { offset: 0, color: '#83bff6' },
                { offset: 0.5, color: '#188df0' },
                { offset: 1, color: '#188df0' }
              ])
            },
            emphasis: {
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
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
//图表6
onMounted(async () => {
  const myChart = echarts.init(chart6Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p5_line2/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.year);
      const dAddRate = result.data.map(item => item.add_rate);
      const option = {
        title: {
          text: '全国旅游总收入增长率(%)',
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
          <center>旅游收入分析</center>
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
  margin-right: 30px;
  margin-bottom: 30px;
  width: 500px;
  height: 310px;
}
.chart2{
  width: 450px;
  height: 350px;
}
.chart3{
  margin-left: 10px;
  width: 500px;
  height: 350px;
}
.chart4{
  width: 480px;
  height: 330px;
  margin-bottom: 10px;
}
.chart5{
  margin-left: 10px;
  width: 500px;
  height: 350px;
}
.chart6{
  width: 450px;
  height: 350px;
  margin-bottom: 20px;
}
.zhongjian {
  width: 450px;
  height: 350px;
}
</style>
