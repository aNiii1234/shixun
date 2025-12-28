<template>
  <div>
    <h2>药品零售</h2>
    <div style="margin: 20px 0">
      <el-input v-model="searchName" placeholder="请输入药品名称" style="width: 200px; margin-right: 10px" />
      <el-button type="primary" @click="handleSearch">查询</el-button>
      <el-button type="success" @click="handleAdd">药品销售</el-button>
    </div>
    <el-table :data="tableData" border stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="medicineName" label="药品名称" width="150" />
      <el-table-column prop="quantity" label="数量" width="80" />
      <el-table-column prop="unitPrice" label="单价" width="100" />
      <el-table-column prop="totalPrice" label="总价" width="100" />
      <el-table-column prop="patientName" label="患者姓名" width="120" />
      <el-table-column prop="saleDate" label="销售日期" width="180" />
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

    <el-dialog v-model="dialogVisible" title="药品销售" width="500px">
      <el-form :model="form" label-width="100px">
        <el-form-item label="药品">
          <el-select v-model="form.medicineId" placeholder="请选择药品" style="width: 100%" @change="handleMedicineChange">
            <el-option v-for="medicine in medicineList" :key="medicine.id" :label="medicine.name" :value="medicine.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="库存">
          <el-input v-model="currentStock" disabled />
        </el-form-item>
        <el-form-item label="单价">
          <el-input v-model="currentPrice" disabled />
        </el-form-item>
        <el-form-item label="销售数量">
          <el-input-number v-model="form.quantity" :min="1" />
        </el-form-item>
        <el-form-item label="总价">
          <el-input v-model="totalPrice" disabled />
        </el-form-item>
        <el-form-item label="患者姓名">
          <el-input v-model="form.patientName" />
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
import medicineSaleApi from '@/api/medicineSale'
import medicineApi from '@/api/medicine'

export default {
  name: 'MedicineSale',
  data() {
    return {
      tableData: [],
      medicineList: [],
      current: 1,
      size: 10,
      total: 0,
      searchName: '',
      dialogVisible: false,
      form: {},
      currentStock: 0,
      currentPrice: 0
    }
  },
  computed: {
    totalPrice() {
      if (this.form.quantity && this.currentPrice) {
        return (this.form.quantity * this.currentPrice).toFixed(2)
      }
      return '0.00'
    }
  },
  mounted() {
    this.fetchData()
    this.fetchMedicineList()
  },
  methods: {
    fetchData() {
      medicineSaleApi.getPage(this.current, this.size, this.searchName).then(res => {
        this.tableData = res.data.records
        this.total = res.data.total
      })
    },
    fetchMedicineList() {
      medicineApi.getList().then(res => {
        this.medicineList = res.data
      })
    },
    handleMedicineChange() {
      const medicine = this.medicineList.find(m => m.id === this.form.medicineId)
      if (medicine) {
        this.currentStock = medicine.stockQuantity
        this.currentPrice = medicine.unitPrice
        this.form.quantity = 1
      }
    },
    handleSearch() {
      this.current = 1
      this.fetchData()
    },
    handleAdd() {
      this.form = {}
      this.currentStock = 0
      this.currentPrice = 0
      this.dialogVisible = true
    },
    handleSubmit() {
      medicineSaleApi.sale(this.form).then(() => {
        this.$message.success('销售成功')
        this.dialogVisible = false
        this.fetchData()
        this.fetchMedicineList()
      })
    }
  }
}
</script>
