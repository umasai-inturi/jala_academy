-- =====================================================
-- COMPLETE DATABASE SETUP FOR ASSIGNMENT
-- SAFE TO RUN MULTIPLE TIMES
-- =====================================================

-- Disable foreign key checks to allow clean reset
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS CUST;
DROP TABLE IF EXISTS SALESPEOPLE;

SET FOREIGN_KEY_CHECKS = 1;


-- =====================================================
-- CREATE TABLES
-- =====================================================

CREATE TABLE SALESPEOPLE (
    SNUM INT PRIMARY KEY,
    SNAME VARCHAR(50),
    CITY VARCHAR(50),
    COMM DECIMAL(4,2)
);

CREATE TABLE CUST (
    CNUM INT PRIMARY KEY,
    CNAME VARCHAR(50),
    CITY VARCHAR(50),
    RATING INT,
    SNUM INT,
    FOREIGN KEY (SNUM) REFERENCES SALESPEOPLE(SNUM)
);

CREATE TABLE ORDERS (
    ONUM INT PRIMARY KEY,
    AMT DECIMAL(10,2),
    ODATE DATE,
    CNUM INT,
    SNUM INT,
    FOREIGN KEY (CNUM) REFERENCES CUST(CNUM),
    FOREIGN KEY (SNUM) REFERENCES SALESPEOPLE(SNUM)
);


-- =====================================================
-- INSERT SALESPEOPLE DATA
-- =====================================================

INSERT INTO SALESPEOPLE VALUES (1001, 'Peel', 'London', 0.12);
INSERT INTO SALESPEOPLE VALUES (1002, 'Serres', 'San Jose', 0.13);
INSERT INTO SALESPEOPLE VALUES (1004, 'Motika', 'London', 0.11);
INSERT INTO SALESPEOPLE VALUES (1007, 'Rafkin', 'Barcelona', 0.15);
INSERT INTO SALESPEOPLE VALUES (1003, 'Axelrod', 'New York', 0.10);


-- =====================================================
-- INSERT CUSTOMER DATA
-- =====================================================

INSERT INTO CUST VALUES (2001, 'Hoffman', 'London', 100, 1001);
INSERT INTO CUST VALUES (2002, 'Giovanne', 'Rome', 200, 1003);
INSERT INTO CUST VALUES (2003, 'Liu', 'San Jose', 300, 1002);
INSERT INTO CUST VALUES (2004, 'Grass', 'Berlin', 100, 1002);
INSERT INTO CUST VALUES (2006, 'Clemens', 'London', 300, 1007);
INSERT INTO CUST VALUES (2007, 'Pereira', 'Rome', 100, 1004);

-- Required customer referenced in ORDERS
INSERT INTO CUST VALUES (2008, 'Cisneros', 'San Jose', 200, 1007);


-- =====================================================
-- INSERT ORDERS DATA
-- =====================================================

INSERT INTO ORDERS VALUES (3001, 18.69,  '1994-10-03', 2008, 1007);
INSERT INTO ORDERS VALUES (3003, 767.19, '1994-10-03', 2001, 1001);
INSERT INTO ORDERS VALUES (3002, 1900.10,'1994-10-03', 2007, 1004);
INSERT INTO ORDERS VALUES (3005, 5160.45,'1994-10-03', 2003, 1002);
INSERT INTO ORDERS VALUES (3006, 1098.16,'1994-10-04', 2008, 1007);
INSERT INTO ORDERS VALUES (3009, 1713.23,'1994-10-04', 2002, 1003);
INSERT INTO ORDERS VALUES (3007, 75.75,  '1994-10-05', 2004, 1002);
INSERT INTO ORDERS VALUES (3008, 4723.00,'1994-10-05', 2006, 1001);
INSERT INTO ORDERS VALUES (3010, 1309.95,'1994-10-06', 2004, 1002);
INSERT INTO ORDERS VALUES (3011, 9891.88,'1994-10-06', 2006, 1001);


-- =====================================================
-- VERIFY DATA LOADED
-- =====================================================

SELECT 'SALESPEOPLE' AS table_name, COUNT(*) AS total_rows FROM SALESPEOPLE;
SELECT 'CUSTOMERS'  AS table_name, COUNT(*) AS total_rows FROM CUST;
SELECT 'ORDERS'     AS table_name, COUNT(*) AS total_rows FROM ORDERS;


-- =====================================================
-- OPTIONAL: DISPLAY DATA
-- =====================================================

SELECT * FROM SALESPEOPLE;
SELECT * FROM CUST;
SELECT * FROM ORDERS;