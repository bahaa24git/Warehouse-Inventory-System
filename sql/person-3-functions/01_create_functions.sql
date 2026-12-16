CONNECT user1/User1_123@localhost:1521/FREEPDB1;


CREATE OR REPLACE FUNCTION AVERAGE_SHIPPING_COST(
    p_category IN Items.Category%TYPE
) RETURN NUMBER
IS
    v_average_cost NUMBER;
BEGIN
    SELECT AVG(s.TotalCost)
    INTO v_average_cost
    FROM Shipments s
    JOIN Items i ON i.ItemID = s.ItemID
    WHERE i.Category = p_category;

    RETURN v_average_cost;
END;
/


CREATE OR REPLACE FUNCTION TOTAL_SHIPMENT_COST_BY_SUPPLIER(
    p_supplier_id IN Suppliers.SupplierID%TYPE
) RETURN NUMBER
IS
    v_total_cost NUMBER;
BEGIN
    SELECT SUM(TotalCost)
    INTO v_total_cost
    FROM Shipments
    WHERE SupplierID = p_supplier_id;

    RETURN v_total_cost;
END;
/


CREATE OR REPLACE FUNCTION MOST_SHIPPED_ITEM
    RETURN VARCHAR2
IS
    v_item_name Items.Item_Name%TYPE;
BEGIN
    SELECT Item_Name
    INTO v_item_name
    FROM (
        SELECT i.Item_Name
        FROM Items i
        JOIN Shipments s ON s.ItemID = i.ItemID
        GROUP BY i.ItemID, i.Item_Name
        ORDER BY SUM(s.Quantity) DESC, i.Item_Name
    )
    WHERE ROWNUM = 1;

    RETURN v_item_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/
