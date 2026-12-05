-- 第七周第 3 题：审计员角色及权限验证

-- 以下六步使用管理员连接。创建角色。
CREATE ROLE 'auditor';

-- 授予查询权限
GRANT SELECT ON tpch.* TO 'auditor';

-- 创建用户。密码为占位符。
CREATE USER 'audit_user'@'localhost'
IDENTIFIED BY '你的实验密码';

-- 将角色授予用户
GRANT 'auditor' TO 'audit_user'@'localhost';

-- 设置默认角色
SET DEFAULT ROLE 'auditor'
TO 'audit_user'@'localhost';

-- 查看授权
SHOW GRANTS FOR 'audit_user'@'localhost';

-- 改为使用审计员连接。验证查询权限。
USE tpch;

SELECT * FROM Part;

-- 用审计员连接单独执行。预期权限错误 1142。
UPDATE Part
SET retailprice = 100
WHERE 1 = 0;
