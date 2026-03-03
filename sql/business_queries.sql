-- Total Revenue, Profit, Profit Margin
SELECT 
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales), 4) AS overall_profit_margin
FROM cleaned_superstore;

-- Sales by Region
SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM cleaned_superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Top 10 Most Profitable Products
SELECT 
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM cleaned_superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- Products Losing Money
SELECT 
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM cleaned_superstore
GROUP BY product_name
HAVING total_profit < 0
ORDER BY total_profit ASC;

-- Sales Trend by Year
SELECT 
    order_year,
    ROUND(SUM(sales), 2) AS yearly_sales,
    ROUND(SUM(profit), 2) AS yearly_profit
FROM cleaned_superstore
GROUP BY order_year
ORDER BY order_year;