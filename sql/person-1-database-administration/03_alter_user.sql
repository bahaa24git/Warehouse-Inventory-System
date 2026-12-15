
CREATE TABLE Items (
    ItemID NUMBER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Category VARCHAR2(50),
    UnitCost NUMBER(10,2) NOT NULL,
    StockQuantity NUMBER(10) DEFAULT 0,
    IsDiscontinued NUMBER(1) DEFAULT 0 CHECK (IsDiscontinued IN (0,1))
);

CREATE TABLE Suppliers (
    SupplierID NUMBER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Phone VARCHAR2(20)
);

CREATE TABLE Shipments (
    ShipmentID NUMBER PRIMARY KEY,
    ItemID NUMBER NOT NULL REFERENCES Items(ItemID),
    SupplierID NUMBER NOT NULL REFERENCES Suppliers(SupplierID),
    ShipDate DATE DEFAULT SYSDATE NOT NULL,
    Quantity NUMBER(10) NOT NULL CHECK (Quantity > 0),
    TotalCost NUMBER(12,2) NOT NULL
);

INSERT INTO Suppliers VALUES (1, 'Global Supplies', '01012345678');
INSERT INTO Suppliers VALUES (2, 'Delta Wholesale', '01087654321');
INSERT INTO Suppliers VALUES (3, 'Nile Traders', '01122334455');

INSERT INTO Items VALUES (1, 'Laptop', 'Electronics', 500, 20, 0);
INSERT INTO Items VALUES (2, 'Mouse', 'Electronics', 15, 100, 0);
INSERT INTO Items VALUES (3, 'Desk Chair', 'Furniture', 80, 15, 0);
INSERT INTO Items VALUES (4, 'Old Printer', 'Electronics', 120, 5, 1);
INSERT INTO Items VALUES (5, 'Monitor', 'Electronics', 200, 30, 0);
COMMIT;

GRANT SELECT, INSERT, UPDATE ON Shipments TO user2 WITH GRANT OPTION;
GRANT SELECT, UPDATE ON Items TO user2 WITH GRANT OPTION;
GRANT SELECT ON Suppliers TO user2;

SELECT grantee, table_name, privilege, grantable FROM user_tab_privs_made;


INSERT INTO USER1.Shipments VALUES (101, 1, 1, SYSDATE, 2, 1000);
INSERT INTO USER1.Shipments VALUES (102, 2, 1, SYSDATE, 10, 150);
INSERT INTO USER1.Shipments VALUES (103, 3, 2, SYSDATE, 5, 400);
INSERT INTO USER1.Shipments VALUES (104, 5, 3, SYSDATE, 3, 600);
INSERT INTO USER1.Shipments VALUES (105, 1, 2, SYSDATE, 1, 500);
COMMIT;


ALTER USER user2 IDENTIFIED BY User2_New_123;



SELECT USER AS current_username,
    SYS_CONTEXT('USERENV', 'SID') AS sid,
    serial#
FROM v$session
WHERE sid = SYS_CONTEXT('USERENV', 'SID');