import request from "@/utils/request";

//员工性别统计
export const genderCountApi = () => request.get('/report/empGenderData')


//员工职位人数统计
export const positionCountApi = () => request.get('/report/empJobData')

//学员学历统计
export const degreeCountApi = () => request.get('/report/studentDegreeData')


//班级人数统计
export const clazzCountApi = () => request.get('/report/studentCountData')

//日志列表查询
export const logListApi = (page, pageSize) => request.get(`/log/page?page=${page}&pageSize=${pageSize}`)