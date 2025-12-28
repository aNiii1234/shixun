<template>
  <div>
    <h2>药品管理</h2>
    <div style="margin: 20px 0">
      <el-input v-model="searchName" placeholder="请输入药品名称" style="width: 200px; margin-right: 10px" />
      <el-button type="primary" @click="handleSearch">查询</el-button>
      <el-button type="success" @click="handleAdd">添加药品</el-button>
    </div>
    <el-table :data="tableData" border stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="name" label="药品名称" width="150" />
      <el-table-column prop="specification" label="规格" width="120" />
      <el-table-column prop="manufacturer" label="生产厂家" width="150" />
      <el-table-column prop="stockQuantity" label="库存" width="80" />
      <el-table-column prop="unitPrice" label="单价" width="100" />
      <el-table-column prop="unit" label="单位" width="80" />
      <el-table-column prop="expiryDate" label="有效期" width="120" />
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="600px">
      <el-form :model="form" label-width="100px">
        <el-form-item label="药品名称">
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="规格">
          <el-input v-model="form.specification" />
        </el-form-item>
        <el-form-item label="生产厂家">
          <el-input v-model="form.manufacturer" />
        </el-form-item>
        <el-form-item label="供应商">
          <el-select v-model="form.supplierId" placeholder="请选择供应商" style="width: 100%">
            <el-option v-for="supplier in supplierList" :key="supplier.id" :label="supplier.name" :value="supplier.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="库存数量">
          <el-input-number v-model="form.stockQuantity" :min="0" />
        </el-form-item>
        <el-form-item label="单价">
          <el-input-number v-model="form.unitPrice" :min="0" :precision="2" />
        </el-form-item>
        <el-form-item label="单位">
          <el-input v-model="form.unit" />
        </el-form-item>
        <el-form-item label="有效期">
          <el-date-picker v-model="form.expiryDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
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
import medicineApi from '@/api/medicine'
import supplierApi from '@/api/supplier'

export default {
  name: 'Medicine',
  data() {
    return {
      tableData: [],
      supplierList: [],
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
    this.fetchSupplierList()
  },
  methods: {
    fetchData() {
      medicineApi.getPage(this.current, this.size, this.searchName).then(res => {
        this.tableData = res.data.records
        this.total = res.data.total
      })
    },
    fetchSupplierList() {
      supplierApi.getList().then(res => {
        this.supplierList = res.data
      })
    },
    handleSearch() {
      this.current = 1
      this.fetchData()
    },
    handleAdd() {
      this.dialogTitle = '添加药品'
      this.form = { unit: '盒' }
      this.dialogVisible = true
    },
    handleEdit(row) {
      this.dialogTitle = '编辑药品'
      this.form = { ...row }
      this.dialogVisible = true
    },
    handleSubmit() {
      const apiCall = this.form.id ? medicineApi.update(this.form) : medicineApi.save(this.form)
      apiCall.then(() => {
        this.$message.success(this.form.id ? '更新成功' : '添加成功')
        this.dialogVisible = false
        this.fetchData()
      })
    },
    handleDelete(id) {
      this.$confirm('确定删除该药品吗?', '提示', { type: 'warning' }).then(() => {
        medicineApi.delete(id).then(() => {
          this.$message.success('删除成功')
          this.fetchData()
        })
      })
    }
  }
}
</script>
