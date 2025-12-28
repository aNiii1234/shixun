<template>
  <div>
    <h2>挂号记录</h2>
    <div style="margin: 20px 0">
      <el-input v-model="searchName" placeholder="请输入患者姓名" style="width: 200px; margin-right: 10px" />
      <el-button type="primary" @click="handleSearch">查询</el-button>
      <el-button type="success" @click="handleAdd">添加挂号</el-button>
    </div>
    <el-table :data="tableData" border stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="patientName" label="患者姓名" width="120" />
      <el-table-column prop="department" label="科室" width="120" />
      <el-table-column prop="doctor" label="医生" width="120" />
      <el-table-column prop="registrationDate" label="挂号日期" width="120" />
      <el-table-column prop="status" label="状态" width="100" />
      <el-table-column prop="fee" label="挂号费" width="100" />
      <el-table-column label="操作" width="200" fixed="right">
        <template #default="scope">
          <el-button type="primary" size="small" @click="handleEdit(scope.row)">编辑</el-button>
          <el-button type="danger" size="small" @click="handleDelete(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
      v-model:current-page="current"
      v-model:page-size="size"
      :total="total"
      :page-sizes="[10, 20, 50, 100]"
      layout="total, sizes, prev, pager, next, jumper"
      @current-change="fetchData"
      @size-change="fetchData"
      style="margin-top: 20px; text-align: right"
    />

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="500px">
      <el-form :model="form" label-width="100px">
        <el-form-item label="患者">
          <el-select v-model="form.patientId" placeholder="请选择患者" style="width: 100%" @change="handlePatientChange">
            <el-option v-for="patient in patientList" :key="patient.id" :label="patient.name" :value="patient.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="科室">
          <el-input v-model="form.department" />
        </el-form-item>
        <el-form-item label="医生">
          <el-input v-model="form.doctor" />
        </el-form-item>
        <el-form-item label="挂号日期">
          <el-date-picker v-model="form.registrationDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="form.status" style="width: 100%">
            <el-option label="待诊" value="待诊" />
            <el-option label="就诊中" value="就诊中" />
            <el-option label="已完成" value="已完成" />
          </el-select>
        </el-form-item>
        <el-form-item label="挂号费">
          <el-input-number v-model="form.fee" :min="0" :precision="2" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import registrationApi from '@/api/registration'
import patientApi from '@/api/patient'

export default {
  name: 'Registration',
  data() {
    return {
      tableData: [],
      patientList: [],
      current: 1,
      size: 10,
      total: 0,
      searchName: '',
      dialogVisible: false,
      dialogTitle: '',
      form: {}
    }
  },
  mounted() {
    this.fetchData()
    this.fetchPatientList()
  },
  methods: {
    fetchData() {
      registrationApi.getPage(this.current, this.size, this.searchName).then(res => {
        this.tableData = res.data.records
        this.total = res.data.total
      })
    },
    fetchPatientList() {
      patientApi.getList().then(res => {
        this.patientList = res.data
      })
    },
    handlePatientChange() {
      const patient = this.patientList.find(p => p.id === this.form.patientId)
      if (patient) {
        this.form.patientName = patient.name
      }
    },
    handleSearch() {
      this.current = 1
      this.fetchData()
    },
    handleAdd() {
      this.dialogTitle = '添加挂号'
      this.form = { status: '待诊', fee: 10 }
      this.dialogVisible = true
    },
    handleEdit(row) {
      this.dialogTitle = '编辑挂号'
      this.form = { ...row }
      this.dialogVisible = true
    },
    handleSubmit() {
      const apiCall = this.form.id ? registrationApi.update(this.form) : registrationApi.save(this.form)
      apiCall.then(() => {
        this.$message.success(this.form.id ? '更新成功' : '添加成功')
        this.dialogVisible = false
        this.fetchData()
      })
    },
    handleDelete(id) {
      this.$confirm('确定删除该挂号记录吗?', '提示', { type: 'warning' }).then(() => {
        registrationApi.delete(id).then(() => {
          this.$message.success('删除成功')
          this.fetchData()
        })
      })
    }
  }
}
</script>
