

-- 80. Find all salespeople and customers located in London
SELECT SNAME AS name, CITY, 'Salesperson' AS type
FROM SALESPEOPLE
WHERE CITY = 'London'

UNION

SELECT CNAME AS name, CITY, 'Customer' AS type
FROM CUST
WHERE CITY = 'London';


-- 81. For every salesperson, dates on which highest and lowest orders were brought
SELECT S.SNUM,
       S.SNAME,
       O.ODATE,
       O.AMT
FROM SALESPEOPLE S
JOIN ORDERS O
  ON S.SNUM = O.SNUM
WHERE O.AMT = (
        SELECT MAX(AMT)
        FROM ORDERS
        WHERE SNUM = S.SNUM
     )
   OR O.AMT = (
        SELECT MIN(AMT)
        FROM ORDERS
        WHERE SNUM = S.SNUM
     )
ORDER BY S.SNUM, O.ODATE;


-- 82. List all salespeople and indicate whether they have customers in their cities
SELECT S.SNUM,
       S.SNAME,
       S.CITY,
       CASE
           WHEN EXISTS (
               SELECT 1
               FROM CUST C
               WHERE C.CITY = S.CITY
           )
           THEN 'Has local customers'
           ELSE 'No local customers'
       END AS status
FROM SALESPEOPLE S;


-- 83. Append strings indicating whether salesperson matched to customer in same city
SELECT S.SNAME,
       S.CITY,
       CONCAT(
           S.SNAME,
           ' - ',
           CASE
               WHEN EXISTS (
                   SELECT 1
                   FROM CUST C
                   WHERE C.SNUM = S.SNUM
                     AND C.CITY = S.CITY
               )
               THEN 'Matched in city'
               ELSE 'Not matched in city'
           END
       ) AS match_info
FROM SALESPEOPLE S;


-- 84. UNION showing customers with High or Low Rating
SELECT CNAME, CITY, RATING, 'High Rating' AS rating_type
FROM CUST
WHERE RATING >= 200

UNION

SELECT CNAME, CITY, RATING, 'Low Rating' AS rating_type
FROM CUST
WHERE RATING < 200;


-- 85. Names and numbers of salespeople and customers with >1 current order

SELECT S.SNAME AS name, S.SNUM AS number
FROM SALESPEOPLE S
JOIN ORDERS O ON S.SNUM = O.SNUM
GROUP BY S.SNUM, S.SNAME
HAVING COUNT(*) > 1

UNION

SELECT C.CNAME AS name, C.CNUM AS number
FROM CUST C
JOIN ORDERS O ON C.CNUM = O.CNUM
GROUP BY C.CNUM, C.CNAME
HAVING COUNT(*) > 1

ORDER BY name;


SELECT SNUM AS number
FROM SALESPEOPLE
WHERE CITY = 'San Jose'

UNION

SELECT CNUM
FROM CUST
WHERE CITY = 'San Jose'

UNION ALL

SELECT ONUM
FROM ORDERS
WHERE ODATE = '1994-10-03';


-- 87. Salespeople in London who had at least one customer there
SELECT *
FROM SALESPEOPLE S
WHERE S.CITY = 'London'
  AND EXISTS (
      SELECT 1
      FROM CUST C
      WHERE C.SNUM = S.SNUM
        AND C.CITY = 'London'
  );


-- 88. Salespeople in London who did NOT have customers there
SELECT *
FROM SALESPEOPLE S
WHERE S.CITY = 'London'
  AND NOT EXISTS (
      SELECT 1
      FROM CUST C
      WHERE C.SNUM = S.SNUM
        AND C.CITY = 'London'
  );


-- 89. Salespeople matched to customers including unassigned salespeople
-- Using LEFT OUTER JOIN

SELECT S.SNUM,
       S.SNAME,
       C.CNUM,
       C.CNAME
FROM SALESPEOPLE S
LEFT JOIN CUST C
  ON S.SNUM = C.SNUM;