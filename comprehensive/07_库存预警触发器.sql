USE tpch_report_lab;

CREATE TABLE StockAlert_Log (
    alert_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    partkey INT,
    suppkey INT,
    alert_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

delimiter ;;
CREATE TRIGGER `trg_partsupp_lowstock` AFTER UPDATE ON `partsupp` FOR EACH ROW BEGIN
IF(NEW.availqty < 10 AND  OLD.availqty >= 10)
THEN
INSERT INTO StockAlert_Log(partkey,suppkey)
VALUES(
NEW.partkey,
NEW.suppkey);
END IF;
END
;;
delimiter ;

START TRANSACTION;

UPDATE partsupp SET availqty = 50
WHERE partkey = 4 AND suppkey = 101;

UPDATE partsupp SET availqty = 5
WHERE partkey = 4 AND suppkey = 101;

SELECT * FROM StockAlert_Log;

UPDATE partsupp SET availqty = 15
WHERE partkey = 1 AND suppkey = 101;

UPDATE partsupp SET availqty = 12
WHERE partkey = 1 AND suppkey = 101;

SELECT * FROM StockAlert_Log;

ROLLBACK;
