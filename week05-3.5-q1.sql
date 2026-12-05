-- 第五周 3.5 第 1 题：创建亚洲顾客视图

-- 创建视图
USE tpch;

CREATE VIEW V_Asia_Customer AS
SELECT C.*
FROM Customer C
JOIN Nation N ON C.nationkey = N.nationkey
JOIN Region R ON N.regionkey = R.regionkey
WHERE R.name = 'ASIA';

-- 查询视图
SELECT * FROM V_Asia_Customer;
