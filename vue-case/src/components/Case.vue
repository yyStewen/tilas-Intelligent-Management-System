<script setup lang="ts">
import {onMounted, ref} from 'vue'
import axios from "axios";

const nameValue = ref('')
const genderValue = ref('')
const jobValue = ref('')
const genderOptions = [
  {
    value: '1',
    label: '男'
  },
  {
     value: '2',
     label: '女'
  }
]

const jobOptions = [
  {
    value: '1',
    label: '班主任'
  },
  {
     value: '2',
     label: '讲师'
  },
  {
     value: '3',
     label: '其他'
  }
]

const empList=ref([])

const search = async () => {
  const res=await axios.get(`https://web-server.itheima.net/emps/list?name=${nameValue.value}&gender=${genderValue.value}&job=${jobValue.value}`)
  empList.value = res.data.data
  check()
}

onMounted(()=>{
  search()
})

const check=()=>{console.log(empList.value)}
</script>


<template>
  <el-form :inline="true">
    <el-form-item label="姓名：">
      <el-input v-model="nameValue" placeholder="请输入内容" style="width: 240px"></el-input>
    </el-form-item>
    <el-form-item label="性别：">
      <el-select v-model="genderValue" placeholder="Select" style="width: 240px" >
        <el-option
          v-for="item in genderOptions"
          :key="item.value"
          :label="item.label"
          :value="item.value"
        />
      </el-select>
    </el-form-item>
    <el-form-item label="职位：">
      <el-select v-model="jobValue"  placeholder="Select" style="width: 240px" >
        <el-option
          v-for="item in jobOptions"
          :key="item.value"
          :label="item.label"
          :value="item.value"
        />
      </el-select>
    </el-form-item>
    <el-form-item>
      <el-button type="primary" @click="search">查询</el-button>
    </el-form-item>
    <el-form-item>
      <el-button>清空</el-button>
    </el-form-item>
  </el-form>
  <el-table :data="empList" border style="width: 100%">
    <el-table-column prop="id" label="ID" />
    <el-table-column prop="name" label="Name"  />
    <el-table-column prop="image" label="Image" ><el-image src="{{image}}"></el-image></el-table-column>
    <el-table-column prop="gender" label="Gender" >
      <template #default="{ row }">
        {{ row.gender === '1' ? '男' : '女' }}
      </template>
    </el-table-column>
    <el-table-column prop="job" label="Job"  >
    <template #default="{ row }">
      {{row.job === '1' ? '班主任' : row.job === '2' ? '讲师' : '其他'}}
    </template>
    </el-table-column>
    <el-table-column prop="entrydate" label="Entry Date"/>
    <el-table-column prop="updatetime" label="Update Time"/>

  </el-table>
</template>


<style scoped>

</style>