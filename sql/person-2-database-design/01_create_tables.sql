CONNECT user1/User1_123@localhost:1521/FREEPDB1;

CREATE TABLE Items (
    ItemID         NUMBER(10) PRIMARY KEY,
    Item_Name           VARCHAR2(100) NOT NULL,
    Category       VARCHAR2(50) NOT NULL,
    UnitCost       NUMBER(10,2) NOT NULL CHECK (UnitCost > 0),
    StockQuantity  NUMBER(10) DEFAULT 0 NOT NULL CHECK (StockQuantity >= 0),
    IsDiscontinued NUMBER(1) DEFAULT 0 NOT NULL CHECK (IsDiscontinued IN (0,1))
);

CREATE TABLE Suppliers (
    SupplierID NUMBER(10) PRIMARY KEY,
    Supplier_Name       VARCHAR2(100) NOT NULL,
    Phone      VARCHAR2(20) NOT NULL UNIQUE
);

CREATE TABLE Shipments (
    ShipmentID NUMBER(10) PRIMARY KEY,
    ItemID     NUMBER(10) NOT NULL REFERENCES Items(ItemID),
    SupplierID NUMBER(10) NOT NULL REFERENCES Suppliers(SupplierID),
    ShipDate   DATE DEFAULT SYSDATE NOT NULL,
    Quantity   NUMBER(10) NOT NULL CHECK (Quantity > 0),
    TotalCost  NUMBER(10,2) NOT NULL CHECK (TotalCost >= 0)
);
