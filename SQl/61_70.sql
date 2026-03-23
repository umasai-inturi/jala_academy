

-- 61. Salespeople who have customers in their cities

SELECT DISTINCT S.*
FROM SALESPEOPLE S
JOIN CUST C
  ON S.CITY = C.CITY
WHERE S.SNUM <> C.SNUM;


-- 61. Same query using Correlated Subquery (EXISTS)
SELECT *
FROM SALESPEOPLE S
WHERE EXISTS (
    SELECT 1
    FROM CUST C
    WHERE C.CITY = S.CITY
      AND C.SNUM <> S.SNUM
);


-- 62. Extract customers only if one or more customers are in San Jose
SELECT *
FROM CUST
WHERE EXISTS (
    SELECT 1
    FROM CUST
    WHERE CITY = 'San Jose'
);


-- 63. Salespeople numbers who have multiple customers
SELECT SNUM
FROM CUST
GROUP BY SNUM
HAVING COUNT(*) > 1;


-- 64. Salespeople number, name, and city who have multiple customers
SELECT S.SNUM, S.SNAME, S.CITY
FROM SALESPEOPLE S
JOIN CUST C
  ON S.SNUM = C.SNUM
GROUP BY S.SNUM, S.SNAME, S.CITY
HAVING COUNT(*) > 1;


-- 65. Salespeople who serve only one customer
SELECT S.SNUM, S.SNAME
FROM SALESPEOPLE S
JOIN CUST C
  ON S.SNUM = C.SNUM
GROUP BY S.SNUM, S.SNAME
HAVING COUNT(*) = 1;


-- 66. Extract rows of salespeople with more than one current order
SELECT S.*
FROM SALESPEOPLE S
JOIN ORDERS O
  ON S.SNUM = O.SNUM
GROUP BY S.SNUM, S.SNAME, S.CITY, S.COMM
HAVING COUNT(*) > 1;


-- 67. Salespeople who have customers with rating 300 (EXISTS)
SELECT *
FROM SALESPEOPLE S
WHERE EXISTS (
    SELECT 1
    FROM CUST C
    WHERE C.SNUM = S.SNUM
      AND C.RATING = 300
);


-- 68. Same as above using JOIN
SELECT DISTINCT S.*
FROM SALESPEOPLE S
JOIN CUST C
  ON S.SNUM = C.SNUM
WHERE C.RATING = 300;


-- 69. Salespeople with customers in their cities
-- not assigned to them (EXISTS)
SELECT *
FROM SALESPEOPLE S
WHERE EXISTS (
    SELECT 1
    FROM CUST C
    WHERE C.CITY = S.CITY
      AND C.SNUM <> S.SNUM
);


-- 70. Customers whose salesperson has at least one other customer

SELECT *
FROM CUST C
WHERE EXISTS (
    SELECT 1
    FROM CUST C2
    JOIN ORDERS O
      ON C2.CNUM = O.CNUM
    WHERE C2.SNUM = C.SNUM
      AND C2.CNUM <> C.CNUM
);