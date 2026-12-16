CONNECT user1/User1_123@localhost:1521/FREEPDB1;

SET LINESIZE 150
COLUMN ActionTime FORMAT A32

SELECT * FROM Shipments_LOG ORDER BY LogID;

INSERT INTO Shipments (ShipmentID, ItemID, SupplierID, ShipDate, Quantity, TotalCost)
SELECT shipments_seq.NEXTVAL, ItemID, (SELECT MIN(SupplierID) FROM Suppliers), SYSDATE, 10, 10 * UnitCost
FROM Items
WHERE Item_Name = 'Barcode Scanner';

UPDATE Shipments
SET Quantity = 12,
    TotalCost = 12 * (SELECT UnitCost FROM Items WHERE ItemID = Shipments.ItemID)
WHERE ShipmentID = (SELECT MAX(ShipmentID) FROM Shipments);

COMMIT;

SELECT * FROM Shipments_LOG ORDER BY LogID;
