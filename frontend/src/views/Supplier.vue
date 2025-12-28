<template>
  <div>
    <h2>供应商管理</h2>
    <div style="margin: 20px 0">
      <el-input v-model="searchName" placeholder="请输入供应商名称" style="width: 200px; margin-right: 10px" />
      <el-button type="primary" @click="handleSearch">查询</el-button>
      <el-button type="success" @click="handleAdd">添加供应商</el-button>
    </div>
    <el-table :data="tableData" border stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="name" label="供应商名称" width="200" />
      <el-table-column prop="contactPerson" label="联系人" width="120" />
      <el-table-column prop="phone" label="联系电话" width="150" />
      <el-table-column prop="address" label="地址" />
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
        <el-form-item label="供应商名称">
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="联系人">
          <el-input v-model="form.contactPerson" />
        </el-form-item>
        <el-form-item label="联系电话">
          <el-input v-model="form.phone" />
        </el-form-item>
        <el-form-item label="地址">
          <el-input v-model="form.address" type="textarea" />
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
import supplierApi from '@/api/supplier'

export default {
  name: 'Supplier',
  data() {
    return {
      tableData: [],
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
  },
  methods: {
    fetchData() {
      supplierApi.getPage(this.current, this.size, this.searchName).then(res => {
        this.tableData = res.data.records
        this.total = res.data.total
      })
    },
    handleSearch() {
      this.current = 1
      this.fetchData()
    },
    handleAdd() {
      this.dialogTitle = '添加供应商'
      this.form = {}
      this.dialogVisible = true
    },
    handleEdit(row) {
      this.dialogTitle = '编辑供应商'
      this.form = { ...row }
      this.dialogVisible = true
    },
    handleSubmit() {
      const apiCall = this.form.id ? supplierApi.update(this.form) : supplierApi.save(this.form)
      apiCall.then(() => {
        this.$message.success(this.form.id ? '更新成功' : '添加成功')
        this.dialogVisible = false
        this.fetchData()
      })
    },
    handleDelete(id) {
      this.$confirm('确定删除该供应商吗?', '提示', { type: 'warning' }).then(() => {
        supplierApi.delete(id).then(() => {
          this.$message.success('删除成功')
          this.fetchData()
        })
      })
    }
  }
}
</script>
