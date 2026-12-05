-- 第三周第 3 题：按订单日期降序查询

-- 查询订单
USE tpch;

SELECT * FROM Orders
ORDER BY orderdate DESC;
