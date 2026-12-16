CONNECT user1/User1_123@localhost:1521/FREEPDB1;

CREATE OR REPLACE PROCEDURE REGISTER_SHIPMENT (
    p_ItemID     IN NUMBER,
    p_SupplierID IN NUMBER,
    p_Quantity   IN NUMBER
)IS
    v_UnitCost   NUMBER;
    v_discontinued NUMBER;
    v_supplier_count NUMBER;
BEGIN
    IF p_Quantity is null or p_Quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Quantity must be a positive number or bigger than 0.');
    END IF;

    BEGIN
        SELECT UnitCost, IsDiscontinued
        into v_UnitCost, v_discontinued
        FROM Items
        WHERE ItemID = p_ItemID;
    exception
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'ItemID does not exist.');
    END;
    
    select count(*)
    into v_supplier_count
    from Suppliers
    where SupplierID = p_SupplierID;

    IF v_supplier_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'SupplierID does not exist.');
    END IF;

    if v_discontinued = 1 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Item is discontinued.');
    END IF;

    INSERT into Shipments (ShipmentID, ItemID, SupplierID, ShipDate, Quantity, TotalCost)
    VALUES (Shipments_SEQ.NEXTVAL, p_ItemID, p_SupplierID, SYSDATE, p_Quantity, v_UnitCost * p_Quantity);

    update Items
    set StockQuantity = StockQuantity + p_Quantity
    where ItemID = p_ItemID;
    DBMS_OUTPUT.PUT_LINE('Shipment registered successfully.');
END REGISTER_SHIPMENT;
/
