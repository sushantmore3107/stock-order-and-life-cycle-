USE TradingDB;
GO

-- Indexes (speed up status and date lookups)
CREATE INDEX ix_orders_status ON Orders(order_status);
