<script setup>
import {ref,onMounted} from "vue";
import {queryAllApi} from "@/api/clazz";
import {queryPageApi,addApi,queryInfoApi,updateApi,deleteApi,handleViolence} from "@/api/stu";
import {ElMessage,ElMessageBox} from "element-plus";
//学院查询的表单数据模型
const stuQueryForm = ref({
  name: '',
  degree: '',
  clazzId: ''
})

const clearQueryInfo = ()=>{
  stuQueryForm.value = {
    name: '',
    degree: '',
    clazzId: ''
  }
}

//学历列表：学历(1:初中,2:高中,3:大专,4:本科,5:硕士,6:博士)
const degrees=ref([
    {name:'初中', value:1},
    {name:'高中', value:2},
    {name:'大专', value:3},
    {name:'本科', value:4},
    {name:'硕士', value:5},
    {name:'博士', value:6}
])
//班级列表
const clazzList=ref([])

onMounted(
    async ()=>{
      search()
      //查询班级列表
      const result = await queryAllApi()
      if(result.code){
        clazzList.value = result.data
      }
    }
)

const stuTableData=ref([

])

const search = async () => {
  const result=await queryPageApi(stuQueryForm.value.name,stuQueryForm.value.degree,stuQueryForm.value.clazzId,currentPage.value,pageSize.value)
  if(result.code){
    stuTableData.value = result.data.rows
    total.value = result.data.total
  }
}

//分页相关数据模型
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

//添加/修改学生的对话框表单数据模型
const stuFormRef=ref(null)
const stuForm = ref(
    {
      name: '',
      no: '',
      gender: '',
      phone: '',
      idCard: '',
      isCollege: '',
      address: '',
      degree: '',
      graduationDate: '',
      clazzId: ''
    }
)
//控制弹窗
const dialogFormVisible = ref(false)
const dialogTitle = ref('新增员工')
const genders=ref([
  {name:'男', value:1},
  {name:'女', value:2}
])
//添加学员
const addStudent = () => {
  dialogFormVisible.value = true
  dialogTitle.value = '新增学员'

    
  //清空表单内容及校验提示信息
  stuForm.value = {
    name: '',
    no: '',
    gender: '',
    phone: '',
    idCard: '',
    isCollege: '',
    address: '',
    degree: '',
    graduationDate: '',
    clazzId: ''
  }
  if(stuFormRef.value){
      stuFormRef.value.resetFields()
  }
}

//保存学员的操作
const save=async () => {
  stuFormRef.value.validate(async valid=>{
    if(valid){

      let result;
      if(stuForm.value.id){ //修改
        result = await updateApi(stuForm.value);
      }else { //新增
        result = await addApi(stuForm.value);
      }

      
      if(result.code){
        ElMessage.success('操作成功')
        dialogFormVisible.value = false
        search()
      }else{
        ElMessage.error(result.msg)
      }
    }else{
      ElMessage.error('表单校验失败')
    }
  })
  
}

//保存学员的表单校验规则
const stuRules = ref({
  name: [
    { required: true, message: '姓名不能为空', trigger: 'blur' },
    { min: 2, max: 10, message: '姓名长度为2-10个字符', trigger: 'blur' },
    { pattern: /^[\u4e00-\u9fa5a-zA-Z]+$/, message: '姓名只能包含汉字和字母', trigger: 'blur' }
  ],
  no: [
    { required: true, message: '学号不能为空', trigger: 'blur' },
    { pattern: /^[a-zA-Z0-9]{10}$/, message: '学号必须为10位数字或字母', trigger: 'blur' }
  ],
  gender: [
    { required: true, message: '请选择性别', trigger: 'change' }
  ],
  phone: [
    { required: true, message: '手机号不能为空', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '手机号码非法', trigger: 'blur' }
  ],
  idCard: [
    { required: true, message: '身份证号不能为空', trigger: 'blur' },
    { pattern: /^[1-9]\d{5}(18|19|20)\d{2}(0[1-9]|1[0-2])(0[1-9]|[12]\d|3[01])\d{3}[\dXx]$/, message: '身份证号非法', trigger: 'blur' }
  ],
  isCollege: [
    { required: true, message: '请选择是否为院校学员', trigger: 'change' }
  ],
  address: [
    { max: 100, message: '联系地址不能超过100个字符', trigger: 'blur' }
  ],
  clazzId: [
    { required: true, message: '请选择班级', trigger: 'change' }
  ]

})

