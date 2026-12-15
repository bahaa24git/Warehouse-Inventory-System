CONNECT user1/User1_123;

UPDATE Items SET IsDiscontinued = 1 WHERE Name = 'Label Printer (Legacy)';

COMMIT;

SELECT ItemID, Name, StockQuantity, IsDiscontinued FROM Items WHERE IsDiscontinued = 1;
