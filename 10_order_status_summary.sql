USE TradingDB;
GO

SELECT order_status, COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status;
