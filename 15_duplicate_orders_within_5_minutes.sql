USE TradingDB;
GO

SELECT *
FROM (
    SELECT o.*,
           DATEDIFF(MINUTE,
                LAG(order_datetime) OVER (
                    PARTITION BY account_id, stock_id, order_type, quantity, price
                    ORDER BY order_datetime),
                order_datetime) AS mins_since_prev
    FROM Orders o
) x
WHERE mins_since_prev <= 5;
