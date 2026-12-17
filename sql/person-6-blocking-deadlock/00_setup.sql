-- Grant login permission as the manager, then grant table permissions as owner.
CONNECT MANAGER_USER/Manager123@localhost:1521/FREEPDB1;
GRANT CREATE SESSION TO USER2;

CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

-- SELECT is also required: since Oracle 12.2 (SQL92_SECURITY=TRUE) an UPDATE
-- that reads columns in SET/WHERE (e.g. Quantity=Quantity+1 WHERE ShipmentID=1)
-- fails with ORA-01031 without it.
GRANT SELECT, UPDATE ON Items TO USER2;
GRANT SELECT, UPDATE ON Shipments TO USER2;
