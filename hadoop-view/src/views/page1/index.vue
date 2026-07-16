<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
import { useTransition } from '@vueuse/core';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "page1"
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
    const response = await fetch('http://localhost:8080/p1_radar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const indicator = [
        { text: '评分', max: 5 },
        { text: '价格', max: 319 },
        { text: '销量', max: 869 }
      ];

      const data = result.data.map(item => ({
        value: [item.mark, item.price, item.sale],
        name: item.region
      }));

      const option = {
        title: {
          text: '不同经济特区4A5A景区比较',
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
        legend: {
          y:'bottom',
          x: 'center',
          padding:[0, 0, 5, 0],
          textStyle: {
            color: '#fff'
          }
        },
        radar: [
          {
            indicator: indicator,
            center: ['50%', '55%'],  // 调整雷达图的中心位置，向上移动图表
            radius: 120,
            startAngle: 90,
            splitNumber: 4,
            shape: 'circle',
            axisName: {
              formatter: '{value}',
              color: '#fff'  // 设置评分、价格、销量的字体颜色为白色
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
            name: 'Score vs Price vs Sale',
            type: 'radar',
            data: data
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//图表2
onMounted(async () => {
  const myChart = echarts.init(chart2Ref.value as HTMLElement);

  try {
    const response = await fetch('http://localhost:8080/p1_map/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      // 获取地图数据并注册到 ECharts
      const mapResponse = await fetch('/chinaChange.json');
      if (!mapResponse.ok) {
        throw new Error('Failed to fetch map data');
      }
      const mapData = await mapResponse.json();
      echarts.registerMap('china', mapData);

      const seriesData = result.data.map(item => ({
        name: item.province,
        value: item.num
      }));

      // 找到最大值以调整 visualMap 范围
      const maxValue = Math.max(...seriesData.map(item => item.value));

      const option = {
        title: {
          text: '全国旅游4A5A景点分布',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'item',
          formatter: function (params: any) {
            return `${params.name}: ${params.value || 0}`;
          }
        },
        visualMap: {
          min: 0,
          max: maxValue,
          text: ['高', '低'],
          realtime: false,
          calculable: true,
          inRange: {
            color: ['#56bffa', '#0004ff']
          }
        },
        series: [
          {
            name: '用户数量',
            type: 'map',
            map: 'china',
            roam: true,
            layoutCenter: ['50%', '50%'], // 地图的中心位置
            layoutSize: '130%', // 地图的大小
            label: {
              normal: {
                show: true,
                textStyle: { color: "#fff" }
              },
              emphasis: { show: false }
            },
            itemStyle: {
              normal: {
                areaColor: '#ffffff',
                borderColor: '#999',
                borderWidth: 1
              },
              emphasis: {
                areaColor: '#74add1'
              }
            },
            data: seriesData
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
    const response = await fetch('http://localhost:8080/p1_bar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.name);
      const data = result.data.map(item => item.sale);
      const xMax = Math.max(...data); // x轴的最大值取实际数据的最大值

      const option = {
        grid:{
          containLabel: true
        },
        title: {
          text: '旅游景点销量排行（万元）',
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
            rotate: 0, // 取消旋转
            align: 'right'
          },

          axisTick: {
            show: false
          },
          axisLine: {
            show: true,
            lineStyle: {
              color: '#fff'
            }
          },
          z: 10
        },
        xAxis: {
          type: 'value',
          max: xMax, // 等比例缩短柱子的长度
          axisLine: {
            show: false
          },
          axisTick: {
            show: false
          },
          axisLabel: {
            color: '#fff'
          },
          splitLine: {
            show: true,
            lineStyle: {
              color: 'rgba(255, 255, 255, 0.2)' // 将竖线变浅
            }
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
              color: new echarts.graphic.LinearGradient(1, 0, 0, 0, [
                { offset: 0, color: '#83bff6' },
                { offset: 0.5, color: '#188df0' },
                { offset: 1, color: '#188df0' }
              ])
            },
            emphasis: {
              itemStyle: {
                color: new echarts.graphic.LinearGradient(1, 0, 0, 0, [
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
//图表4
onMounted(async () => {
  const myChart = echarts.init(chart4Ref.value);

  try {
    const response = await axios.get('http://localhost:8080/p1_line/find');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }
    const result = await response.data;

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.province);
      const data = result.data.map(item => item.num);

      const option = {
        title: {
          text: '各省旅游景点数量排行',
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
            name: '个数',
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
//图表5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p1_scatter/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => {
        // Scale the data values for the scatter plot
        return [item.sale, item.price]; // Adjust scale as needed
      });

      const option = {
        title: {
          text: '景区价格与销量之间的关系',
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
            return `销量: ${params.value[0]}万<br>价格: ${params.value[1]}亿`;
          }
        },
        xAxis: {
          type: 'value',
          name: '销量',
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
          name: '价格',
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
  if (chart4Ref.value) {
    const myChart = echarts.init(chart6Ref.value);

    try {
      const response = await fetch('http://localhost:8080/p1_bar2/find');
      if (!response.ok) {
        throw new Error('Network response was not ok');
      }
      const result = await response.json();

      if (result.code === 0) {
        // 将获取到的数据转换为词云需要的数据格式
        const wordCloudData = result.data.map((item: { city: string, num: number }) => {
          return { name: item.city, value: item.num };
        });

        const option = {
          title: {
            text: '景点热门城市',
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
              return `${params.name}景点: ${params.value}个`;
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

</script>


<template>
  <div class="container">
    <div class="main-panel">
      <div class="corp-title-text">

        <div class="corp-title-text2">
          <center>旅游景点分布和热度分析</center>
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
              <div class="chart2wai">
                <div class="chart2" ref="chart2Ref">
                  <!-- 图表1的内容 -->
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
width: 550px;
height: 350px;
  margin-right: 20px;
}
.chart4{
  width: 500px;
  height: 310px;
  margin-bottom: 20px;
  margin-right: 10px;
}
.chart5{
width: 450px;
height: 330px;
}
.chart6{
width: 500px;
height: 350px;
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
width: 530px;
height: 350px;
}
</style>
