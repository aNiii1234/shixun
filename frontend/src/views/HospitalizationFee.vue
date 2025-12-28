<template>
  <div>
    <h2>收费管理</h2>
    <div style="margin: 20px 0">
      <el-input v-model="searchName" placeholder="请输入患者姓名" style="width: 200px; margin-right: 10px" />
      <el-button type="primary" @click="handleSearch">查询</el-button>
      <el-button type="success" @click="handleAdd">添加收费</el-button>
    </div>
    <el-table :data="tableData" border stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="patientName" label="患者姓名" width="120" />
      <el-table-column prop="feeType" label="收费类型" width="120" />
      <el-table-column prop="amount" label="金额" width="100" />
      <el-table-column prop="description" label="描述" width="200" />
      <el-table-column prop="feeDate" label="收费日期" width="120" />
      <el-table-column prop="status" label="状态" width="100">
        <template #default="scope">
          <el-tag :type="scope.row.status === '已缴费' ? 'success' : 'warning'">{{ scope.row.status }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="250" fixed="right">
        <template #default="scope">
          <el-button type="primary" size="small" @click="handleEdit(scope.row)">编辑</el-button>
          <el-button v-if="scope.row.status === '未缴费'" type="success" size="small" @click="handlePay(scope.row.id)">缴费</el-button>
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
        <el-form-item label="收费类型">
          <el-select v-model="form.feeType" style="width: 100%">
            <el-option label="住院费" value="住院费" />
            <el-option label="药费" value="药费" />
            <el-option label="检查费" value="检查费" />
            <el-option label="治疗费" value="治疗费" />
            <el-option label="护理费" value="护理费" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
        <el-form-item label="金额">
          <el-input-number v-model="form.amount" :min="0" :precision="2" />
        </el-form-item>
        <el-form-item label="描述">
          <el-input v-model="form.description" type="textarea" />
        </el-form-item>
        <el-form-item label="收费日期">
          <el-date-picker v-model="form.feeDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="form.status" style="width: 100%">
            <el-option label="未缴费" value="未缴费" />
            <el-option label="已缴费" value="已缴费" />
          </el-select>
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
import hospitalizationFeeApi from '@/api/hospitalizationFee'
import patientApi from '@/api/patient'

export default {
  name: 'HospitalizationFee',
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
      hospitalizationFeeApi.getPage(this.current, this.size, this.searchName).then(res => {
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
      this.dialogTitle = '添加收费'
      this.form = { status: '未缴费' }
      this.dialogVisible = true
    },
    handleEdit(row) {
      this.dialogTitle = '编辑收费'
      this.form = { ...row }
      this.dialogVisible = true
    },
    handleSubmit() {
      const apiCall = this.form.id ? hospitalizationFeeApi.update(this.form) : hospitalizationFeeApi.save(this.form)
      apiCall.then(() => {
        this.$message.success(this.form.id ? '更新成功' : '添加成功')
        this.dialogVisible = false
        this.fetchData()
      })
    },
    handlePay(id) {
      this.$confirm('确定缴费吗?', '提示', { type: 'info' }).then(() => {
        hospitalizationFeeApi.pay(id).then(() => {
          this.$message.success('缴费成功')
          this.fetchData()
        })
      })
    },
    handleDelete(id) {
      this.$confirm('确定删除该收费记录吗?', '提示', { type: 'warning' }).then(() => {
        hospitalizationFeeApi.delete(id).then(() => {
          this.$message.success('删除成功')
          this.fetchData()
        })
      })
    }
  }
}
</script>
