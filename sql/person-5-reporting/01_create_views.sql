-- Run as User 1 after the warehouse tables are created.
CREATE OR REPLACE VIEW V_Shipments_DETAILS AS
SELECT sh.ShipmentID,
       sh.ItemID,
       i.Name AS ItemName,
       i.Category,
       sh.SupplierID,
       s.Name AS SupplierName,
       sh.ShipDate,
       sh.Quantity,
       sh.TotalCost
FROM Shipments sh
JOIN Items i ON i.ItemID = sh.ItemID
JOIN Suppliers s ON s.SupplierID = sh.SupplierID;

CREATE OR REPLACE VIEW V_Shipments_SUMMARY AS
SELECT i.Category,
       COUNT(*) AS ShipmentCount,
       SUM(sh.Quantity) AS TotalQuantity,
       SUM(sh.TotalCost) AS TotalCost
FROM Shipments sh
JOIN Items i ON i.ItemID = sh.ItemID
GROUP BY i.Category;

SELECT * FROM V_Shipments_DETAILS ORDER BY ShipmentID;
SELECT * FROM V_Shipments_SUMMARY ORDER BY Category;
