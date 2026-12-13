USE TradingDB;
GO

-- Accounts with more rejected orders than the average
SELECT account_id, COUNT(*) AS rejects
FROM Orders WHERE order_status='REJECTED'
GROUP BY account_id
HAVING COUNT(*) > (SELECT AVG(r) FROM (
        SELECT COUNT(*) * 1.0 AS r FROM Orders
        WHERE order_status='REJECTED' GROUP BY account_id) t);
