CONNECT user1/User1_123;

SELECT
    s.SupplierID,
    s.SupplierName,
    count(sh.ShipmentID) AS TotalShipments,
    sum(sh.Quantity) AS TotalQuantity,
    sum(sh.TotalCost) AS TotalCost
FROM Suppliers s
LEFT JOIN Shipments sh ON s.SupplierID = sh.SupplierID
GROUP BY s.SupplierID, s.SupplierName
ORDER BY TotalCost DESC;