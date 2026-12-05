USE tpch;

CREATE UNIQUE INDEX idx_part_name
ON Part(name);

SHOW INDEX FROM Part;

INSERT INTO Part (partkey, name, retailprice)
VALUES (99, '螺丝钉A', 20.00);
