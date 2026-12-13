USE TradingDB;
GO

SELECT c.full_name,
       COUNT(o.order_id)                                             AS total_orders,
       SUM(CASE WHEN o.order_status='COMPLETED' THEN 1 ELSE 0 END) AS completed,
       SUM(CASE WHEN o.order_status='REJECTED' THEN 1 ELSE 0 END) AS rejected,
       SUM(CASE WHEN o.order_status='CANCELLED' THEN 1 ELSE 0 END) AS cancelled,
       SUM(CASE WHEN o.order_status='COMPLETED'
                 THEN o.quantity * ISNULL(o.price, s.last_price) END) AS traded_value
FROM Customers c
JOIN TradingAccounts a ON c.customer_id = a.customer_id
JOIN Orders o           ON a.account_id = o.account_id
JOIN Stocks s           ON o.stock_id    = s.stock_id
GROUP BY c.full_name
ORDER BY total_orders DESC;
