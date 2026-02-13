<script setup>
import {ref, watch,onMounted} from 'vue'
import {queryPageApi,addApi ,queryInfoApi,updateApi,deleteApi} from '@/api/clazz.js'
import {queryAllEmpApi} from "@/api/emp";
import {ElMessage, ElMessageBox} from "element-plus";


//查询表格
const clazzQueryForm = ref({
  clazzName: '',
  queryDateRange: [],
  startDate: '',
  endDate: ''
})

//监听获取开始日期和结束日期
watch(() => clazzQueryForm.value.queryDateRange, (newValue) => {
  if(newValue.length === 2) {
    clazzQueryForm.value.startDate = newValue[0]
    clazzQueryForm.value.endDate = newValue[1]
  } else {
    clazzQueryForm.value.startDate = ''
    clazzQueryForm.value.endDate = ''
  }
})


onMounted(async () => {
  search()
  //加载所有员工（班主任）的数据到班主任列表
  const result = await queryAllEmpApi();
  if(result.code){
    masters.value = result.data
  }
})

const search= async () => {
  // 处理查询逻辑
  console.log('Search:', clazzQueryForm.value)
  const result = await queryPageApi(clazzQueryForm.value.clazzName, clazzQueryForm.value.startDate, clazzQueryForm.value.endDate, currentPage.value, pageSize.value);
  if(result.code){
    clazzTableData.value = result.data.rows
    total.value = result.data.total
  }
}
//清空表格
const clearQueryForm = () => {
  clazzQueryForm.value = {
    clazzName: '',
    queryDateRange: [],
    startDate: '',
    endDate: ''
  }
  search()
}



//班级表格的数据
const clazzTableData = ref([])


//分页配置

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


//新增班级/修改班级的表单标题
const formTitle = ref('')

//新增班级的表单数据模型
const clazzForm = ref({
  name:'',
  room: '',
  beginDate: '',
  endDate: '',
  masterId: '',
  subject: ''
})
const dialogFormVisible = ref(false)
const formLabelWidth = '140px'
//学科列表数据 学科, 1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6:嵌入式
const subjects=ref([
  {name:'java', value:1},
  {name:'前端', value:2},
  {name:'大数据', value:3},
  {name:'Python', value:4},
  {name:'Go', value:5},
  {name:'嵌入式', value:6}
])

//班主任列表数据。班主任就是公司员工
const masters=ref([])

//保存班级信息的save函数
const save = async () => {
  clazzAddFormRef.value.validate(async (valid) => {
    if(valid){

      //根据是否有id判断执行修改还是新增
      let result;
      if(clazzForm.value.id){ //修改
        result = await updateApi(clazzForm.value);
      }else { //新增
        result = await addApi(clazzForm.value);
      }
      if(result.code){
        ElMessage.success('保存信息成功')
        dialogFormVisible.value = false
        search()
      }else{
        ElMessage.error(result.message)
      }
    }else{
      ElMessage.error('表单校验不通过')
    }
  })
}

//添加班级函数，打开对话框
const addClazz = () => {
  dialogFormVisible.value= true
  formTitle.value = '新增班级'
  //清空表单内容和提示校验信息
  clazzForm.value = {
    name:'',
    room: '',
    beginDate: '',
    endDate: '',
    masterId: '',
    subject: ''
  }

  if(clazzAddFormRef.value){
    clazzAddFormRef.value.resetFields()
  }
}

//表单校验的规则
const clazzAddFormRef = ref(null)
const rules = ref({
  name: [
    { required: true, message: '请输入班级名称', trigger: 'blur' },
    { min: 4, max: 30, message: '长度在 4 到 30 个字符', trigger: 'blur' },
    { pattern: /^[a-zA-Z0-9\u4e00-\u9fa5]+$/, message: '班级名称非法', trigger: 'blur' }
  ],
  room: [
    { min: 1, max: 20, message: '长度在 1 到 20 个字符', trigger: 'blur' }
  ],
  // 移除 type: 'date'，因为 value-format 返回的是字符串
  beginDate: [
    { required: true, message: '请选择开课时间', trigger: 'change' }
  ],
  endDate: [
    { required: true, message: '请选择结课时间', trigger: 'change' },
    {
      validator: (rule, value, callback) => {
        // 修正逻辑：结课日期需大于开课日期
        if (clazzForm.value.beginDate && value && value < clazzForm.value.beginDate) {
          callback(new Error('结课时间不能早于开课时间'))
        } else {
          callback()
        }
      },
      trigger: 'change'
    }
  ],
  // 学科：移除 type: 'number'，改用更稳健的非空判断
  subject: [
    {
      required: true,
      validator: (rule, value, callback) => {
        if (value === '' || value === undefined || value === null) {
          callback(new Error('请选择学科'));
        } else {
          callback();
        }
      },
      trigger: 'change'
    }
  ]
})


