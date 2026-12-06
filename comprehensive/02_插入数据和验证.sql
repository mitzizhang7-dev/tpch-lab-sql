USE tpch_report_lab;

INSERT INTO `region` VALUES (0, 'AFRICA', 'Africa region');
INSERT INTO `region` VALUES (1, 'AMERICA', 'America region');
INSERT INTO `region` VALUES (2, 'ASIA', 'Asia region');
INSERT INTO `region` VALUES (3, 'EUROPE', 'Europe region');
INSERT INTO `region` VALUES (4, 'MIDDLE EAST', 'Middle East region');
INSERT INTO `region` VALUES (10, 'OCEANIA', '大洋洲');
INSERT INTO `nation` VALUES (1, 'ALGERIA', 0, 'Located in Africa');
INSERT INTO `nation` VALUES (2, 'BRAZIL', 1, 'Located in America');
INSERT INTO `nation` VALUES (3, 'CHINA', 2, 'Located in Asia');
INSERT INTO `nation` VALUES (4, 'JAPAN', 2, 'Located in Asia');
INSERT INTO `nation` VALUES (5, 'GERMANY', 3, 'Located in Europe');
INSERT INTO `nation` VALUES (10, 'AUSTRALIA', 10, '澳大利亚');
INSERT INTO `part` VALUES (1, '螺丝钉A', 'MFGR#1', 'BRAND#11', 'SMALL', 1, 'SM BOX', 0.50, 'Standard\r\nscrew');
INSERT INTO `part` VALUES (2, '芯片B', 'MFGR#2', 'BRAND#22', 'MEDIUM', 5, 'MD PKG', 150.00, 'Highperformance chip');
INSERT INTO `part` VALUES (3, '外壳C', 'MFGR#1', 'BRAND#11', 'LARGE', 50, 'LG CASE', 80.00, 'Plastic case');
INSERT INTO `part` VALUES (4, '船舶模拟驾驶舱', '海大', 'BRAND#33', 'LARGE', 200, 'LG CRATE', 50000.00, '高端模\r\n拟设备');
INSERT INTO `supplier` VALUES (101, '金仓集团', '北京市海淀区', 3, '138-0011-0011', 50000.00, '知名国产数据库厂商');
INSERT INTO `supplier` VALUES (102, '华为', '深圳市龙岗区', 3, '139-0012-0012', 80000.00, '通信与IT设备供应商');
INSERT INTO `supplier` VALUES (103, 'SONY', '东京都港区', 4, '135-0013-0013', 65000.00, '电子产品制造商');
INSERT INTO `supplier` VALUES (104, '海大', '大连市甘井子区', 3, '133-7777-8888', 95000.00, '船舶设备供应商');
INSERT INTO `partsupp` VALUES (1, 101, 12, 0.20, '金仓集团供应螺丝钉A');
INSERT INTO `partsupp` VALUES (1, 103, 50, 0.25, 'SONY供应螺丝钉A');
INSERT INTO `partsupp` VALUES (2, 101, 50, 180.50, '金仓集团供应芯片B');
INSERT INTO `partsupp` VALUES (3, 102, 50, 60.00, '华为供应外壳C');
INSERT INTO `partsupp` VALUES (4, 104, 50, 42000.00, '海大供应船舶模拟驾驶舱');
INSERT INTO `customer` VALUES (201, '苏举库', '上海市浦东新区', 3, '186-1111-2222', 12000.00, 'BUILDING', '重要客\r\n户');
INSERT INTO `customer` VALUES (202, '张三', '广州市天河区', 3, '186-3333-4444', 8500.00, 'AUTOMOBILE', '普通客户');
INSERT INTO `customer` VALUES (203, 'John Smith', 'New York', 2, '188-5555-6666', 25000.00, 'HOUSEHOLD', 'Overseas customer');
INSERT INTO `customer` VALUES (204, '李四', '北京市朝阳区', 3, '138-5555-6666', 20000.00, 'FURNITURE', '新客户');
INSERT INTO `orders` VALUES (1001, 201, 'F', 1680.50, '2026-12-01', '1-URGENT', 'Clerk#01', 0, '苏举库的订单1');
INSERT INTO `orders` VALUES (1002, 202, 'O', 800.00, '2026-11-24', '3-MEDIUM', 'Clerk#02', 1, '张三的订单');
INSERT INTO `orders` VALUES (1003, 201, 'F', 500.00, '2026-11-14', '5-LOW', 'Clerk#01', 1, '苏\r\n举库的订单2');
INSERT INTO `orders` VALUES (1004, 201, 'F', 51000.00, '2026-12-03', '1-URGENT', 'Clerk#03', 0, '苏举库的大额订单');
INSERT INTO `orders` VALUES (1005, 202, 'O', 200.00, '2026-11-29', '3-MEDIUM', 'Clerk#02', 1, '张三的新订单');
INSERT INTO `orders` VALUES (1006, 204, 'O', 350.00, '2026-12-02', '2-HIGH', 'Clerk#03', 0, '李\r\n四的订单');
INSERT INTO `lineitem` VALUES (1001, 2, 101, 1, 10.00, 1500.00, 0.05, 0.08, 'N', 'F', '2026-12-04', '2026-12-04', '2026-12-04', 'TAKE BACK RETURN', 'AIR', '明细1');
INSERT INTO `lineitem` VALUES (1001, 1, 101, 2, 500.00, 250.00, 0.05, 0.08, 'N', 'F', '2026-12-04', '2026-12-04', '2026-12-04', 'TAKE BACK RETURN', 'AIR', '明细2');
INSERT INTO `lineitem` VALUES (1002, 3, 102, 1, 10.00, 800.00, 0.00, 0.08, 'A', 'F', '2026-12-04', '2026-12-04', '2026-12-04', 'DELIVER IN PERSON', 'TRUCK', '明细3');
INSERT INTO `lineitem` VALUES (1003, 1, 103, 1, 1000.00, 250.00, 0.00, 0.00, 'R', 'F', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'MAIL', '明细4');
INSERT INTO `lineitem` VALUES (1004, 4, 104, 1, 1.00, 50000.00, 0.00, 0.08, 'N', 'F', '2026-12-04', '2026-12-04', '2026-12-04', 'FRAGILE', 'TRUCK', '驾驶舱明细');
INSERT INTO `lineitem` VALUES (1005, 1, 101, 1, 100.00, 50.00, 0.00, 0.00, 'N', 'O', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'MAIL', '螺丝钉A');
INSERT INTO `lineitem` VALUES (1005, 2, 101, 2, 1.00, 150.00, 0.00, 0.00, 'N', 'O', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'MAIL', '芯片B');
INSERT INTO `lineitem` VALUES (1006, 1, 101, 1, 100.00, 50.00, 0.00, 0.00, 'N', 'O', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'AIR', '螺丝钉A');
INSERT INTO `lineitem` VALUES (1006, 2, 101, 2, 1.00, 150.00, 0.00, 0.00, 'N', 'O', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'AIR', '芯片B');
INSERT INTO `lineitem` VALUES (1006, 3, 102, 3, 2.00, 160.00, 0.00, 0.00, 'N', 'O', '2026-12-04', '2026-12-04', '2026-12-04', 'NONE', 'AIR', '外壳C');

