-- Tests REGISTER_SHIPMENT (Person 4) and the three functions (Person 3).
-- Run after Person 2's scripts (tables, data, discontinued item) and after
-- 01_create_functions.sql and 01_register_shipment.sql have been created.
-- Run it BEFORE Person 5's views/report so they have shipment data to show.
-- Note: each run registers the valid shipments again (adds new rows).
CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

SET SERVEROUTPUT ON
SET LINESIZE 150
-- Treat '&' in 'Alexandria Office & Supply' as text, not a substitution variable.
SET DEFINE OFF

PROMPT ===== Stock before registering shipments =====
SELECT ItemID, Item_Name, StockQuantity, IsDiscontinued FROM Items ORDER BY ItemID;

DECLARE
    FUNCTION item_id(p_name Items.Item_Name%TYPE) RETURN NUMBER IS
        v_id Items.ItemID%TYPE;
    BEGIN
        SELECT ItemID INTO v_id FROM Items WHERE Item_Name = p_name;
        RETURN v_id;
    END;

    FUNCTION supplier_id(p_name Suppliers.Supplier_Name%TYPE) RETURN NUMBER IS
        v_id Suppliers.SupplierID%TYPE;
    BEGIN
        SELECT SupplierID INTO v_id FROM Suppliers WHERE Supplier_Name = p_name;
        RETURN v_id;
    END;

    PROCEDURE try_register(p_label VARCHAR2, p_item NUMBER, p_supplier NUMBER, p_qty NUMBER) IS
    BEGIN
        REGISTER_SHIPMENT(p_item, p_supplier, p_qty);
        DBMS_OUTPUT.PUT_LINE('  OK    ' || p_label);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('  ERROR ' || p_label || ' -> ' || SQLERRM);
    END;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Valid shipments (expected: OK) ---');
    try_register('Barcode Scanner x5',         item_id('Barcode Scanner'),       supplier_id('Nile Electronics Trading'),   5);
    try_register('USB-C Cable x100',           item_id('USB-C Cable (1m)'),      supplier_id('Nile Electronics Trading'),   100);
    try_register('USB-C Cable x25',            item_id('USB-C Cable (1m)'),      supplier_id('Alexandria Office & Supply'), 25);
    try_register('Cardboard Box x300',         item_id('Cardboard Box (Large)'), supplier_id('Delta Packaging Co.'),        300);
    try_register('Bubble Wrap Roll x20',       item_id('Bubble Wrap Roll'),      supplier_id('Delta Packaging Co.'),        20);
    try_register('Pallet Jack x2',             item_id('Pallet Jack'),           supplier_id('Cairo Industrial Tools'),     2);
    try_register('Safety Helmet x50',          item_id('Safety Helmet'),         supplier_id('SafeWorks Egypt'),            50);
    try_register('Hi-Vis Vest x40',            item_id('Hi-Vis Vest'),           supplier_id('SafeWorks Egypt'),            40);

    DBMS_OUTPUT.PUT_LINE('--- Invalid shipments (expected: ERROR) ---');
    try_register('Zero quantity (-20001)',     item_id('Barcode Scanner'),       supplier_id('Nile Electronics Trading'),   0);
    try_register('NULL quantity (-20001)',     item_id('Barcode Scanner'),       supplier_id('Nile Electronics Trading'),   NULL);
    try_register('Unknown item (-20002)',      -1,                               supplier_id('Nile Electronics Trading'),   10);
    try_register('Unknown supplier (-20003)',  item_id('Barcode Scanner'),       -1,                                        10);
    try_register('Discontinued item (-20004)', item_id('Label Printer (Legacy)'), supplier_id('Nile Electronics Trading'),  10);
END;
/

COMMIT;

PROMPT ===== Stock after registering shipments (valid items increased) =====
SELECT ItemID, Item_Name, StockQuantity, IsDiscontinued FROM Items ORDER BY ItemID;

PROMPT ===== Shipments =====
SELECT * FROM Shipments ORDER BY ShipmentID;

PROMPT ===== Trigger log (one INSERT row per new shipment) =====
SELECT * FROM Shipments_LOG ORDER BY LogID;

PROMPT ===== Function: AVERAGE_SHIPPING_COST per category =====
SELECT Category, ROUND(AVERAGE_SHIPPING_COST(Category), 2) AS AvgShippingCost
FROM (SELECT DISTINCT Category FROM Items)
ORDER BY Category;

PROMPT ===== Function: TOTAL_SHIPMENT_COST_BY_SUPPLIER =====
SELECT SupplierID, Supplier_Name, TOTAL_SHIPMENT_COST_BY_SUPPLIER(SupplierID) AS TotalShipmentCost
FROM Suppliers
ORDER BY SupplierID;

PROMPT ===== Function: MOST_SHIPPED_ITEM =====
SELECT MOST_SHIPPED_ITEM AS MostShippedItem FROM DUAL;
