USE tpch;

CREATE ROLE 'auditor';

GRANT SELECT ON tpch.* TO 'auditor';

CREATE USER 'audit_user'@'localhost'
IDENTIFIED BY '你的实验密码';

GRANT 'auditor' TO 'audit_user'@'localhost';

SET DEFAULT ROLE 'auditor'
TO 'audit_user'@'localhost';

SHOW GRANTS FOR 'audit_user'@'localhost';

USE tpch;

SELECT * FROM Part;

UPDATE Part
SET retailprice = 100
WHERE 1 = 0;
