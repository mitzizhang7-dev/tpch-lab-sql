USE tpch_report_lab;

INSERT INTO region (regionkey, name, `comment`)
VALUES (77, 'testname', 'testcomment');

INSERT INTO nation (nationkey, name, regionkey, `comment`)
VALUES (487, 'gentleman', 77, 'testcomment');

INSERT INTO region (regionkey)
VALUES ('1');

INSERT INTO nation (nationkey, name, regionkey, `comment`)
VALUES (488, 'test_fk', 7, 'foreign key test');

DELETE FROM region
WHERE regionkey = 77;

INSERT INTO part
    (partkey, name, mfgr, brand, type, size, container, retailprice, `comment`)
VALUES (611, 'mitzi', 'miztzimama', 'brand#07', 'steel', 19, 'BOX', 0, 'goooood');

INSERT INTO partsupp (partkey, suppkey, availqty, supplycost, `comment`)
VALUES (2, 102, -1, 100.00, 'wow');
