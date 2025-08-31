use project;

SELECT * FROM retail;

/*Q.1  Identifies products with prices higher than the average price within their category.*/

SELECT ProductID ,ProductName, price , Category
FROM retail as r
WHERE Price >(SELECT AVG(Price) 
FROM retail
WHERE Category = r.Category);


/*Q.2 Finding Categories with Highest Average Rating Across Products*/
SELECT AVG (Rating) AS avg_ratings , Category
FROM retail
GRoup BY Category
ORDER BY avg_ratings;

/*Q.3 Find the most reviewed product in each warehouse*/

SELECT Warehouse, ProductName, Reviews
FROM (
  SELECT
    Warehouse,
    ProductName,
   Reviews,
    ROW_NUMBER() OVER (PARTITION BY Warehouse ORDER BY Reviews DESC) as rn
  FROM
    retail
) t
WHERE rn = 1;




/*Q.4find products that have higher-than-average prices within their category, along with their discount and supplier. */

SELECT ProductID ,ProductName, price , Category,Discount,Supplier
FROM retail as r
WHERE Price >(SELECT AVG(Price) 
FROM retail
WHERE Category = r.Category);

/*Q.5 Query to find the top 2 products with the highest average rating in each category*/
SELECT ProductName,AVG(Rating),Category
FROM retail
group by Category , ProductName
ORDER BY AVG(Rating)
LIMIT 2;

/*Q.6 Analysis Across All Return Policy Categories(Count, Avgstock, total stock, weighted_avg_rating, etc)*/
SELECT ReturnPolicy , Count(*), avg(StockQuantity), sum(StockQuantity)
FROM retail
GROUP BY ReturnPolicy;

