<script setup>
import {ref,onMounted, onUnmounted} from "vue";
import {degreeCountApi,clazzCountApi} from "@/api/report";
import * as echarts from 'echarts'


//班级人数统计
const clazzChartDom = ref(null)

const clazzData = ref({
  clazzList:[],
  dataList:[]
})

let clazzChart = null

const degreeChartDom = ref(null)

const degreeData = ref([])

let degreeChart = null

const getClazzData = async () => {
  const res = await clazzCountApi()
  if(res.code){
    clazzData.value.clazzList = res.data.clazzList
    clazzData.value.dataList = res.data.dataList
  }
}
const initClazzChart = () => {
clazzChart = echarts.init(clazzChartDom.value)
const option = {
title: { text: '班级人数统计' },
tooltip: {},
xAxis: { data: clazzData.value.clazzList, axisLabel: { interval: 0, rotate: 30 }},
yAxis: {},
series: [{ name: '人数', type: 'bar', data: clazzData.value.dataList }]
}
clazzChart.setOption(option)
} 


//学历统计



const getDegreeData = async () => {
  const res = await degreeCountApi()
  if(res.code){
    degreeData.value = res.data
  }
}

const initDegreeChart = () => {//饼状图
degreeChart = echarts.init(degreeChartDom.value)
const option = {
title: { text: '学历统计' },
series: [
    {
      name: 'Access From',
      type: 'pie',
      radius: '50%',
      data: degreeData.value,
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowOffsetX: 0,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }
  ]
}
degreeChart.setOption(option)
} 

onMounted(async () => {
  await getClazzData()
  initClazzChart()
  await getDegreeData()
  initDegreeChart()
})

onUnmounted(() => {
  clazzChart?.dispose()
  degreeChart?.dispose()
})

</script>

<template>
  <h1>学员信息统计</h1>
 {{ clazzData }}
  <div style="display: flex; justify-content: space-between;">
    <div ref="clazzChartDom" style="width: 100%; height: 400px;"></div>
 
  <div ref="degreeChartDom" style="width: 100%; height: 400px;"></div>
  </div>
  
</template>

<style scoped>

</style>