CREATE DATABASE sales;
USE sales;

SELECT * FROM sales.`online sales data`;

SELECT 
    EXTRACT(YEAR FROM `date`) AS year,
    EXTRACT(MONTH FROM `date`) AS month,
    SUM(`units sold` * `unit price`) AS total_revenue,
    SUM(`units sold`) AS total_units_sold,
    COUNT(DISTINCT `transaction id`) AS total_transactions
FROM `sales`.`online sales data`
GROUP BY year, month
ORDER BY year, month
LIMIT 0, 1000;






