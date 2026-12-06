USE tpch_report_lab;

ALTER TABLE nation DROP FOREIGN KEY FK_Nation_Region;

ALTER TABLE nation
ADD CONSTRAINT FK_Nation_Region
FOREIGN KEY (regionkey) REFERENCES region (regionkey)
ON DELETE CASCADE;
