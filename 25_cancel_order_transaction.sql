USE TradingDB;
GO

-- TCL (transaction)
BEGIN TRANSACTION;
UPDATE Orders SET order_status = 'CANCELLED' WHERE order_id = 1004;
-- check the result, then:
COMMIT;      -- or ROLLBACK;
