-- 创建数据库
CREATE DATABASE IF NOT EXISTS clinic_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE clinic_system;

-- 患者表
CREATE TABLE IF NOT EXISTS patient (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '患者ID',
    name VARCHAR(50) NOT NULL COMMENT '患者姓名',
    gender VARCHAR(10) NOT NULL COMMENT '性别',
    age INT COMMENT '年龄',
    phone VARCHAR(20) COMMENT '联系电话',
    id_card VARCHAR(18) COMMENT '身份证号',
    address VARCHAR(200) COMMENT '地址',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='患者信息表';

-- 挂号记录表
CREATE TABLE IF NOT EXISTS registration (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '挂号ID',
    patient_id BIGINT NOT NULL COMMENT '患者ID',
    patient_name VARCHAR(50) NOT NULL COMMENT '患者姓名',
    department VARCHAR(50) NOT NULL COMMENT '科室',
    doctor VARCHAR(50) NOT NULL COMMENT '医生',
    registration_date DATE NOT NULL COMMENT '挂号日期',
    registration_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '挂号时间',
    status VARCHAR(20) COMMENT '状态：待诊、就诊中、已完成',
    fee DECIMAL(10,2) DEFAULT 0.00 COMMENT '挂号费',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (patient_id) REFERENCES patient(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='挂号记录表';

-- 供应商表
CREATE TABLE IF NOT EXISTS supplier (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '供应商ID',
    name VARCHAR(100) NOT NULL COMMENT '供应商名称',
    contact_person VARCHAR(50) COMMENT '联系人',
    phone VARCHAR(20) COMMENT '联系电话',
    address VARCHAR(200) COMMENT '地址',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='供应商表';

-- 药品表
CREATE TABLE IF NOT EXISTS medicine (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '药品ID',
    name VARCHAR(100) NOT NULL COMMENT '药品名称',
    specification VARCHAR(50) COMMENT '规格',
    manufacturer VARCHAR(100) COMMENT '生产厂家',
    supplier_id BIGINT COMMENT '供应商ID',
    stock_quantity INT DEFAULT 0 COMMENT '库存数量',
    unit_price DECIMAL(10,2) NOT NULL COMMENT '单价',
    unit VARCHAR(20) COMMENT '单位',
    expiry_date DATE COMMENT '有效期',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (supplier_id) REFERENCES supplier(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='药品表';

-- 药品零售记录表
CREATE TABLE IF NOT EXISTS medicine_sale (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '销售ID',
    medicine_id BIGINT NOT NULL COMMENT '药品ID',
    medicine_name VARCHAR(100) NOT NULL COMMENT '药品名称',
    quantity INT NOT NULL COMMENT '销售数量',
    unit_price DECIMAL(10,2) NOT NULL COMMENT '单价',
    total_price DECIMAL(10,2) NOT NULL COMMENT '总价',
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '销售日期',
    patient_name VARCHAR(50) COMMENT '患者姓名',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (medicine_id) REFERENCES medicine(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='药品零售记录表';

-- 住院收费记录表
CREATE TABLE IF NOT EXISTS hospitalization_fee (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '收费ID',
    patient_id BIGINT NOT NULL COMMENT '患者ID',
    patient_name VARCHAR(50) NOT NULL COMMENT '患者姓名',
    fee_type VARCHAR(50) NOT NULL COMMENT '收费类型：住院费、药费、检查费、治疗费等',
    amount DECIMAL(10,2) NOT NULL COMMENT '金额',
    description VARCHAR(200) COMMENT '描述',
    fee_date DATE NOT NULL COMMENT '收费日期',
    status VARCHAR(20) COMMENT '状态：未缴费、已缴费',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (patient_id) REFERENCES patient(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='住院收费记录表';

-- 插入测试数据
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES
('张三', '男', 35, '13800138001', '110101198801011234', '北京市朝阳区'),
('李四', '女', 28, '13800138002', '110101199301021235', '北京市海淀区'),
('王五', '男', 45, '13800138003', '110101197801031236', '北京市西城区');

INSERT INTO supplier (name, contact_person, phone, address) VALUES
('北京医药公司', '张经理', '010-12345678', '北京市朝阳区'),
('上海医药集团', '李经理', '021-87654321', '上海市浦东新区'),
('广州医药股份', '王经理', '020-11112222', '广州市天河区');

INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES
('阿莫西林胶囊', '0.25g*24粒', '华北制药', 1, 100, 15.00, '盒', '2025-12-31'),
('布洛芬缓释胶囊', '0.3g*20粒', '芬必得', 2, 80, 25.00, '盒', '2026-06-30'),
('感冒灵颗粒', '10g*10袋', '999感冒灵', 3, 150, 12.00, '盒', '2025-08-31'),
('维生素C片', '100mg*100片', '汤臣倍健', 1, 200, 8.00, '瓶', '2026-12-31');

INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES
(1, '张三', '内科', '王医生', CURDATE(), 10.00, '待诊'),
(2, '李四', '外科', '李医生', CURDATE(), 10.00, '就诊中');

INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES
(1, '张三', '住院费', 500.00, '普通病房3天', CURDATE(), '未缴费'),
(2, '李四', '检查费', 200.00, '血常规检查', CURDATE(), '已缴费');
