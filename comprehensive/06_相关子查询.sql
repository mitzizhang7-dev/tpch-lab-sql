USE tpch_report_lab;

SELECT customer.name AS name,
       nation.name AS nation,
       customer.acctbal AS acctbal
FROM customer
JOIN nation ON nation.nationkey = customer.nationkey
WHERE customer.acctbal > (
    SELECT AVG(c2.acctbal)
    FROM customer AS c2
    WHERE customer.nationkey = c2.nationkey
);

SELECT customer.name AS name,
       nation.name AS nation,
       customer.acctbal AS acctbal
FROM customer
JOIN nation ON nation.nationkey = customer.nationkey
WHERE NOT EXISTS (
    SELECT orders.custkey
    FROM orders
    WHERE orders.custkey = customer.custkey
);
