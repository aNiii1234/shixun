# 诊所管理系统

一个基于 SpringBoot + Vue3 的诊所管理系统，实现患者管理、挂号记录、药品管理、供应商管理、药品零售和收费管理等功能。

## 技术栈

### 后端
- SpringBoot 2.7.18
- MyBatis-Plus 3.5.3.1
- MySQL 8
- JDK 1.8
- Maven 3.9.0

### 前端
- Vue 3
- Element Plus
- Axios
- Vite

## 功能模块

1. **患者管理** - 患者信息的增删改查
2. **挂号记录** - 添加和管理挂号信息
3. **药品管理** - 药品信息管理，包括库存、价格等
4. **供应商管理** - 药品供应商信息管理
5. **药品零售** - 药品销售和结算功能
6. **收费管理** - 住院费用管理和缴费功能

## 项目结构

```
clinic-system/
├── backend/                 # 后端项目
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/clinic/
│   │   │   │   ├── controller/   # 控制器
│   │   │   │   ├── service/      # 服务层
│   │   │   │   ├── mapper/       # 数据访问层
│   │   │   │   ├── entity/       # 实体类
│   │   │   │   ├── common/       # 公共类
│   │   │   │   └── config/       # 配置类
│   │   │   └── resources/
│   │   │       └── application.yml
│   │   └── test/
│   └── pom.xml
├── frontend/                # 前端项目
│   ├── src/
│   │   ├── api/            # API接口
│   │   ├── views/          # 页面组件
│   │   ├── router/         # 路由配置
│   │   ├── utils/          # 工具类
│   │   ├── App.vue
│   │   └── main.js
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
└── database/               # 数据库脚本
    └── clinic_schema.sql
```

## 快速开始

### 1. 数据库配置

创建数据库并导入数据：

```sql
source D:/clinic-system/database/clinic_schema.sql
```

或者直接在 MySQL 中执行 `database/clinic_schema.sql` 文件。

### 2. 后端配置

修改 `backend/src/main/resources/application.yml` 中的数据库连接信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/clinic_system?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    username: root      # 修改为你的数据库用户名
    password: root      # 修改为你的数据库密码
```

### 3. 启动后端

在 backend 目录下执行：

```bash
cd D:/clinic-system/backend
mvn clean install
mvn spring-boot:run
```

或者使用 IDEA 直接运行 `ClinicApplication.java`

后端服务将在 http://localhost:8080 启动

### 4. 启动前端

在 frontend 目录下执行：

```bash
cd D:/clinic-system/frontend
npm install
npm run dev
```

前端服务将在 http://localhost:3000 启动

## API 接口

### 患者管理
- GET /api/patient/page - 分页查询患者
- GET /api/patient/{id} - 获取患者详情
- POST /api/patient - 添加患者
- PUT /api/patient - 更新患者
- DELETE /api/patient/{id} - 删除患者
- GET /api/patient/list - 获取所有患者

### 挂号记录
- GET /api/registration/page - 分页查询挂号记录
- GET /api/registration/{id} - 获取挂号详情
- POST /api/registration - 添加挂号
- PUT /api/registration - 更新挂号
- DELETE /api/registration/{id} - 删除挂号

### 药品管理
- GET /api/medicine/page - 分页查询药品
- GET /api/medicine/{id} - 获取药品详情
- POST /api/medicine - 添加药品
- PUT /api/medicine - 更新药品
- DELETE /api/medicine/{id} - 删除药品
- GET /api/medicine/list - 获取所有药品

### 供应商管理
- GET /api/supplier/page - 分页查询供应商
- GET /api/supplier/{id} - 获取供应商详情
- POST /api/supplier - 添加供应商
- PUT /api/supplier - 更新供应商
- DELETE /api/supplier/{id} - 删除供应商
- GET /api/supplier/list - 获取所有供应商

### 药品零售
- GET /api/medicine-sale/page - 分页查询销售记录
- POST /api/medicine-sale/sale - 药品销售

### 收费管理
- GET /api/hospitalization-fee/page - 分页查询收费记录
- GET /api/hospitalization-fee/{id} - 获取收费详情
- POST /api/hospitalization-fee - 添加收费
- PUT /api/hospitalization-fee - 更新收费
- DELETE /api/hospitalization-fee/{id} - 删除收费
- PUT /api/hospitalization-fee/pay/{id} - 缴费

## 注意事项

1. 确保 MySQL 服务已启动
2. 确保数据库用户名密码配置正确
3. 前端使用 Vite 代理转发请求到后端
4. 后端已配置 CORS 允许跨域访问
5. 数据库包含测试数据，可直接使用

## 开发说明

- 后端端口：8080
- 前端端口：3000
- 数据库端口：3306
- 项目已包含测试数据，可直接运行体验

## 许可证

MIT License
