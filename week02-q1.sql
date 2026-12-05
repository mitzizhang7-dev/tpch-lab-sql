-- 第二周第 1 题：地区与国家的数据插入

-- 查看原有数据
USE tpch;

SELECT * FROM Region;
SELECT * FROM Nation;

-- 插入大洋洲地区
INSERT INTO Region (regionkey, name, comment)
VALUES (10, 'OCEANIA', '大洋洲');

SELECT * FROM Region;

-- 插入澳大利亚国家记录
INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (10, 'AUSTRALIA', 10, '澳大利亚');

SELECT * FROM Nation;

-- 单独运行。无对应地区，预期外键错误 1452。
INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (11, 'TEST', 999, '外键测试');

-- 单独运行。地区主键重复，预期错误 1062。
INSERT INTO Region (regionkey, name, comment)
VALUES (10, 'TEST', '主键测试');
