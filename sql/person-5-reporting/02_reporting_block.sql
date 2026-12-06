-- Run as User 1 after loading the sample shipments and marking the legacy item discontinued.
SET SERVEROUTPUT ON

DECLARE
    v_item_state VARCHAR2(17);
BEGIN
    FOR shipment IN (
        SELECT i.Name AS ItemName,
               i.Category,
               s.Name AS SupplierName,
               sh.ShipDate,
               sh.Quantity,
               sh.TotalCost,
               i.IsDiscontinued,
               i.StockQuantity
        FROM Shipments sh
        JOIN Items i ON i.ItemID = sh.ItemID
        JOIN Suppliers s ON s.SupplierID = sh.SupplierID
        ORDER BY sh.ShipDate, sh.ShipmentID
    ) LOOP
        IF shipment.IsDiscontinued = 1 THEN
            v_item_state := 'DISCONTINUED ITEM';
        ELSIF shipment.StockQuantity < 20 THEN
            v_item_state := 'LOW STOCK';
        ELSE
            v_item_state := 'IN STOCK';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            shipment.ItemName || ' | ' || v_item_state || ' | ' ||
            shipment.Category || ' | ' || shipment.SupplierName
        );
        DBMS_OUTPUT.PUT_LINE(
            'Ship date: ' || TO_CHAR(shipment.ShipDate, 'YYYY-MM-DD HH24:MI:SS') ||
            ' | Quantity: ' || shipment.Quantity ||
            ' | Total cost: ' || TO_CHAR(shipment.TotalCost, 'FM99999990.00')
        );
    END LOOP;
END;
/
