CREATE DATABASE IF NOT EXISTS TPCH_Test
CHARACTER SET utf8mb4;

USE TPCH_Test;

CREATE TABLE Supplier (
    suppkey INT,
    name CHAR(25),
    CONSTRAINT PK_Supplier PRIMARY KEY (suppkey)
);

INSERT INTO Supplier (suppkey, name)
VALUES (1, '华为');

SELECT * FROM Supplier;

INSERT INTO Supplier (suppkey, name)
VALUES (1, '金仓集团');

INSERT INTO Supplier (suppkey, name)
VALUES (NULL, 'SONY');
