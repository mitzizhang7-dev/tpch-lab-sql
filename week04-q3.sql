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