//编辑操作
//打开弹窗，查询回显
const editStu = async (id) => {
  const result= await queryInfoApi(id)
  dialogTitle.value='修改学员'
  if(result.code){
    dialogFormVisible.value=true;
    stuForm.value=result.data;

  }
   if(stuFormRef.value){
      stuFormRef.value.resetFields()
  }

}

//删除学员
//根据id删除
//删除员工
const deleteById = (id) => {
  //弹出确认框
  ElMessageBox.confirm('您确认删除该学员吗?','提示',
    { confirmButtonText: '确认',cancelButtonText: '取消',type: 'warning'}
  ).then(async () => { //确认
    const result = await deleteApi(id);
    if(result.code){
      ElMessage.success('删除成功');
      search();
    }else{
      ElMessage.error(result.msg);
    }
  }).catch(() => { //取消
    ElMessage.info('您已取消删除');
  })
}


//记录勾选的员工的id
const selectedIds = ref([]);
//复选框勾选发生变化时触发 - selection: 当前选中的记录 (数组)
const handleSelectionChange = (selection) => {
  selectedIds.value = selection.map( item => item.id);
}

//批量删除
const deleteByIds = () => {
  //弹出确认框
  ElMessageBox.confirm('您确认删除该员工吗?','提示',
    { confirmButtonText: '确认',cancelButtonText: '取消',type: 'warning'}
  ).then(async () => { //确认
    if(selectedIds.value && selectedIds.value.length > 0){
      const result = await deleteApi(selectedIds.value);
      if(result.code){
        ElMessage.success('删除成功');
        search();
      }else{
        ElMessage.error(result.msg);
      }
    }else {
      ElMessage.info('您没有选择任何要删除的数据');
    }
  }).catch(() => { //取消
    ElMessage.info('您已取消删除');
  })
}

//违反纪律管理
const handleStudentViolence =async (id) => {
  ElMessageBox.prompt('违纪扣分', '学员违纪处理', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    inputPattern:
    //非零正数
      /^[1-9]\d*$/,
    inputErrorMessage: '扣分必须为非零正数',
  })
    .then(async ({ value }) => {
      const result = await handleViolence(id,value);
      if(result.code){
        ElMessage.success('扣分成功');
        search();
      }else{
        ElMessage.error(result.msg);
      }
    })
    .catch(() => {
      ElMessage({
        type: 'info',
        message: '操作取消',
      })
    })
}

</script>

<template>
  <h1>学员管理</h1>

  <br><br>

  <div>
    <el-form :inline="true" :model="stuQueryForm" class="demo-form-inline" >
      
      <el-form-item label="姓名">
        <el-input v-model="stuQueryForm.name" placeholder="学员姓名" clearable />
      </el-form-item>
      <el-form-item label="最高学历">
        <el-select v-model="stuQueryForm.degree" placeholder="请选择学历">
          <el-option v-for="degree in degrees" :key="degree.value" :label="degree.name" :value="degree.value"></el-option>
        </el-select>
      </el-form-item>

      <el-form-item label="所属班级">
        <el-select v-model="stuQueryForm.clazzId" placeholder="请选择班级">
          <el-option v-for="clazz in clazzList" :key="clazz.id" :label="clazz.name" :value="clazz.id"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button type="info" @click="clearQueryInfo">清空</el-button>
      </el-form-item>
    </el-form>
  </div>
<br><br>
  <div>
    <el-button type="primary" @click="addStudent">+ 添加学员</el-button>
    <el-button type="danger" @click="deleteByIds">- 批量删除</el-button>
  </div>
