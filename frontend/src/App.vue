<template>
  <div id="app">
    <el-container style="height: 100vh">
      <el-aside width="200px" style="background-color: #304156">
        <div style="color: white; font-size: 20px; font-weight: bold; padding: 20px; text-align: center">
          诊所管理系统
        </div>
        <el-menu
          :default-active="activeMenu"
          router
          background-color="#304156"
          text-color="#bfcbd9"
          active-text-color="#409EFF"
        >
          <el-menu-item index="/patient">
            <el-icon><User /></el-icon>
            <span>患者管理</span>
          </el-menu-item>
          <el-menu-item index="/registration">
            <el-icon><Document /></el-icon>
            <span>挂号记录</span>
          </el-menu-item>
          <el-menu-item index="/medicine">
            <el-icon><Medicine /></el-icon>
            <span>药品管理</span>
          </el-menu-item>
          <el-menu-item index="/supplier">
            <el-icon><Van /></el-icon>
            <span>供应商管理</span>
          </el-menu-item>
          <el-menu-item index="/medicine-sale">
            <el-icon><ShoppingCart /></el-icon>
            <span>药品零售</span>
          </el-menu-item>
          <el-menu-item index="/hospitalization-fee">
            <el-icon><Money /></el-icon>
            <span>收费管理</span>
          </el-menu-item>
        </el-menu>
      </el-aside>
      <el-main>
        <router-view />
      </el-main>
    </el-container>
  </div>
</template>

<script>
export default {
  name: 'App',
  computed: {
    activeMenu() {
      return this.$route.path
    }
  }
}
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

#app {
  font-family: 'Microsoft YaHei', Arial, sans-serif;
}
</style>
