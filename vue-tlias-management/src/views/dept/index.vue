<script setup>
import {onMounted, reactive, ref} from "vue";
//import axios from "axios";
import {queryAllApi,addApi,queryInfoApi,updateDeptApi,deleteDeptByIdApi} from "@/api/dept.js";
import {ElMessage, ElMessageBox} from "element-plus";

const deptList= ref([]);

const search = async () => {
  const res=await queryAllApi()
  if(res.code){
    deptList.value = res.data
  }
}

onMounted(()=>{
  search()
})

//dialog对话框
const dialogFormVisible=ref(false)
const formTitle=ref('')

const dept=ref({name:''})

const save=async()=> {
  //先进行表单校验
  if(!deptFormRef.value){
    return;
  }
  // 提交表单
  let result = null;

  deptFormRef.value.validate(async (valid)=>{//valid是否校验通过
    if(valid){
      if(dept.value.id){
        result = await updateDeptApi(dept.value) // 修改
      }else {
        result = await addApi(dept.value) // 新增
      }
      if(result.code){
        //提示信息
        ElMessage.success("操作成功！")
        //关闭对话框
        dialogFormVisible.value=false
        //查询 search()
        search()
      }else{
        ElMessage.error(result.msg)
      }
    }else{
      ElMessage.error("表单校验不通过")
    }

  })

}

const addDept=()=>{
  dialogFormVisible.value=true
  formTitle.value='新增部门'
  dept.value={name:''}
  //重置表单校验规则-提示信息
  if(deptFormRef.value){
    deptFormRef.value.resetFields()
  }

}


//表单校验
const rules = reactive({
  name: [
    { required: true, message: '部门名称必填', trigger: 'blur' },//鼠标离焦
    { min: 2, max: 10, message: '部门长度必须在2到10之间', trigger: 'blur' },
  ]
})

const deptFormRef=ref()


// 编辑部门 - 根据ID查询回显数据
const handleEdit = async (id) => {

  console.log(`Edit item with ID ${id}`);
  formTitle.value = '修改部门'
  dialogFormVisible.value = true
  dept.value = {name: ''}
  if(deptFormRef.value){
    deptFormRef.value.resetFields()
  }
  const result = await queryInfoApi(id)
  if(result.code){
    dept.value = result.data
  }
};

// 删除部门 - 根据ID删除部门
const handleDelete = (id) => {
  console.log(`Delete item with ID ${id}`);
  //删除部门时, 需要弹出一个确认框, 如果是确认, 则删除部门
  ElMessageBox.confirm('此操作将永久删除该部门, 是否继续?', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    // 删除部门
    const result = await deleteDeptByIdApi(id)
    if(result.code){
      ElMessage.success('删除成功')
      search()
    }
    else{
      ElMessage.error(result.msg)
    }
  })
};
</script>

<template>
  <h1>部门管理</h1>
  <div style="margin: 20px 20px">
    <el-button type="primary" @click="addDept">+ 新增部门</el-button>
  </div>

  <el-table :data="deptList" border style="width: 100%" >
    <el-table-column prop="id" label="序号" width="100" align="center"/>
    <el-table-column prop="name" label="部门名称" width="280" align="center"/>
    <el-table-column prop="createTime" label="最后操作时间" width="480" align="center"/>
    <el-table-column label="操作" align="center" #default="scope">
      <el-button type="primary" @click="handleEdit(scope.row.id)">修改</el-button>
      <el-button type="danger" @click="handleDelete(scope.row.id)">删除</el-button>
    </el-table-column>
  </el-table>
  <!--对话框 -->
  <el-dialog v-model="dialogFormVisible" :title="formTitle" width="500">
    <el-form :model="dept" :rules="rules" ref="deptFormRef">
      <el-form-item label="部门名称" :label-width="80" prop="name">
        <el-input v-model="dept.name" autocomplete="off" />
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button @click="dialogFormVisible = false">取消</el-button>
        <el-button type="primary" @click="save">
          确定
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<style scoped>

</style>
