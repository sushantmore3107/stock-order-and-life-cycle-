USE TradingDB;
GO

CREATE INDEX ix_orders_date   ON Orders(order_datetime);
