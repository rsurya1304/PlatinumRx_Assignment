-- =========================================
-- CLINIC QUERIES (PART B)
-- =========================================

-- Q1: Revenue by channel
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;

-- Q2: Top 10 customers
SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: Profit calculation
SELECT 
    MONTH(datetime) AS month,
    SUM(amount) AS revenue
FROM clinic_sales
GROUP BY MONTH(datetime);