const editClazz = async (id) => {
  const result = await queryInfoApi(id)
  formTitle.value = '修改班级'
  if(result.code){
    dialogFormVisible.value = true
    clazzForm.value = result.data
  }
}

//删除班级的操作
const deleteClazz = async (id) => {
  // 删除班级时, 需要弹出一个确认框, 如果是确认, 则删除班级
  ElMessageBox.confirm('此操作将永久删除该班级, 是否继续?', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    // 删除班级
    const result = await deleteApi(id)
    if(result.code){
      ElMessage.success('删除成功')
      search()
    }
    else{
      ElMessage.error(result.msg)
    }
  })
}
</script>

<template>
  <h1>班级管理</h1>
  <br><br>

  <div>
    <el-form :inline="true" :model="clazzQueryForm" class="demo-form-inline">
      <el-form-item label="班级名称">
        <el-input v-model="clazzQueryForm.clazzName" placeholder="班级名称" clearable />
      </el-form-item>
      <el-form-item label="日期范围">
        <el-date-picker placeholder="选择日期范围"
            v-model="clazzQueryForm.queryDateRange"
            type="daterange"
            range-separator="到"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
            value-format="YYYY-MM-DD"
            >
        </el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button type="info" @click="clearQueryForm">清空</el-button>
      </el-form-item>
    </el-form>
  </div>


  <div>
    <el-button type="primary" @click="addClazz">+ 添加班级</el-button>
  </div>
  <br><br>

  <div>
    <el-table :data="clazzTableData" border style="width: 100%">
      <el-table-column prop="id" label="序号" width="180" />
      <el-table-column prop="name" label="班级名称" width="180" />
      <el-table-column prop="room" label="教室" width="180" />
      <el-table-column prop="masterName" label="班主任" width="180" />
      <el-table-column prop="beginDate" label="开课时间" width="180" />
      <el-table-column prop="endDate" label="结束时间" width="180" />

      <el-table-column prop="status" label="状态" width="180" />
      <el-table-column prop="updateTime" label="最后操作时间" width="180" />
      <el-table-column label="操作" width="180">
        <template #default="scope">
          <el-button type="primary" size="mini" @click="editClazz(scope.row.id)">编辑</el-button>
          <el-button type="danger" size="mini" @click="deleteClazz(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>

    </el-table>
    <br>

    <el-pagination
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[5,10, 20, 30, 40]"
        layout="total, sizes, prev, pager, next, jumper"
        :total="total"
    >
    </el-pagination>

  </div>

  <!--新增/修改班级的表单 -->
  <div>

    <el-dialog v-model="dialogFormVisible" :title="formTitle" width="500">

      <el-form :model="clazzForm" ref="clazzAddFormRef" :rules="rules" label-width="140px">
        <el-form-item label="班级名称" :label-width="formLabelWidth" prop="name">
          <el-input v-model="clazzForm.name" autocomplete="off" placeholder="请输入班级名称"/>
        </el-form-item>
        <el-form-item label="班级教室" :label-width="formLabelWidth" prop="room">
          <el-input v-model="clazzForm.room" autocomplete="off" placeholder="请输入班级教室"/>
        </el-form-item>
        <el-form-item label="开课时间" :label-width="formLabelWidth" prop="beginDate">
          <el-date-picker value-format="YYYY-MM-DD" placeholder="选择开课时间" v-model="clazzForm.beginDate" autocomplete="off" />
        </el-form-item>
        <el-form-item label="结课时间" :label-width="formLabelWidth"  prop="endDate">
          <el-date-picker value-format="YYYY-MM-DD" placeholder="选择结课时间" v-model="clazzForm.endDate" autocomplete="off" />
        </el-form-item>
        <el-form-item label="班主任" :label-width="formLabelWidth"  prop="masterId">
          <el-select v-model="clazzForm.masterId" placeholder="选择班主任">
            <el-option v-for="master in masters" :key="master.id" :label="master.name" :value="master.id">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="学科" :label-width="formLabelWidth"  prop="subject">
          <el-select v-model="clazzForm.subject" placeholder="请选择学科">
            <el-option v-for="subject in subjects" :key="subject.value" :label="subject.name" :value="subject.value" >
            </el-option>
          </el-select>

        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="dialogFormVisible = false">Cancel</el-button>
          <el-button type="primary" @click="save">
            Confirm
          </el-button>
        </div>
      </template>
    </el-dialog>

  </div>


</template>

<style scoped>

</style>