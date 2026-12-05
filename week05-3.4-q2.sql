-- 第五周 3.4 第 2 题：华为供应零件的库存减 50

-- 查询目标记录
USE tpch;

SELECT *
FROM PartSupp
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);

-- 更新库存。每执行一次都会再减 50。
UPDATE PartSupp
SET availqty = availqty - 50
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);

-- 查询更新后库存
SELECT *
FROM PartSupp
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);
