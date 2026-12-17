connect USER1/User1_123@localhost:1521/FREEPDB1;

UPDATE Shipments
SET Quantity = Quantity + 1
WHERE ShipmentID = 1;


CONNECT USER2/User2_123@localhost:1521/FREEPDB1;

UPDATE Shipments
SET Quantity = Quantity + 2
WHERE ShipmentID = 1;

CONNECT MANAGER_USER/Manager123@localhost:1521/FREEPDB1;

SELECT
    USERNAME,
    SID,
    SERIAL#,
    EVENT,
    BLOCKING_SESSION
FROM SYS.V_$SESSION
WHERE USERNAME IN ('USER1', 'USER2')
ORDER BY USERNAME;

connect USER1/User1_123@localhost:1521/FREEPDB1;

COMMIT;

connect USER2/User2_123@localhost:1521/FREEPDB1;

rollback;