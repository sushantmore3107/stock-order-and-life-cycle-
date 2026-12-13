USE TradingDB;
GO

SELECT rejection_reason, COUNT(*) AS cnt
FROM Orders
WHERE order_status = 'REJECTED'
GROUP BY rejection_reason
ORDER BY cnt DESC;
