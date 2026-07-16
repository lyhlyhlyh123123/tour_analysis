<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "Welcome"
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
      const data = result.data.map(item => item.num);
      const yMax = Math.max(...data) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(data.length).fill(yMax);

      const option = {
        title: {
          text: '省份销售排名前十',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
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
            color: '#999'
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
  const myChart = echarts.init(chart2Ref.value as HTMLElement);

  try {
    const response = await axios.get('/chinaChange.json');
    if (response.status !== 200) {
      throw new Error('Network response was not ok');
    }

    const mapData = response.data;
    echarts.registerMap('china', mapData);

    const seriesData = [
      { name: '四川', value: 20057.34 },
      { name: '湖南', value: 15477.48 },
      { name: '内蒙古', value: 31686.1 },
    ];

    const option = {
      title: {
        text: '用户位置分布图',
        x: 'center',
        textStyle: {
          color: '#fff',
          fontSize: 18,
          fontWeight: 'bold',
        }
      },
      series: [
        {
          type: "map",
          map: "china",
          roam: true,
          label: {
            normal: {
              show: true,
              textStyle: { color: "#000" }
            },
            emphasis: { show: false }
          },
          data: seriesData
        }
      ],
      visualMap: {
        min: 0,
        max: 50000,
        text: ['高', '低'],
        realtime: false,
        calculable: true,
        inRange: {
          color: ['#BEDEFE', '#74B8FC', '#2690FA']
        }
      },
      tooltip: {
        trigger: 'item',
        formatter: function (params: any) {
          return `${params.name}: ${params.value || 0}`;
        }
      },
    };
    myChart.setOption(option);

  } catch (error) {
    console.error('Failed to fetch map data:', error);
  }
});

//图表3
// onMounted(async () => {
//   const myChart = echarts.init(chart3Ref.value);
//
//   try {
//     const response = await fetch('http://localhost:8080/publisher/findPublisher');
//     if (!response.ok) {
//       throw new Error('Network response was not ok');
//     }
//     const result = await response.json();
//
//     if (result.code === 0) {
//       const dataAxis = result.data.map(item => item.publisher);
//       const data = result.data.map(item => item.num);
//
//       var series = [
//         {
//           data: [19, 14, 14, 11, 7, 7, 6, 5, 4, 3],
//           type: 'bar',
//           stack: 'a',
//           name: 'a'
//         },
//         {
//           data: ['-', '-', '-', '-', '-', '-', '-', '-', '-', '-'],
//           type: 'bar',
//           stack: 'a',
//           name: 'b'
//         },
//         {
//           data: ['-', '-', '-', '-', '-', '-', '-', '-', '-', '-'],
//           type: 'bar',
//           stack: 'a',
//           name: 'c'
//         },
//         {
//           data: ['-', '-', '-', '-', '-', '-', '-', '-', '-', '-'],
//           type: 'bar',
//           stack: 'b',
//           name: 'd'
//         },
//         {
//           data: ['-', '-', '-', '-', '-', '-', '-', '-', '-', '-'],
//           type: 'bar',
//           stack: 'b',
//           name: 'e'
//         }
//       ];
//
//       const stackInfo = {};
//       for (let i = 0; i < series[0].data.length; ++i) {
//         for (let j = 0; j < series.length; ++j) {
//           const stackName = series[j].stack;
//           if (!stackName) {
//             continue;
//           }
//           if (!stackInfo[stackName]) {
//             stackInfo[stackName] = {
//               stackStart: [],
//               stackEnd: []
//             };
//           }
//           const info = stackInfo[stackName];
//           const data = series[j].data[i];
//           if (data && data !== '-') {
//             if (info.stackStart[i] == null) {
//               info.stackStart[i] = j;
//             }
//             info.stackEnd[i] = j;
//           }
//         }
//       }
//       for (let i = 0; i < series.length; ++i) {
//         const data = series[i].data;
//         const info = stackInfo[series[i].stack];
//         for (let j = 0; j < series[i].data.length; ++j) {
//           const isEnd = info.stackEnd[j] === i;
//           const topBorder = isEnd ? 20 : 0;
//           const bottomBorder = 0;
//           data[j] = {
//             value: data[j],
//             itemStyle: {
//               borderRadius: [topBorder, topBorder, bottomBorder, bottomBorder]
//             }
//           };
//         }
//       }
//
//       const option = {
//         xAxis: {
//           type: 'category',
//           data: dataAxis,
//           title: {
//             text: '用户位置分布图',
//             x: 'center',
//             textStyle: {
//               color: '#fff',
//               fontSize: 18,
//               fontWeight: 'bold',
//             }
//           },
//           axisLabel: {
//             inside: false,
//             color: '#fff',
//             rotate: 45, // 旋转角度
//             align: 'right'
//           },
//           axisTick: {
//             show: false
//           },
//           axisLine: {
//             show: true
//           },
//           z: 10
//         },
//         yAxis: {
//           type: 'value',
//           axisLine: {
//             show: false
//           },
//           axisTick: {
//             show: false
//           },
//           axisLabel: {
//             color: '#999'
//           }
//         },
//         series: series
//       };
//
//       myChart.setOption(option);
//
//     }
//   } catch (error) {
//     console.error('Failed to fetch data:', error);
//   }
// });

