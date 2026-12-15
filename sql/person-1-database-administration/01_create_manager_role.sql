CREATE USER user1 IDENTIFIED BY User1_123;
CREATE USER user2 IDENTIFIED BY User2_123;

GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE,
    CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER
TO user1 WITH ADMIN OPTION;

GRANT CREATE SESSION TO user2;
GRANT warehouse_role TO user1, user2;


SELECT grantee, privilege, admin_option
FROM dba_sys_privs
WHERE grantee IN ('USER1', 'USER2');

SELECT grantee, granted_role, admin_option
FROM dba_role_privs
WHERE grantee IN ('USER1', 'USER2');