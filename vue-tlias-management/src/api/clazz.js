import request from "@/utils/request";

//分页查询班级数据
export const queryPageApi = (clazzName,startDate,endDate,page,pageSize) => {
    return request.get(`/clazzs?name=${clazzName}&begin=${startDate}&end=${endDate}&page=${page}&pageSize=${pageSize}`)
}

//新增班级
export const addApi = (clazz) => request.post('/clazzs', clazz)

//根据ID查询班级信息
export const queryInfoApi = (id) => request.get(`/clazzs/${id}`)

//修改班级的接口实现
export const updateApi = (clazz) => request.put('/clazzs', clazz)

//删除班级的接口实现
export const deleteApi = (id) => request.delete(`/clazzs/${id}`)

//查询全部班级的接口实现
export const queryAllApi = () => request.get('/clazzs/list')