USE tpch;

SELECT *
FROM PartSupp
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);

UPDATE PartSupp
SET availqty = availqty - 50
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);

SELECT *
FROM PartSupp
WHERE suppkey IN (
    SELECT suppkey
    FROM Supplier
    WHERE name = '华为'
);
