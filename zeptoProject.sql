drop table if exists zepto;

create table zepto (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp numeric(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);


-- Data Exploration--

--Count of rows---
SELECT COUNT(*) FROM zepto;

-- Sample Data--
SELECT * from zepto
limit 10;

--Null Values--
Select * from zepto 
where category is null
or
name is null
or 
mrp is null
or
discountpercent is null
or 
availablequantity is null
or
discountedsellingprice is null
or 
weightIngms is null
or 
outofstock is null
or
quantity is null;

--Different product categories--
SELECT distinct category from zepto
ORDER BY category;

-- Product inStock and product outOfSock--
select outofstock, count(sku_id) from zepto
GROUP BY outofstock;

--Product names present multiple times--
SELECT name, count(sku_id) as "number of skus"
from zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

--Data cleaning--

---Products with price = 0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto
WHERE mrp = 0;

-- Convert paise to rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp,
discountedSellingPrice
FROM zepto;

--data analysis
-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name,mrp, discountPercent 
from zepto 
ORDER BY discountPercent DESC
LIMIT 10;
--Q2.What are the Products with High MRP but Out of Stock

SELECT DISTINCT name,mrp, outofstock
from zepto
WHERE outofstock = true and mrp > 300
ORDER BY mrp DESC;

--Q3.Calculate Estimated Revenue for each category

SELECT category,
SUM(discountedsellingprice * availablequantity) as total_revenue
from zepto
group by category
order by total_revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
WHERE mrp > 500 and discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

SELECT category,
ROUND(AVG(discountPercent), 2) as avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;
-- Q6. Find the price per gram for products above 100g and sort by best value.

SELECT DISTINCT name, weightingms, discountedsellingprice,
ROUND(discountedsellingprice / weightingms,2) as price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;
--Q7.Group the products into categories like Low, Medium, Bulk.

SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000 THEN 'Low'
     WHEN weightingms < 5000 THEN 'Medium'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto;

--Q8.What is the Total Inventory Weight Per Category
SELECT category,
SUM(weightingms * availablequantity) as total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;
