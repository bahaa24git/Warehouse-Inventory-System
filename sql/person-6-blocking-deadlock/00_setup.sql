-- Grant login permission as the manager, then grant table permissions as owner.
CONNECT MANAGER_USER/Manager123@localhost:1521/FREEPDB1;
GRANT CREATE SESSION TO USER2;

CONNECT USER1/User1_123@localhost:1521/FREEPDB1;

GRANT UPDATE ON Items TO USER2;
GRANT UPDATE ON Shipments TO USER2;
