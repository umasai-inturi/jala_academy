

-- 30. All combinations of salespeople and customers who share a city
SELECT S.SNAME AS salesperson,
       C.CNAME AS customer,
       S.CITY
FROM SALESPEOPLE S
JOIN CUST C
  ON S.CITY = C.CITY;


-- 31. Names of all customers matched with the salespeople serving them
SELECT C.CNAME AS customer,
       S.SNAME AS salesperson
FROM CUST C
JOIN SALESPEOPLE S
  ON C.SNUM = S.SNUM;


-- 32. List each order number followed by the name of the customer who made the order
SELECT O.ONUM,
       C.CNAME AS customer
FROM ORDERS O
JOIN CUST C
  ON O.CNUM = C.CNUM;


-- 33. Names of salesperson and customer for each order after the order number
SELECT O.ONUM,
       S.SNAME AS salesperson,
       C.CNAME AS customer
FROM ORDERS O
JOIN SALESPEOPLE S
  ON O.SNUM = S.SNUM
JOIN CUST C
  ON O.CNUM = C.CNUM;


-- 34. Produce all customers serviced by salespeople with a commission above 12%
SELECT C.*
FROM CUST C
JOIN SALESPEOPLE S
  ON C.SNUM = S.SNUM
WHERE S.COMM > 0.12;


-- 35. Calculate the salesperson’s commission on each order
-- for customers with a rating above 100
SELECT O.ONUM,
       O.SNUM,
       O.AMT,
       S.COMM,
       (O.AMT * S.COMM) AS commission_amount
FROM ORDERS O
JOIN SALESPEOPLE S
  ON O.SNUM = S.SNUM
JOIN CUST C
  ON O.CNUM = C.CNUM
WHERE C.RATING > 100;