USE tpch;

SELECT * FROM Region;
SELECT * FROM Nation;

INSERT INTO Region (regionkey, name, comment)
VALUES (10, 'OCEANIA', '大洋洲');

SELECT * FROM Region;

INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (10, 'AUSTRALIA', 10, '澳大利亚');

SELECT * FROM Nation;

INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (11, 'TEST', 999, '外键测试');

INSERT INTO Region (regionkey, name, comment)
VALUES (10, 'TEST', '主键测试');
