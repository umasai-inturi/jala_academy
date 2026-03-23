

-- 1. Display snum, sname, city and comm of all salespeople
SELECT SNUM, SNAME, CITY, COMM
FROM SALESPEOPLE;


-- 2. Display all snum without duplicates from all orders
SELECT DISTINCT SNUM
FROM ORDERS;


-- 3. Display names and commissions of all salespeople in London
SELECT SNAME, COMM
FROM SALESPEOPLE
WHERE CITY = 'London';


-- 4. All customers with rating of 100
SELECT *
FROM CUST
WHERE RATING = 100;


-- 5. Produce order no, amount and date from all rows in the order table
SELECT ONUM, AMT, ODATE
FROM ORDERS;


-- 6. All customers in San Jose who have rating more than 200
SELECT *
FROM CUST
WHERE CITY = 'San Jose'
  AND RATING > 200;


-- 7. All customers either in San Jose OR rating above 200
SELECT *
FROM CUST
WHERE CITY = 'San Jose'
   OR RATING > 200;


-- 8. All orders for more than $1000
SELECT *
FROM ORDERS
WHERE AMT > 1000;


-- 9. Names and cities of all salespeople in London with commission above 0.10
SELECT SNAME, CITY
FROM SALESPEOPLE
WHERE CITY = 'London'
  AND COMM > 0.10;


-- 10. All customers excluding those with rating <= 100 unless located in Rome
SELECT *
FROM CUST
WHERE RATING > 100
   OR CITY = 'Rome';


-- 11. All salespeople either in Barcelona or in London
SELECT *
FROM SALESPEOPLE
WHERE CITY IN ('Barcelona', 'London');


-- 12. All salespeople with commission between 0.10 and 0.12 (exclusive)
SELECT *
FROM SALESPEOPLE
WHERE COMM > 0.10
  AND COMM < 0.12;


-- 13. All customers with NULL values in city column
SELECT *
FROM CUST
WHERE CITY IS NULL;


-- 14. All orders taken on Oct 3rd and Oct 4th 1994
SELECT *
FROM ORDERS
WHERE ODATE IN ('1994-10-03', '1994-10-04');


-- 15. All customers serviced by Peel or Motika
SELECT C.*
FROM CUST C
JOIN SALESPEOPLE S ON C.SNUM = S.SNUM
WHERE S.SNAME IN ('Peel', 'Motika');


-- 16. All customers whose names begin with a letter from A to B
SELECT *
FROM CUST
WHERE CNAME LIKE 'A%'
   OR CNAME LIKE 'B%';


-- 17. All orders except those with 0 or NULL value in AMT field
SELECT *
FROM ORDERS
WHERE AMT IS NOT NULL
  AND AMT <> 0;