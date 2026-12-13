USE TradingDB;
GO

INSERT INTO Orders (account_id,stock_id,order_type,order_category,quantity,
                    price,order_status,rejection_reason,order_datetime) VALUES
(1,1,'BUY','LIMIT',10,3890,'COMPLETED',NULL,'2026-12-01 09:20'),
(1,1,'BUY','LIMIT',10,3890,'COMPLETED',NULL,'2026-12-01 09:21'), -- duplicate
(1,2,'SELL','MARKET',50,NULL,'REJECTED','Insufficient holdings','2026-12-01 10:05'),
(2,3,'BUY','LIMIT',5,2850,'PENDING',NULL,'2026-12-01 11:00'),
(2,2,'BUY','MARKET',20,NULL,'COMPLETED',NULL,'2026-12-02 09:30'),
(3,1,'BUY','MARKET',5,NULL,'REJECTED','Account blocked','2026-12-02 10:15'),
(2,3,'SELL','LIMIT',5,2950,'CANCELLED',NULL,'2026-12-02 14:00'),
(1,3,'BUY','LIMIT',8,2800,'REJECTED','Insufficient funds','2026-12-03 09:45');
