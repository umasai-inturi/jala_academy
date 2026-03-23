

-- 71. Salespeople with customers located in their cities

SELECT *
FROM SALESPEOPLE S
WHERE S.CITY IN (
    SELECT CITY
    FROM CUST
    WHERE SNUM = S.SNUM
);

-- Using ANY
SELECT *
FROM SALESPEOPLE S
WHERE S.CITY = ANY (
    SELECT CITY
    FROM CUST
    WHERE SNUM = S.SNUM
);


-- 72. Salespeople for whom there are customers that follow them
-- in alphabetical order (ANY and EXISTS)

-- Using ANY
SELECT *
FROM SALESPEOPLE S
WHERE S.SNAME < ANY (
    SELECT CNAME
    FROM CUST
);

-- Using EXISTS
SELECT *
FROM SALESPEOPLE S
WHERE EXISTS (
    SELECT 1
    FROM CUST C
    WHERE C.CNAME > S.SNAME
);


-- 73. Customers with rating greater than any customer in Rome
SELECT *
FROM CUST
WHERE RATING > ANY (
    SELECT RATING
    FROM CUST
    WHERE CITY = 'Rome'
);


-- 74. Orders with amounts greater than at least one order from Oct 6, 1994
SELECT *
FROM ORDERS
WHERE AMT > ANY (
    SELECT AMT
    FROM ORDERS
    WHERE ODATE = '1994-10-06'
);


-- 75. Orders with amounts smaller than any amount for a customer in San Jose

SELECT *
FROM ORDERS
WHERE AMT < ANY (
    SELECT O.AMT
    FROM ORDERS O
    JOIN CUST C
      ON O.CNUM = C.CNUM
    WHERE C.CITY = 'San Jose'
);

-- Without ANY (using MIN)
SELECT *
FROM ORDERS
WHERE AMT < (
    SELECT MIN(O.AMT)
    FROM ORDERS O
    JOIN CUST C
      ON O.CNUM = C.CNUM
    WHERE C.CITY = 'San Jose'
);


-- 76. Customers whose ratings are higher than every customer in Paris

SELECT *
FROM CUST
WHERE RATING > ALL (
    SELECT RATING
    FROM CUST
    WHERE CITY = 'Paris'
);

-- Using NOT EXISTS
SELECT *
FROM CUST C1
WHERE NOT EXISTS (
    SELECT 1
    FROM CUST C2
    WHERE C2.CITY = 'Paris'
      AND C2.RATING >= C1.RATING
);


-- 77. Customers whose ratings are equal to or greater than ANY of Serres' customers
SELECT *
FROM CUST
WHERE RATING >= ANY (
    SELECT RATING
    FROM CUST
    WHERE SNUM = (
        SELECT SNUM
        FROM SALESPEOPLE
        WHERE SNAME = 'Serres'
    )
);


-- 78. Salespeople who have no customers located in their city

SELECT *
FROM SALESPEOPLE S
WHERE S.CITY <> ALL (
    SELECT CITY
    FROM CUST
    WHERE SNUM = S.SNUM
);

-- Alternative using NOT EXISTS
SELECT *
FROM SALESPEOPLE S
WHERE NOT EXISTS (
    SELECT 1
    FROM CUST C
    WHERE C.SNUM = S.SNUM
      AND C.CITY = S.CITY
);


-- 79. Orders with amounts greater than any order for customers in London
SELECT *
FROM ORDERS
WHERE AMT > ANY (
    SELECT O.AMT
    FROM ORDERS O
    JOIN CUST C
      ON O.CNUM = C.CNUM
    WHERE C.CITY = 'London'
);