// //箱线图
// onMounted(async () => {
//   if (chart3Ref.value) {
//     const myChart = echarts.init(chart3Ref.value);
//
//     try {
//       // 模拟获取数据
//       const boxData = [
//         [10, 20, 30, 60, 100]
//       ];
//
//       const option = {
//         tooltip: {
//           trigger: 'item',
//           formatter: function (param: any) {
//             return [
//               'Max: ' + param.data[5],
//               'Q3: ' + param.data[4],
//               'Median: ' + param.data[3],
//               'Q1: ' + param.data[2],
//               'Min: ' + param.data[1]
//             ].join('<br/>');
//           }
//         },
//         xAxis: {
//           type: 'category',
//           data: ['Box1'],
//           boundaryGap: true,
//           splitArea: {
//             show: false
//           },
//           axisLabel: {
//             formatter: 'Box'
//           }
//         },
//         yAxis: {
//           type: 'value',
//           splitArea: {
//             show: true
//           }
//         },
//         series: [
//           {
//             name: 'boxplot',
//             type: 'boxplot',
//             data: boxData,
//             tooltip: {
//               formatter: function (param: any) {
//                 return [
//                   'Max: ' + param.data[5],
//                   'Q3: ' + param.data[4],
//                   'Median: ' + param.data[3],
//                   'Q1: ' + param.data[2],
//                   'Min: ' + param.data[1]
//                 ].join('<br/>');
//               }
//             }
//           }
//         ]
//       };
//
//       myChart.setOption(option);
//     } catch (error) {
//       console.error('Failed to fetch data:', error);
//     }
//   }
// });
//词频分析
// onMounted(async () => {
//   if (chart3Ref.value) {
//     const myChart = echarts.init(chart3Ref.value);
//
//     try {
//       const response = await fetch('http://localhost:8080/word/findWord');
//       if (!response.ok) {
//         throw new Error('Network response was not ok');
//       }
//       const result = await response.json();
//
//       if (result.code === 0) {
//         // 将获取到的数据转换为词云需要的数据格式
//         const wordCloudData = result.data.map((item: { word: string, count: number }) => {
//           return { name: item.word, value: item.count };
//         });
//
//         const option = {
//           tooltip: {
//             show: true,
//             formatter: function (params: any) {
//               return `${params.name}: ${params.value}`;
//             }
//           },
//           series: [
//             {
//               type: 'wordCloud',
//               shape: 'circle',
//               sizeRange: [12, 60],
//               rotationRange: [-90, 90],
//               rotationStep: 45,
//               gridSize: 8,
//               drawOutOfBound: false,
//               layoutAnimation: true,
//               textStyle: {
//                 fontFamily: 'sans-serif',
//                 fontWeight: 'bold',
//                 color: function () {
//                   // 随机颜色
//                   return 'rgb(' + [
//                     Math.round(Math.random() * 160),
//                     Math.round(Math.random() * 160),
//                     Math.round(Math.random() * 160)
//                   ].join(',') + ')';
//                 }
//               },
//               emphasis: {
//                 focus: 'self',
//                 textStyle: {
//                   textShadowBlur: 10,
//                   textShadowColor: '#333'
//                 }
//               },
//               data: wordCloudData
//             }
//           ]
//         };
//
//         myChart.setOption(option);
//       }
//     } catch (error) {
//       console.error('Failed to fetch data:', error);
//     }
//   }
// });



//图表4
// onMounted(async () => {
//   const myChart = echarts.init(chart4Ref.value);
//
//   try {
//     const response = await fetch('http://localhost:8080/genre/findGenre');
//     if (!response.ok) {
//       throw new Error('Network response was not ok');
//     }
//     const result = await response.json();
//
//     if (result.code === 0) {
//       const dataAxis = result.data.map(item => item.genre);
//       const data = result.data.map(item => item.num);
//
//       const option = {
//         xAxis: {
//           type: 'category',
//           data: dataAxis,
//           axisLabel: {
//             rotate: 45, // 旋转角度
//             align: 'right'
//           },
//           axisTick: {
//             show: false
//           },
//           axisLine: {
//             show: true
//           },
//           z: 10
//         },
//         yAxis: {
//           type: 'value',
//           axisLine: {
//             show: false
//           },
//           axisTick: {
//             show: false
//           },
//           axisLabel: {
//             color: '#fff'
//           }
//         },
//         series: [
//           {
//             data: data,
//             type: 'line'
//           }
//         ]
//       };
//
//       myChart.setOption(option);
//     }
//   } catch (error) {
//     console.error('Failed to fetch data:', error);
//   }
// });
//图表5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);
  const option = {
    xAxis: {
      type: 'category',
      data: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        data: [120, 200, 150, 80, 70, 110, 130],
        type: 'bar'
      }
    ]
  };
  myChart.setOption(option);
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
              <div class="chart2" ref="chart2Ref">
                <!-- 图表2的内容 -->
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
  width: 450px;
  height: 350px;
}
.chart2{
  width: 450px;
  height: 350px;
}
.chart3{
  width: 450px;
  height: 350px;
}
.chart4{
  width: 100%;
  height: 350px;
}
.chart5{
  width: 450px;
  height: 350px;
}
.chart6{
  width: 100%;
  height: 350px;
}

</style>
