USE TradingDB;
GO

SELECT TOP 3 s.symbol, COUNT(*) AS orders, SUM(o.quantity) AS total_qty
FROM Orders o JOIN Stocks s ON o.stock_id = s.stock_id
GROUP BY s.symbol
ORDER BY orders DESC;
