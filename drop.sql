-- Permanently removes the Warehouse Inventory project database objects.
-- Run against the FREEPDB1 service as SYS. This drops all objects owned by
-- USER1, USER2, and MANAGER_USER, then removes MANAGER_ROLE.
CONNECT SYS/WarehouseInventory123@localhost:1521/FREEPDB1 AS SYSDBA;

BEGIN
    EXECUTE IMMEDIATE 'DROP USER USER1 CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1918 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP USER USER2 CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1918 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP USER MANAGER_USER CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1918 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP ROLE MANAGER_ROLE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1919 THEN
            RAISE;
        END IF;
END;
/
