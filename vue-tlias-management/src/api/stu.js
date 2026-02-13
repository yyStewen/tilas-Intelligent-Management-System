import request from "@/utils/request";

//学员列表数据条件分页查询
export const queryPageApi = (name, degree, clazzId, page, pageSize) => request.get(`/students?name=${name}&degree=${degree}&clazzId=${clazzId}&page=${page}&pageSize=${pageSize}`)

//新增学员
export const addApi = (stu) => request.post('/students', stu)

//根据ID查询学员信息
export const queryInfoApi = (id) => request.get(`/students/${id}`)

//修改学员信息
export const updateApi = (stu) => request.put('/students', stu)

//删除学员信息
export const deleteApi = (ids) => request.delete(`/students/${ids}`)

//违纪处理
export const handleViolence = (id, score) => request.put(`/students/violation/${id}/${score}`)