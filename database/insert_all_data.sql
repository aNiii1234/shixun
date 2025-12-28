USE clinic_system;

-- 患者数据
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('李四', '女', 28, '13800138002', '110101199301021235', '北京市海淀区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('王五', '男', 45, '13800138003', '110101197801031236', '北京市西城区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('赵六', '女', 52, '13900001111', '110101197205111234', '北京市东城区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('孙七', '男', 23, '13900002222', '110101200105123456', '北京市丰台区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('周八', '女', 67, '13900003333', '110101195710151234', '北京市石景山区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('吴九', '男', 41, '13900004444', '110101198302201234', '北京市门头沟区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('郑十', '女', 18, '13900005555', '110101200612251234', '北京市房山区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('钱十一', '男', 55, '13900006666', '110101196905101234', '北京市通州区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('陈十二', '女', 30, '13900007777', '110101199408081234', '北京市顺义区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('楚十三', '男', 39, '13900008888', '110101198503151234', '北京市昌平区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('卫十四', '女', 26, '13900009999', '110101199811201234', '北京市大兴区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('蒋十五', '男', 48, '13900001010', '110101197607051234', '北京市怀柔区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('沈十六', '女', 33, '13900001112', '110101199101301234', '北京市平谷区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('韩十七', '男', 61, '13900001213', '110101196304181234', '北京市密云区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('杨十八', '女', 22, '13900001314', '110101200201011234', '北京市延庆区');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('朱十九', '男', 43, '13900001415', '110101198111111234', '北京市朝阳区望京');
INSERT INTO patient (name, gender, age, phone, id_card, address) VALUES ('秦二十', '女', 36, '13900001516', '110101198812121234', '北京市海淀区中关村');

-- 供应商数据
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('北京医药公司', '张经理', '010-12345678', '北京市朝阳区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('上海医药集团', '李经理', '021-87654321', '上海市浦东新区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('广州医药股份', '王经理', '020-11112222', '广州市天河区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('天津药业集团', '刘经理', '022-55556666', '天津市滨海新区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('重庆医药股份', '陈经理', '023-77778888', '重庆市渝北区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('深圳康泰生物', '黄经理', '0755-33334444', '深圳市南山区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('成都地奥集团', '周经理', '028-88889999', '成都市高新区');
INSERT INTO supplier (name, contact_person, phone, address) VALUES ('南京医药', '吴经理', '025-66667777', '南京市江宁区');

-- 药品数据
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('阿莫西林胶囊', '0.25g*24粒', '华北制药', 1, 100, 15.00, '盒', '2025-12-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('布洛芬缓释胶囊', '0.3g*20粒', '芬必得', 2, 80, 25.00, '盒', '2026-06-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('感冒灵颗粒', '10g*10袋', '999感冒灵', 3, 150, 12.00, '盒', '2025-08-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('维生素C片', '100mg*100片', '汤臣倍健', 1, 200, 8.00, '瓶', '2026-12-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('头孢拉定胶囊', '0.25g*24粒', '白云山制药', 4, 120, 18.50, '盒', '2025-10-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('罗红霉素片', '150mg*12片', '扬子江药业', 5, 90, 22.00, '盒', '2026-03-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('奥美拉唑肠溶胶囊', '20mg*14粒', '阿斯利康', 6, 85, 35.00, '盒', '2026-08-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('阿司匹林肠溶片', '100mg*30片', '拜耳', 7, 200, 12.50, '盒', '2027-01-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('硝苯地平缓释片', '30mg*7片', '拜耳', 7, 150, 28.00, '盒', '2026-05-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('二甲双胍片', '0.5g*24片', '中美施贵宝', 8, 180, 15.50, '盒', '2025-11-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('甲硝唑片', '0.2g*21片', '华中药业', 4, 220, 6.00, '瓶', '2026-02-28');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('阿奇霉素分散片', '0.25g*6片', '辉瑞', 5, 75, 32.00, '盒', '2026-09-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('蒙脱石散', '3g*10袋', '思密达', 6, 130, 18.00, '盒', '2027-03-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('开喉剑喷雾剂', '15ml', '贵州百灵', 7, 95, 38.00, '瓶', '2026-04-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('连花清瘟胶囊', '0.35g*24粒', '以岭药业', 8, 250, 16.00, '盒', '2026-07-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('藿香正气水', '10ml*10支', '太极集团', 4, 160, 12.00, '盒', '2025-12-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('布洛芬混悬液', '30ml', '美林', 5, 110, 29.00, '瓶', '2026-01-31');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('对乙酰氨基酚片', '0.5g*10片', '泰诺', 6, 300, 8.50, '盒', '2026-06-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('复方甘草片', '100片', '人福医药', 7, 140, 15.00, '瓶', '2025-09-30');
INSERT INTO medicine (name, specification, manufacturer, supplier_id, stock_quantity, unit_price, unit, expiry_date) VALUES ('六味地黄丸', '360丸', '仲景药业', 8, 170, 45.00, '瓶', '2027-02-28');

-- 挂号记录
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (1, '张三', '内科', '王医生', CURDATE(), 10.00, '待诊');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (2, '李四', '外科', '李医生', CURDATE(), 10.00, '就诊中');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (3, '赵六', '内科', '张医生', '2024-12-20', 10.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (4, '孙七', '外科', '刘医生', '2024-12-25', 10.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (5, '周八', '内科', '张医生', CURDATE(), 10.00, '就诊中');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (6, '吴九', '骨科', '陈医生', CURDATE(), 10.00, '待诊');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (7, '郑十', '儿科', '李医生', '2024-12-26', 10.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (8, '钱十一', '眼科', '赵医生', CURDATE(), 15.00, '就诊中');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (9, '陈十二', '妇科', '孙医生', '2024-12-24', 10.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (10, '楚十三', '内科', '张医生', CURDATE(), 10.00, '待诊');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (11, '卫十四', '口腔科', '周医生', '2024-12-25', 20.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (12, '蒋十五', '中医科', '吴医生', CURDATE(), 10.00, '就诊中');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (13, '沈十六', '皮肤科', '郑医生', '2024-12-26', 10.00, '已完成');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (14, '韩十七', '内科', '张医生', CURDATE(), 10.00, '待诊');
INSERT INTO registration (patient_id, patient_name, department, doctor, registration_date, fee, status) VALUES (15, '杨十八', '外科', '刘医生', '2024-12-23', 10.00, '已完成');

-- 住院收费记录
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (1, '张三', '住院费', 500.00, '普通病房3天', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (2, '李四', '检查费', 200.00, '血常规检查', CURDATE(), '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (3, '赵六', '住院费', 1500.00, '普通病房7天', '2024-12-20', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (3, '赵六', '药费', 350.50, '抗生素及输液', '2024-12-20', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (3, '赵六', '检查费', 580.00, 'CT检查、血常规', '2024-12-21', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (4, '孙七', '手术费', 3500.00, '阑尾炎手术', '2024-12-25', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (4, '孙七', '住院费', 800.00, '普通病房4天', '2024-12-25', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (4, '孙七', '药费', 680.00, '术后用药', '2024-12-25', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (5, '周八', '住院费', 2400.00, 'VIP病房8天', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (5, '周八', '药费', 1250.00, '降压药、降糖药', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (6, '吴九', '检查费', 450.00, '核磁共振', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (7, '郑十', '挂号费', 20.00, '专家号', '2024-12-26', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (8, '钱十一', '检查费', 320.00, '眼底检查', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (9, '陈十二', '治疗费', 580.00, '物理治疗', '2024-12-24', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (10, '楚十三', '药费', 86.50, '胃药', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (11, '卫十四', '治疗费', 1200.00, '牙齿矫正', '2024-12-25', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (12, '蒋十五', '中药费', 450.00, '中药调理', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (13, '沈十六', '检查费', 180.00, '过敏原检测', '2024-12-26', '已缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (14, '韩十七', '住院费', 3600.00, 'VIP病房12天', CURDATE(), '未缴费');
INSERT INTO hospitalization_fee (patient_id, patient_name, fee_type, amount, description, fee_date, status) VALUES (14, '韩十七', '药费', 2150.00, '心血管药物', CURDATE(), '未缴费');

-- 药品销售记录
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (1, '阿莫西林胶囊', 2, 15.00, 30.00, '2024-12-20 10:30:00', '张三');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (2, '布洛芬缓释胶囊', 1, 25.00, 25.00, '2024-12-20 10:31:00', '张三');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (3, '感冒灵颗粒', 3, 12.00, 36.00, '2024-12-21 14:20:00', '李四');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (4, '维生素C片', 2, 8.00, 16.00, '2024-12-21 14:22:00', '李四');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (5, '头孢拉定胶囊', 2, 18.50, 37.00, '2024-12-22 09:15:00', '赵六');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (5, '头孢拉定胶囊', 1, 18.50, 18.50, '2024-12-23 11:30:00', '孙七');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (6, '罗红霉素片', 2, 22.00, 44.00, '2024-12-23 11:32:00', '孙七');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (7, '奥美拉唑肠溶胶囊', 1, 35.00, 35.00, '2024-12-24 16:00:00', '周八');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (8, '阿司匹林肠溶片', 3, 12.50, 37.50, '2024-12-25 08:45:00', '吴九');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (9, '硝苯地平缓释片', 2, 28.00, 56.00, '2024-12-25 08:47:00', '吴九');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (10, '二甲双胍片', 4, 15.50, 62.00, '2024-12-26 10:10:00', '郑十');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (11, '甲硝唑片', 1, 6.00, 6.00, '2024-12-26 10:15:00', '钱十一');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (12, '阿奇霉素分散片', 1, 32.00, 32.00, '2024-12-26 15:30:00', '陈十二');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (13, '蒙脱石散', 2, 18.00, 36.00, '2024-12-27 09:00:00', '楚十三');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (14, '开喉剑喷雾剂', 1, 38.00, 38.00, '2024-12-27 09:05:00', '卫十四');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (15, '连花清瘟胶囊', 3, 16.00, 48.00, '2024-12-27 11:20:00', '蒋十五');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (16, '藿香正气水', 2, 12.00, 24.00, '2024-12-27 11:25:00', '沈十六');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (17, '布洛芬混悬液', 1, 29.00, 29.00, '2024-12-27 13:40:00', '韩十七');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (18, '对乙酰氨基酚片', 2, 8.50, 17.00, '2024-12-27 13:45:00', '杨十八');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (3, '感冒灵颗粒', 5, 12.00, 60.00, '2024-12-27 15:30:00', '张三');
INSERT INTO medicine_sale (medicine_id, medicine_name, quantity, unit_price, total_price, sale_date, patient_name) VALUES (4, '维生素C片', 3, 8.00, 24.00, '2024-12-27 15:35:00', '李四');

-- 显示统计信息
SELECT '患者总数' AS 统计项, COUNT(*) AS 数量 FROM patient
UNION ALL
SELECT '供应商总数', COUNT(*) FROM supplier
UNION ALL
SELECT '药品总数', COUNT(*) FROM medicine
UNION ALL
SELECT '挂号记录总数', COUNT(*) FROM registration
UNION ALL
SELECT '住院收费记录总数', COUNT(*) FROM hospitalization_fee
UNION ALL
SELECT '药品销售记录总数', COUNT(*) FROM medicine_sale;
