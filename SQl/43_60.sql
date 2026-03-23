
-- 43. Customers with the same rating as Hoffman
SELECT *
FROM CUST
WHERE RATING = (
    SELECT RATING
    FROM CUST
    WHERE CNAME = 'Hoffman'
);


-- 44. Extract all the orders of Motika
SELECT O.*
FROM ORDERS O
JOIN SALESPEOPLE S
  ON O.SNUM = S.SNUM
WHERE S.SNAME = 'Motika';


-- 45. All orders credited to the same salesperson who services Hoffman
SELECT *
FROM ORDERS
WHERE SNUM = (
    SELECT SNUM
    FROM CUST
    WHERE CNAME = 'Hoffman'
);


-- 46. All orders that are greater than the average for Oct 4, 1994
SELECT *
FROM ORDERS
WHERE AMT > (
    SELECT AVG(AMT)
    FROM ORDERS
    WHERE ODATE = '1994-10-04'
);


-- 47. Find average commission of salespeople in London
SELECT AVG(COMM) AS avg_commission
FROM SALESPEOPLE
WHERE CITY = 'London';


-- 48. Find all orders attributed to salespeople servicing customers in London
SELECT O.*
FROM ORDERS O
WHERE O.SNUM IN (
    SELECT DISTINCT SNUM
    FROM CUST
    WHERE CITY = 'London'
);


-- 49. Extract commissions of all salespeople servicing customers in London
SELECT DISTINCT S.COMM
FROM SALESPEOPLE S
JOIN CUST C
  ON S.SNUM = C.SNUM
WHERE C.CITY = 'London';


-- 50. Find all customers whose CNUM is 1000 above the SNUM of Serres
SELECT *
FROM CUST
WHERE CNUM = (
    SELECT SNUM + 1000
    FROM SALESPEOPLE
    WHERE SNAME = 'Serres'
);


-- 51. Count the customers with rating above San Jose’s average
SELECT COUNT(*) AS num_customers
FROM CUST
WHERE RATING > (
    SELECT AVG(RATING)
    FROM CUST
    WHERE CITY = 'San Jose'
);


-- 52. Obtain all orders for the customer named Cisneros
SELECT O.*
FROM ORDERS O
JOIN CUST C
  ON O.CNUM = C.CNUM
WHERE C.CNAME = 'Cisneros';


-- 53. Names and rating of customers who have above average orders
SELECT DISTINCT C.CNAME, C.RATING
FROM CUST C
JOIN ORDERS O
  ON C.CNUM = O.CNUM
WHERE O.AMT > (
    SELECT AVG(AMT)
    FROM ORDERS
);


-- 54. Total amount in orders for each salesperson
-- greater than the largest single order in the table
SELECT SNUM, SUM(AMT) AS total_amount
FROM ORDERS
GROUP BY SNUM
HAVING SUM(AMT) > (
    SELECT MAX(AMT)
    FROM ORDERS
);


-- 55. Find all customers with order on Oct 3, 1994
SELECT DISTINCT C.*
FROM CUST C
JOIN ORDERS O
  ON C.CNUM = O.CNUM
WHERE O.ODATE = '1994-10-03';


-- 56. Find names and numbers of all salespeople who have more than one customer
SELECT S.SNUM, S.SNAME
FROM SALESPEOPLE S
JOIN CUST C
  ON S.SNUM = C.SNUM
GROUP BY S.SNUM, S.SNAME
HAVING COUNT(*) > 1;


-- 57. Check if the correct salesperson was credited with each sale
SELECT O.*
FROM ORDERS O
JOIN CUST C
  ON O.CNUM = C.CNUM
WHERE O.SNUM <> C.SNUM;


-- 58. Find all orders with above average amounts for their customers
SELECT O.*
FROM ORDERS O
WHERE AMT > (
    SELECT AVG(AMT)
    FROM ORDERS
    WHERE CNUM = O.CNUM
);


-- 59. Find sums of amounts grouped by date,
-- keeping only those ≥ 2000 above the maximum single order
SELECT ODATE, SUM(AMT) AS total_amount
FROM ORDERS
GROUP BY ODATE
HAVING SUM(AMT) >= (
    SELECT MAX(AMT) + 2000
    FROM ORDERS
);


-- 60. Find names and numbers of customers with ratings equal to max for their city
SELECT C1.CNUM, C1.CNAME, C1.CITY, C1.RATING
FROM CUST C1
WHERE C1.RATING = (
    SELECT MAX(C2.RATING)
    FROM CUST C2
    WHERE C2.CITY = C1.CITY
);