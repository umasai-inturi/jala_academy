

-- 36. Find all pairs of customers having the same rating
SELECT C1.CNAME AS customer1,
       C2.CNAME AS customer2,
       C1.RATING
FROM CUST C1
JOIN CUST C2
  ON C1.RATING = C2.RATING
WHERE C1.CNUM <> C2.CNUM;


-- 37. Find all pairs of customers having the same rating,
-- each pair coming once only (no duplicates)
SELECT C1.CNAME AS customer1,
       C2.CNAME AS customer2,
       C1.RATING
FROM CUST C1
JOIN CUST C2
  ON C1.RATING = C2.RATING
WHERE C1.CNUM < C2.CNUM;


-- 38. Policy is to assign three salespeople to each customer.
-- Display all such combinations (3 different salespeople per customer)
SELECT C.CNAME AS customer,
       S1.SNAME AS salesperson1,
       S2.SNAME AS salesperson2,
       S3.SNAME AS salesperson3
FROM CUST C
JOIN SALESPEOPLE S1
JOIN SALESPEOPLE S2
JOIN SALESPEOPLE S3
WHERE S1.SNUM < S2.SNUM
  AND S2.SNUM < S3.SNUM;


-- 39. Display all customers located in cities where salesman Serres has customers
SELECT *
FROM CUST
WHERE CITY IN (
    SELECT CITY
    FROM CUST
    WHERE SNUM = (
        SELECT SNUM
        FROM SALESPEOPLE
        WHERE SNAME = 'Serres'
    )
);


-- 40. Find all pairs of customers served by a single salesperson
SELECT C1.CNAME AS customer1,
       C2.CNAME AS customer2,
       C1.SNUM
FROM CUST C1
JOIN CUST C2
  ON C1.SNUM = C2.SNUM
WHERE C1.CNUM < C2.CNUM;


-- 41. Produce all pairs of salespeople living in the same city
-- Exclude self-pairs and reversed duplicates
SELECT S1.SNAME AS salesperson1,
       S2.SNAME AS salesperson2,
       S1.CITY
FROM SALESPEOPLE S1
JOIN SALESPEOPLE S2
  ON S1.CITY = S2.CITY
WHERE S1.SNUM < S2.SNUM;


-- 42. Produce all pairs of orders by a given customer
-- Include customer name and eliminate duplicates
SELECT C.CNAME AS customer,
       O1.ONUM AS order1,
       O2.ONUM AS order2
FROM ORDERS O1
JOIN ORDERS O2
  ON O1.CNUM = O2.CNUM
JOIN CUST C
  ON O1.CNUM = C.CNUM
WHERE O1.ONUM < O2.ONUM;