-- 第五周 3.6 第 1 题：验证零件名称唯一索引

-- 创建索引
USE tpch;

CREATE UNIQUE INDEX idx_part_name
ON Part(name);

-- 查看索引
SHOW INDEX FROM Part;

-- 单独运行。零件名称重复，预期错误 1062。
INSERT INTO Part (partkey, name, retailprice)
VALUES (99, '螺丝钉A', 20.00);
