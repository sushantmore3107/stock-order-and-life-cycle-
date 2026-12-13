USE TradingDB;
GO

-- Customers who never placed an order
SELECT full_name FROM Customers
WHERE customer_id NOT IN (
    SELECT a.customer_id FROM TradingAccounts a
    JOIN Orders o ON a.account_id = o.account_id);
