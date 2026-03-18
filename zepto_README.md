# 🛒 Zepto E-Commerce Inventory & Sales Analysis — SQL Project

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-blue?style=flat&logo=postgresql)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Level](https://img.shields.io/badge/Level-Beginner--Intermediate-yellow)

## 📌 Project Overview

This project performs an end-to-end SQL analysis on a Zepto e-commerce product dataset. It covers data exploration, data cleaning, and business analysis to generate actionable insights on product pricing, inventory, discounts, and category performance.

The dataset contains product-level data including SKU details, MRP, discounted prices, discount percentages, available quantity, weight, and stock availability across multiple product categories.

---

## 🗂️ Dataset Description

| Column | Data Type | Description |
|---|---|---|
| `sku_id` | SERIAL (PK) | Unique identifier for each SKU |
| `category` | VARCHAR | Product category |
| `name` | VARCHAR | Product name |
| `mrp` | NUMERIC | Maximum Retail Price (₹) |
| `discountPercent` | NUMERIC | Discount percentage offered |
| `availableQuantity` | INTEGER | Units currently in stock |
| `discountedSellingPrice` | NUMERIC | Final selling price after discount (₹) |
| `weightInGms` | INTEGER | Product weight in grams |
| `outOfStock` | BOOLEAN | Whether the product is out of stock |
| `quantity` | INTEGER | Pack quantity |

---

## 🛠️ Tools Used

- **PostgreSQL** — database creation, querying, and analysis
- **PgAdmin** — SQL query execution and database management
- **SQL** — DDL, DML, aggregations, CASE statements, filtering

---

## 📁 Repository Structure

```
zepto-sql-analysis/
│
├── zepto_analysis.sql       # Complete SQL script (table creation, cleaning, analysis)
└── README.md                # Project documentation
```

---

## 🔍 Project Workflow

### 1. Table Setup
Created a `zepto` table with appropriate data types and constraints including a primary key on `sku_id`.

### 2. Data Exploration
Before cleaning, explored the raw data to understand its structure:
- Total row count
- Sample records
- Null value check across all columns
- Distinct product categories
- In-stock vs out-of-stock product count
- Products with duplicate names (multiple SKUs)

### 3. Data Cleaning
Identified and resolved two key data quality issues:

| Issue | Action Taken |
|---|---|
| Products with MRP = 0 | Deleted — invalid pricing entries |
| Prices stored in paise instead of rupees | Converted by dividing `mrp` and `discountedSellingPrice` by 100 |

> ✅ After cleaning, the dataset was reliable and consistent for downstream analysis.

---

## 📊 Business Analysis — 8 Queries

### Q1. Top 10 Best-Value Products by Discount
Identified the 10 products offering the highest discount percentage — useful for promotion and pricing strategy.

```sql
SELECT DISTINCT name, mrp, discountPercent 
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;
```

---

### Q2. High MRP Products That Are Out of Stock
Found premium products (MRP > ₹300) currently unavailable — highlights potential lost revenue from stockouts.

```sql
SELECT DISTINCT name, mrp, outofstock
FROM zepto
WHERE outofstock = true AND mrp > 300
ORDER BY mrp DESC;
```

---

### Q3. Estimated Revenue by Category
Calculated total estimated revenue per category using `discountedSellingPrice × availableQuantity`.

```sql
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;
```

---

### Q4. Premium Products with Low Discounts
Identified products with MRP > ₹500 and discount < 10% — candidates for promotional offers.

```sql
SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;
```

---

### Q5. Top 5 Categories by Average Discount
Ranked categories by average discount percentage to identify which segments offer the best deals.

```sql
SELECT category,
ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;
```

---

### Q6. Price Per Gram — Best Value Products
Calculated cost efficiency (price per gram) for products weighing 100g or more, sorted by best value.

```sql
SELECT DISTINCT name, weightingms, discountedsellingprice,
ROUND(discountedsellingprice / weightingms, 2) AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;
```

---

### Q7. Product Weight Segmentation
Categorised all products into Low (< 1kg), Medium (1–5kg), and Bulk (> 5kg) weight groups using CASE logic.

```sql
SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000 THEN 'Low'
     WHEN weightingms < 5000 THEN 'Medium'
     ELSE 'Bulk'
END AS weight_category
FROM zepto;
```

---

### Q8. Total Inventory Weight Per Category
Calculated total physical inventory weight per category — useful for logistics and warehouse planning.

```sql
SELECT category,
SUM(weightingms * availablequantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;
```

---

## 💡 Key Findings

- Several high-MRP products (> ₹300) are out of stock, representing missed revenue opportunities
- Price-per-gram analysis reveals significant value variation across similar product categories
- Some categories consistently offer higher discounts, indicating aggressive promotional pricing
- Products stored with prices in paise required correction — a real-world data quality issue
- Bulk weight products form a distinct segment useful for targeted inventory and logistics planning

---

## ▶️ How to Run

1. Open **PgAdmin** and connect to your PostgreSQL server
2. Create a new database (e.g. `zepto_db`)
3. Open the `zepto_analysis.sql` file in the Query Tool
4. Run the full script from top to bottom:
   - Table creation → Data exploration → Cleaning → Analysis
5. Each section is clearly commented — you can run individual queries independently

---

## 👩‍💻 About

**Aditi Avilasha**  
MCA Graduate | Data Analyst  
📧 aditiavilasha@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/aditi-avilasha) | [GitHub](https://github.com/aditi2714)

---

*This project is part of my data analyst portfolio demonstrating SQL skills in real-world e-commerce data analysis.*
