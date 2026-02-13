<script setup>
import { ref, onMounted } from 'vue'
import {logListApi} from '@/api/report'

const logList = ref([])
const search = async () => {
  const res = await logListApi(currentPage.value, pageSize.value)
  if(res.code){
    logList.value = res.data.rows
    total.value = res.data.total
  }
}

// 分页配置
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

// 分页处理
const handleSizeChange = (val) => {
  search()
}
const handleCurrentChange = (val) => {
  search()
}

onMounted(() => {
  search()
})



/**响应数据样例
 * {
    "code": 1,
    "msg": null,
    "data": {
        "total": 15,
        "rows": [
            {
                "id": 15,
                "operateEmpId": 2,
                "operateTime": "2023-12-18T17:37:15",
                "className": "com.itheima.controller.DeptController",
                "methodName": "add",
                "methodParams": "[Dept(id=null, name=投资部, createTime=null, updateTime=null)]",
                "returnValue": "Result(code=1, msg=null, data=null)",
                "costTime": 8,
                "operateEmpName": "宋江"
            },
            {
                "id": 14,
                "operateEmpId": 2,
                "operateTime": "2023-12-18T17:37:07",
                "className": "com.itheima.controller.DeptController",
                "methodName": "add",
                "methodParams": "[Dept(id=null, name=市场部, createTime=null, updateTime=null)]",
                "returnValue": "Result(code=1, msg=null, data=null)",
                "costTime": 4,
                "operateEmpName": "宋江"
            }
        ]
    }
}
 */

// 格式化时间
const formatTime = (row) => {
  if (!row.operateTime) return ''
  return row.operateTime.replace('T', ' ')
}

// 耗时标签类型
const costTimeTagType = (costTime) => {
  if (costTime <= 5) return 'success'
  if (costTime <= 50) return 'warning'
  return 'danger'
}

</script>

<template>
  <h1>日志管理</h1>

  <div class="container">
    <el-table :data="logList" border stripe style="width: 100%">
      <el-table-column type="index" label="序号" width="60" align="center"></el-table-column>
      <el-table-column prop="operateEmpName" label="操作人" width="100" align="center"></el-table-column>
      <el-table-column label="操作时间" width="180" align="center">
        <template #default="scope">
          {{ formatTime(scope.row) }}
        </template>
      </el-table-column>
      <el-table-column prop="className" label="操作类名" show-overflow-tooltip min-width="200"></el-table-column>
      <el-table-column prop="methodName" label="方法名" width="120" align="center"></el-table-column>
      <el-table-column label="耗时(ms)" width="110" align="center">
        <template #default="scope">
          <el-tag :type="costTimeTagType(scope.row.costTime)" size="small">
            {{ scope.row.costTime }} ms
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="methodParams" label="请求参数" show-overflow-tooltip min-width="200"></el-table-column>
      <el-table-column prop="returnValue" label="返回值" show-overflow-tooltip min-width="200"></el-table-column>
    </el-table>
  </div>

  <!-- 分页 -->
  <div class="pagination-container">
    <el-pagination
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :page-sizes="[10, 20, 30, 40]"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
    >
    </el-pagination>
  </div>
</template>

<style scoped>
.container {
  background: #fff;
  padding: 20px;
  border-radius: 4px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
}

.pagination-container {
  margin-top: 15px;
  display: flex;
  justify-content: flex-end;
}
</style>