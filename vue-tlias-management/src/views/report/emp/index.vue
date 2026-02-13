<script setup>
import {positionCountApi,genderCountApi} from "@/api/report"
import { ref, onMounted, onUnmounted } from 'vue'
import * as echarts from 'echarts'

const chartDom = ref(null)
let myChart = null

//员工职位统计
const empData = ref({
  jobList: [],
  dataList: []
})

const initChart = () => {
myChart = echarts.init(chartDom.value)
const option = {
  title: {
    text: '员工职位统计'
  },
  xAxis: {
    type: 'category',
    data: empData.value.jobList
  },
  yAxis: {
    type: 'value'
  },
  series: [
    {
      data: empData.value.dataList,
      type: 'bar'
    }
  ]
};
myChart.setOption(option)
}

onMounted(async () => {
  const result = await positionCountApi()
  const result2 = await genderCountApi()
  if(result.code){
    empData.value.jobList = result.data.jobList
    empData.value.dataList = result.data.dataList
  }
  if(result2.code){
    genderData.value = result2.data
  }
  initChart() 
  initGenderChart()
})
onUnmounted(() => {myChart?.dispose();genderChart?.dispose()})


//饼图，员工性别统计
const genderChartDom = ref(null)
let genderChart = null
const genderData = ref([])
const initGenderChart = () => {
  genderChart = echarts.init(genderChartDom.value)
  const option = {
  title: {
    text: '员工性别统计'
  },
  tooltip: {
    trigger: 'item'
  },
  legend: {
    top: '5%',
    left: 'center'
  },
  series: [
    {
      name: '员工性别',
      type: 'pie',
      radius: ['40%', '70%'],
      avoidLabelOverlap: false,
      itemStyle: {
        borderRadius: 10,
        borderColor: '#fff',
        borderWidth: 2
      },
      label: {
        show: false,
        position: 'center'
      },
      emphasis: {
        label: {
          show: true,
          fontSize: 40,
          fontWeight: 'bold'
        }
      },
      labelLine: {
        show: false
      },
      data: genderData.value
    }
  ]
};
  genderChart.setOption(option)
}


</script>

<template>
  <h1>员工信息统计</h1>
  
  <div style="display: flex; justify-content: space-between;">
    <div ref="chartDom" style="width: 600px; height: 800px"></div>
    <div ref="genderChartDom" style="width: 600px; height: 800px"></div>
  </div>
  
</template>

<style scoped>

</style>