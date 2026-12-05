-- 第八周第 2 题：主键唯一性与非空性验证

-- 复现准备：创建并选择测试数据库
CREATE DATABASE IF NOT EXISTS TPCH_Test
CHARACTER SET utf8mb4;

USE TPCH_Test;

-- 复现准备：创建测试表
CREATE TABLE Supplier (
    suppkey INT,
    name CHAR(25),
    CONSTRAINT PK_Supplier PRIMARY KEY (suppkey)
);

-- 正常插入并查看
INSERT INTO Supplier (suppkey, name)
VALUES (1, '华为');

SELECT * FROM Supplier;

-- 单独运行。主键重复，预期错误 1062。
INSERT INTO Supplier (suppkey, name)
VALUES (1, '金仓集团');

-- 单独运行。主键为 NULL，预期错误 1048。
INSERT INTO Supplier (suppkey, name)
VALUES (NULL, 'SONY');
