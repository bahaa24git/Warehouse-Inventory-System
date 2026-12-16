CONNECT user1/User1_123@localhost:1521/FREEPDB1;

SELECT
    s.SupplierID,
    s.Supplier_Name AS SupplierName,
    count(sh.ShipmentID) AS TotalShipments,
    sum(sh.Quantity) AS TotalQuantity,
    sum(sh.TotalCost) AS TotalCost
FROM Suppliers s
LEFT JOIN Shipments sh ON s.SupplierID = sh.SupplierID
GROUP BY s.SupplierID, s.Supplier_Name
ORDER BY TotalCost DESC;
