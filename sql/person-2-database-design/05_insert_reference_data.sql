CONNECT user1/User1_123@localhost:1521/FREEPDB1;

-- Treat '&' in 'Alexandria Office & Supply' as text, not a substitution variable.
SET DEFINE OFF

INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Barcode Scanner', 'Electronics', 85.50, 40, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'USB-C Cable (1m)', 'Electronics', 4.25, 15, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Cardboard Box (Large)', 'Packaging', 1.20, 500, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Bubble Wrap Roll', 'Packaging', 12.75, 12, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Pallet Jack', 'Tools', 320.00, 6, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Safety Helmet', 'Safety', 9.90, 120, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Hi-Vis Vest', 'Safety', 6.40, 80, 0);
INSERT INTO Items VALUES (items_seq.NEXTVAL, 'Label Printer (Legacy)', 'Electronics', 150.00, 3, 0);

INSERT INTO Suppliers VALUES (suppliers_seq.NEXTVAL, 'Nile Electronics Trading', '+20-100-555-0101');
INSERT INTO Suppliers VALUES (suppliers_seq.NEXTVAL, 'Delta Packaging Co.', '+20-100-555-0102');
INSERT INTO Suppliers VALUES (suppliers_seq.NEXTVAL, 'Cairo Industrial Tools', '+20-100-555-0103');
INSERT INTO Suppliers VALUES (suppliers_seq.NEXTVAL, 'SafeWorks Egypt', '+20-100-555-0104');
INSERT INTO Suppliers VALUES (suppliers_seq.NEXTVAL, 'Alexandria Office & Supply', '+20-100-555-0105');

COMMIT;

SELECT * FROM Items;
SELECT * FROM Suppliers;
