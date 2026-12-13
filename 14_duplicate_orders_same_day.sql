USE TradingDB;
GO

SELECT account_id, stock_id, order_type, quantity, price,
       CAST(order_datetime AS DATE) AS order_date, COUNT(*) AS times
FROM Orders
GROUP BY account_id, stock_id, order_type, quantity, price,
         CAST(order_datetime AS DATE)
HAVING COUNT(*) > 1;
