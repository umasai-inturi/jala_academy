

-- 18. Count the number of salespeople currently listing orders
SELECT COUNT(DISTINCT SNUM) AS total_salespeople_with_orders
FROM ORDERS;


-- 19. Largest order taken by each salesperson, datewise
SELECT SNUM, ODATE, MAX(AMT) AS largest_order
FROM ORDERS
GROUP BY SNUM, ODATE
ORDER BY SNUM, ODATE;


-- 20. Largest order taken by each salesperson with order value > $3000
SELECT SNUM, MAX(AMT) AS largest_order
FROM ORDERS
GROUP BY SNUM
HAVING MAX(AMT) > 3000;


-- 21. Which day had the highest total amount ordered
SELECT ODATE, SUM(AMT) AS total_amount
FROM ORDERS
GROUP BY ODATE
ORDER BY total_amount DESC
LIMIT 1;


-- 22. Count all orders for Oct 3rd 1994
SELECT COUNT(*) AS orders_on_oct3
FROM ORDERS
WHERE ODATE = '1994-10-03';


-- 23. Count the number of different non-NULL city values in customers table
SELECT COUNT(DISTINCT CITY) AS distinct_cities
FROM CUST
WHERE CITY IS NOT NULL;


-- 24. Select each customer’s smallest order
SELECT CNUM, MIN(AMT) AS smallest_order
FROM ORDERS
GROUP BY CNUM;


-- 25. First customer in alphabetical order whose name begins with G
SELECT *
FROM CUST
WHERE CNAME LIKE 'G%'
ORDER BY CNAME
LIMIT 1;


-- 26. Output like: "For dd/mm/yy there are ___ orders"
SELECT CONCAT(
       'For ',
       DATE_FORMAT(ODATE, '%d/%m/%y'),
       ' there are ',
       COUNT(*),
       ' orders'
) AS message
FROM ORDERS
GROUP BY ODATE
ORDER BY ODATE;


-- 27. Assume each salesperson has a 12% commission.
-- Produce order no., salesperson no., and commission for that order
SELECT ONUM, SNUM, AMT * 0.12 AS commission
FROM ORDERS;


-- 28. Highest rating in each city with formatted output
SELECT CONCAT(
       'For the city ',
       CITY,
       ', the highest rating is: ',
       MAX(RATING)
) AS result
FROM CUST
GROUP BY CITY;


-- 29. Display totals of orders for each day in descending order
SELECT ODATE, SUM(AMT) AS total_amount
FROM ORDERS
GROUP BY ODATE
ORDER BY total_amount DESC;