USE TradingDB;
GO

SELECT CAST(order_datetime AS DATE) AS trade_date,
       COUNT(*) AS total,
       SUM(CASE WHEN order_status='REJECTED' THEN 1 ELSE 0 END) AS rejected,
       CAST(100.0 * SUM(CASE WHEN order_status='REJECTED' THEN 1 ELSE 0 END)
            / COUNT(*) AS DECIMAL(5,2)) AS failure_pct
FROM Orders
GROUP BY CAST(order_datetime AS DATE)
ORDER BY trade_date;