<br><br>
  <div>
    <el-table :data="stuTableData" border style="width: 100%" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column prop="name" label="姓名" width="100" />
      <el-table-column prop="no" label="学号" width="180" />
      <el-table-column prop="clazzName" label="班级" width="180" />
      <el-table-column prop="gender" label="性别" width="100" >
        <template #default="scope">
          {{ scope.row.gender == 1 ? '男' : '女' }}
        </template>
      </el-table-column>


      <el-table-column prop="phone" label="手机号" width="180" />
      <el-table-column prop="degree" label="最高学历" width="100" >
        <template #default="scope">
          {{ scope.row.degree == 1 ? '初中' : scope.row.degree == 2 ? '高中' : scope.row.degree == 3 ? '大专' : scope.row.degree == 4 ? '本科' : scope.row.degree == 5 ? '硕士' : '博士' }}
        </template>
      </el-table-column>

      <el-table-column prop="violationCount" label="违纪次数" width="100" />
      <el-table-column prop="violationScore" label="违纪扣分" width="100" />
      <el-table-column prop="updateTime" label="最后操作时间" width="180" />
      <el-table-column label="操作">
        <template #default="scope">
          <el-button type="primary" size="mini" @click="editStu(scope.row.id)">编辑</el-button>
          <el-button type="warning" size="mini" @click="handleStudentViolence(scope.row.id)">违纪</el-button>
          <el-button type="danger" size="mini" @click="deleteById(scope.row.id)">删除</el-button>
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

  <el-dialog v-model="dialogFormVisible" :title="dialogTitle"  >
    <el-form :model="stuForm" :rules="stuRules" ref="stuFormRef" label-width="100px">
      <!-- 基本信息 -->
      <!-- 第一行 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="姓名" prop="name">
            <el-input v-model="stuForm.name" placeholder="请输入学员姓名"></el-input>
          </el-form-item>
        </el-col>

        <el-col :span="12">
          <el-form-item label="学号" prop="no">
            <el-input v-model="stuForm.no" placeholder="请输入学号"></el-input>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 第二行 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="性别" prop="gender">
            <el-select v-model="stuForm.gender" placeholder="请选择性别" style="width: 100%;">
              <el-option v-for="gender in genders"
                         :key="gender.name" :label="gender.name"
                         :value="gender.value"></el-option>
            </el-select>
          </el-form-item>
        </el-col>

        <el-col :span="12">
          <el-form-item label="手机号" prop="phone">
            <el-input v-model="stuForm.phone" placeholder="请输入学员手机号"></el-input>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 第三行 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="身份证号" prop="idCard">
            <el-input v-model="stuForm.idCard" placeholder="请输入学员身份证号" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="是否院校学员" prop="isCollege">
           <el-select v-model="stuForm.isCollege" style="width: 100%;">
             <el-option label="是" value="1"></el-option>
              <el-option label="否" value="0"></el-option>
           </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 第四行 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="联系地址" prop="address">
            <el-input v-model="stuForm.address" placeholder="请输入学员联系地址" style="width: 100%;"/>

          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="最高学历" prop="degree">
            <el-select v-model="stuForm.degree" placeholder="请选择学历" style="width: 100%;">
              <el-option v-for="degree in degrees"
                         :key="degree.name" :label="degree.name"
                         :value="degree.value"></el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <!-- 第五行 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="毕业时间" prop="graduationDate">
            <el-date-picker v-model="stuForm.graduationDate" type="date" placeholder="请选择毕业时间" style="width: 100%;"></el-date-picker>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="班级" prop="clazzId">
            <el-select v-model="stuForm.clazzId" placeholder="请选择班级" style="width: 100%;">
              <el-option v-for="clazz in clazzList"
                         :key="clazz.id" :label="clazz.name"
                         :value="clazz.id"></el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>







    </el-form>
    <!-- 底部按钮 -->
    <template #footer>
        <span class="dialog-footer">
          <el-button @click="dialogFormVisible = false">取消</el-button>
          <el-button type="primary" @click="save">保存</el-button>
        </span>
    </template>
  </el-dialog>




</template>

<style scoped>

</style>