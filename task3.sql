 STEP 1: Check data
SELECT * FROM chocolate_sales
LIMIT 10;

-- STEP 2: Basic SELECT
SELECT sales_person, product, amount
FROM chocolate_sales;

-- STEP 3: WHERE (filtering)
SELECT *FROM chocolate_sales
WHERE country = 'India';

SELECT *FROM chocolate_sales
WHERE amount > 5000;

-- STEP 4: ORDER BY (sorting)
SELECT product, amount FROM chocolate_sales
ORDER BY amount DESC;

-- STEP 5: Aggregate functions
SELECT SUM(amount) AS total_sales
FROM chocolate_sales;

SELECT AVG(amount) AS average_sales
FROM chocolate_sales;

SELECT COUNT(*) AS total_orders
FROM chocolate_sales;

-- STEP 6: GROUP BY
SELECT country, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY country;

SELECT product, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY product;

-- STEP 7: HAVING
SELECT product, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY product
HAVING SUM(amount) > 100000;

-- STEP 8: BETWEEN
SELECT *
FROM chocolate_sales
WHERE sales_date BETWEEN '2022-01-01' AND '2022-12-31';

-- STEP 9: LIKE
SELECT *
FROM chocolate_sales
WHERE product LIKE '%Dark%';