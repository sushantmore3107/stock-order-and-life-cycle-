USE TradingDB;
GO

SELECT o.order_id, c.full_name, s.symbol, o.order_type,
       o.quantity, o.rejection_reason, o.order_datetime
FROM Orders o
JOIN TradingAccounts a ON o.account_id = a.account_id
JOIN Customers c       ON a.customer_id = c.customer_id
JOIN Stocks s          ON o.stock_id    = s.stock_id
WHERE o.order_status = 'REJECTED'
ORDER BY o.order_datetime DESC;
