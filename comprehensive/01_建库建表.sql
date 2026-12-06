CREATE DATABASE tpch_report_lab CHARACTER SET utf8mb4;

USE tpch_report_lab;

CREATE TABLE `region` (
  `regionkey` int NOT NULL,
  `name` char(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comment` varchar(152) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Region PRIMARY KEY (`regionkey`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `nation` (
  `nationkey` int NOT NULL,
  `name` char(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `regionkey` int NULL DEFAULT NULL,
  `comment` varchar(152) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Nation PRIMARY KEY (`nationkey`) USING BTREE,
  INDEX `FK_Nation_Region`(`regionkey` ASC) USING BTREE,
  CONSTRAINT `FK_Nation_Region` FOREIGN KEY (`regionkey`) REFERENCES `region` (`regionkey`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `part` (
  `partkey` int NOT NULL,
  `name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mfgr` char(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `brand` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `type` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `size` int NULL DEFAULT NULL,
  `container` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `retailprice` decimal(10, 2) NULL DEFAULT NULL,
  `comment` varchar(23) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Part PRIMARY KEY (`partkey`) USING BTREE,
  UNIQUE INDEX `idx_part_name`(`name` ASC) USING BTREE,
  CONSTRAINT `CK_Part_Price` CHECK (`retailprice` > 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `supplier` (
  `suppkey` int NOT NULL,
  `name` char(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `address` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nationkey` int NULL DEFAULT NULL,
  `phone` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `acctbal` decimal(10, 2) NULL DEFAULT NULL,
  `comment` varchar(101) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Supplier PRIMARY KEY (`suppkey`) USING BTREE,
  INDEX `FK_Supplier_Nation`(`nationkey` ASC) USING BTREE,
  CONSTRAINT `FK_Supplier_Nation` FOREIGN KEY (`nationkey`) REFERENCES `nation` (`nationkey`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `partsupp` (
  `partkey` int NOT NULL,
  `suppkey` int NOT NULL,
  `availqty` int NULL DEFAULT NULL,
  `supplycost` decimal(10, 2) NULL DEFAULT NULL,
  `comment` varchar(199) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_PartSupp PRIMARY KEY (`partkey`, `suppkey`) USING BTREE,
  INDEX `FK_PartSupp_Supplier`(`suppkey` ASC) USING BTREE,
  CONSTRAINT `FK_PartSupp_Part` FOREIGN KEY (`partkey`) REFERENCES `part` (`partkey`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `FK_PartSupp_Supplier` FOREIGN KEY (`suppkey`) REFERENCES `supplier` (`suppkey`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `CK_PartSupp_AvailQty` CHECK (`availqty` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `customer` (
  `custkey` int NOT NULL,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `address` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nationkey` int NULL DEFAULT NULL,
  `phone` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `acctbal` decimal(10, 2) NULL DEFAULT NULL,
  `mktsegment` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comment` varchar(117) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Customer PRIMARY KEY (`custkey`) USING BTREE,
  INDEX `FK_Customer_Nation`(`nationkey` ASC) USING BTREE,
  CONSTRAINT `FK_Customer_Nation` FOREIGN KEY (`nationkey`) REFERENCES `nation` (`nationkey`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `orders` (
  `orderkey` int NOT NULL,
  `custkey` int NULL DEFAULT NULL,
  `orderstatus` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `totalprice` decimal(10, 2) NULL DEFAULT NULL,
  `orderdate` date NULL DEFAULT NULL,
  `orderpriority` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `clerk` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `shippriority` int NULL DEFAULT NULL,
  `comment` varchar(79) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Orders PRIMARY KEY (`orderkey`) USING BTREE,
  INDEX `FK_Orders_Customer`(`custkey` ASC) USING BTREE,
  CONSTRAINT `FK_Orders_Customer` FOREIGN KEY (`custkey`) REFERENCES `customer` (`custkey`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;


CREATE TABLE `lineitem` (
  `orderkey` int NOT NULL,
  `partkey` int NULL DEFAULT NULL,
  `suppkey` int NULL DEFAULT NULL,
  `linenumber` int NOT NULL,
  `quantity` decimal(10, 2) NULL DEFAULT NULL,
  `extendedprice` decimal(10, 2) NULL DEFAULT NULL,
  `discount` decimal(10, 2) NULL DEFAULT NULL,
  `tax` decimal(10, 2) NULL DEFAULT NULL,
  `returnflag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `linestatus` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `shipdate` date NULL DEFAULT NULL,
  `commitdate` date NULL DEFAULT NULL,
  `receiptdate` date NULL DEFAULT NULL,
  `shipinstruct` char(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `shipmode` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comment` varchar(44) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  CONSTRAINT PK_Lineitem PRIMARY KEY (`orderkey`, `linenumber`) USING BTREE,
  INDEX `FK_Lineitem_PartSupp`(`partkey` ASC, `suppkey` ASC) USING BTREE,
  CONSTRAINT `FK_Lineitem_Orders` FOREIGN KEY (`orderkey`) REFERENCES `orders` (`orderkey`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `FK_Lineitem_PartSupp` FOREIGN KEY (`partkey`, `suppkey`) REFERENCES `partsupp` (`partkey`, `suppkey`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;
