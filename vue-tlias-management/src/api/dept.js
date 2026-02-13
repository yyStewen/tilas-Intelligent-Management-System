import request from "@/utils/request.js";

//查询全部
export const queryAllApi=()=>  request.get('/depts')
    


//新增
export const addApi=(dept)=>  request.post('/depts',dept)

//修改

//第一步，查询回显
//根据ID查询
export const queryInfoApi = (id) => request.get(`/depts/${id}`)

//修改部门
export const updateDeptApi = (data) => request.put('/depts', data)

//删除部门
//删除部门
export const deleteDeptByIdApi = (id) => request.delete(`/depts?id=${id}`)


