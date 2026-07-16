<script setup lang="ts">
import {onBeforeMount, onBeforeUnmount, onMounted, ref} from 'vue';
import * as echarts from 'echarts';
// import '@/utils/echarts-wordcloud.min.js';
import axios from 'axios'
import 'echarts-wordcloud';
defineOptions({
  name: "page3"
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
    const response = await fetch('http://localhost:8080/p3_pie/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => ({
        name: item.star,
        value: item.num
      }));

      const option = {
        title: {
          text: '不同星级的旅游景点数量占比',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'item',
          formatter: '{a} <br/>{b} : {c} ({d}%)'
        },
        series: [
          {
            name: 'Star Rating',
            type: 'pie',
            radius: '50%',
            data: data,
            itemStyle: {
              borderRadius: 3,
              borderWidth: 1
            },
            label: {
              show: true,
              position: 'outside',
              formatter: '{b} : {c} ({d}%)'
            },
            labelLine: {
              show: true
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
//图表2
onMounted(async () => {
  const myChart = echarts.init(chart2Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p3_radar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const indicator = [
        { text: '评分', max: 5 },
        { text: '价格', max: 100 },
        { text: '销量', max: 1200 }
      ];

      const data = result.data.map(item => ({
        value: [item.score, item.price, item.sale],
        name: item.star
      }));

      const option = {
        title: {
          text: '不同星级景点比较',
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
          left: 'right',
          padding:[0, 0, 30, 0],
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
              formatter: '【{value}】',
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
//图表3
onMounted(async () => {
  const myChart = echarts.init(chart3Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p3_box/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const data = result.data.map(item => [
        item.star_min,
        item.star_Q1,
        item.star_me,
        item.star_Q3,
        item.star_max
      ]);

      const option = {
        title: {
          text: '不同星级的旅游景点评分分布',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'axis',
          confine: true,
        },
        xAxis: {
          type: 'category',
          data: result.data.map(item => item.star),
          name: '星级',
          nameTextStyle: {
            color: '#fff'
          },
          nameLocation: 'middle',
          nameGap: 30,
          axisLabel: {
            color: '#fff'
          }
        },
        yAxis: {
          type: 'value',
          name: '评分',
          nameTextStyle: {
            color: '#fff'
          },
          nameLocation: 'middle',
          nameGap: 30,
          axisLabel: {
            color: '#fff'
          }
        },
        series: [
          {
            name: 'boxplot',
            type: 'boxplot',
            data: data,
            itemStyle: {
              color: '#b8c5f2'
            },
            tooltip: {
              formatter: function (param) {
                return [
                  'Star Rating: ' + param.name + '<br/>',
                  'Max: ' + param.data[5] + '<br/>',
                  'Q3: ' + param.data[4] + '<br/>',
                  'Median: ' + param.data[3] + '<br/>',
                  'Q1: ' + param.data[2] + '<br/>',
                  'Min: ' + param.data[1] + '<br/>'
                ].join('');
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

//页面4
onMounted(async () => {
  const myChart = echarts.init(chart4Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p3_bar/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.star);
      const data = result.data.map(item => (item.sale/10000).toFixed(2));
      const yMax = Math.max(...data) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(data.length).fill(yMax);

      const option = {
        title: {
          text: '不同星级的景点销量（亿元）',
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
            align: 'right',
            name: '星级',
            nameTextStyle: {
              color: '#fff'
            },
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
          name: '销量',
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
//页面5
onMounted(async () => {
  const myChart = echarts.init(chart5Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p3_line/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.star);
      const data = result.data.map(item => (item.score));

      const option = {
        title: {
          text: '不同星级景点的平均评分情况',
          x: 'center',
          textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold',
          }
        },
        tooltip: {
          trigger: 'axis',
          formatter: '{b}: {c} 分'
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
          },
          axisLabel: {
            color: '#fff'
          },
          z: 10
        },
        yAxis: {
          type: 'value',
          name: '评分',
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
            data: data,
            type: 'line',
            smooth: true
          }
        ]
      };

      myChart.setOption(option);
    }
  } catch (error) {
    console.error('Failed to fetch data:', error);
  }
});
//页面6
onMounted(async () => {
  const myChart = echarts.init(chart6Ref.value);

  try {
    const response = await fetch('http://localhost:8080/p3_bar2/find');
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    const result = await response.json();

    if (result.code === 0) {
      const dataAxis = result.data.map(item => item.province);
      const data = result.data.map(item => (item.star_num));
      const yMax = Math.max(...data) + 2; // y轴的最大值比最大数据多2
      const dataShadow = new Array(data.length).fill(yMax);

      const option = {
        title: {
          text: '各省星级饭店总个数',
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
            align: 'right',
            name: '省份',
            nameTextStyle: {
              color: '#fff'
            },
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
          name: '个数',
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

</script>

<template>
  <div class="container">
    <div class="main-panel">
      <div class="corp-title-text">

        <div class="corp-title-text2">
          <center>旅游评分和星级分析</center>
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
  width: 500px;
  height: 350px;
}
.chart2{
  width: 430px;
  height: 350px;
}
.chart3{
  width: 430px;
  height: 350px;
}
.chart4{
  width: 450px;
  height: 350px;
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
