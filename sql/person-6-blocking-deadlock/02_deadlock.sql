CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

UPDATE Shipments
SET Quantity = Quantity + 1
WHERE ShipmentID = 1;


CONNECT USER2/User2_123@localhost:1521/FREEPDB1;

UPDATE Items
SET StockQuantity = StockQuantity + 1
WHERE ItemID = 1;

CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

UPDATE Items
SET StockQuantity = StockQuantity + 2
WHERE ItemID = 1;

CONNECT USER2/User2_123@localhost:1521/FREEPDB1;

UPDATE Shipments
SET Quantity = Quantity + 2
WHERE ShipmentID = 1;

CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

ROLLBACK;

CONNECT USER2/User2_123@localhost:1521/FREEPDB1;

ROLLBACK;

