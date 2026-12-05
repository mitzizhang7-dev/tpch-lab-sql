-- 第四周第 3 题：用 FROM 子查询统计订单数量

-- 显示订单数大于 1 的顾客
USE tpch;

SELECT C.name, T.order_count
FROM Customer C
JOIN (
    SELECT custkey, COUNT(*) AS order_count
    FROM Orders
    GROUP BY custkey
) AS T
ON C.custkey = T.custkey
WHERE T.order_count > 1;