SELECT 'Region' AS tablename, COUNT(*) AS num FROM region
UNION ALL SELECT 'Nation', COUNT(*) FROM nation
UNION ALL SELECT 'Part', COUNT(*) FROM part
UNION ALL SELECT 'Supplier', COUNT(*) FROM supplier
UNION ALL SELECT 'PartSupp', COUNT(*) FROM partsupp
UNION ALL SELECT 'Customer', COUNT(*) FROM customer
UNION ALL SELECT 'Orders', COUNT(*) FROM orders
UNION ALL SELECT 'Lineitem', COUNT(*) FROM lineitem;

SELECT custkey, COUNT(*) AS order_count
FROM orders
GROUP BY custkey
HAVING COUNT(*) > 1;

SELECT partkey, COUNT(DISTINCT suppkey) AS supplier_count
FROM partsupp
GROUP BY partkey
HAVING COUNT(DISTINCT suppkey) > 1;

SELECT supplier.name AS supplier, nation.name AS nation,
       region.name AS region
FROM supplier
JOIN nation ON supplier.nationkey = nation.nationkey
JOIN region ON nation.regionkey = region.regionkey;

SELECT customer.name AS customer, nation.name AS nation,
       region.name AS region
FROM customer
JOIN nation ON customer.nationkey = nation.nationkey
JOIN region ON nation.regionkey = region.regionkey;

INSERT INTO partsupp (partkey, suppkey, availqty, supplycost, `comment`)
VALUES (4, 101, 5, 100.00, 'Low stock test');

SELECT * FROM partsupp
WHERE availqty < 10;
