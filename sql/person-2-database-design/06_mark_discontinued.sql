CONNECT user1/User1_123@localhost:1521/FREEPDB1;

UPDATE Items SET IsDiscontinued = 1 WHERE Item_Name = 'Label Printer (Legacy)';

COMMIT;

SELECT ItemID, Item_Name, StockQuantity, IsDiscontinued FROM Items WHERE IsDiscontinued = 1;
