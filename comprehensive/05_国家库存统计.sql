USE tpch_report_lab;

SELECT nation.name AS nation,
       COUNT(DISTINCT supplier.suppkey) AS suppkey,
       COUNT(DISTINCT partsupp.partkey) AS partkey,
       SUM(partsupp.availqty) AS availqty,
       AVG(partsupp.supplycost) AS supplycost
FROM supplier
JOIN nation ON supplier.nationkey = nation.nationkey
JOIN partsupp ON supplier.suppkey = partsupp.suppkey
GROUP BY nation.nationkey, nation.name
HAVING SUM(partsupp.availqty) > 500;
