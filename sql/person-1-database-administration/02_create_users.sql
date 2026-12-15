CREATE ROLE warehouse_role;


CREATE USER manager IDENTIFIED BY Manager_123;


GRANT CREATE SESSION, CREATE USER, ALTER USER, DROP USER,
    CREATE ROLE, DROP ANY ROLE, GRANT ANY PRIVILEGE,
    SELECT ANY DICTIONARY
TO manager WITH ADMIN OPTION;


GRANT warehouse_role TO manager WITH ADMIN OPTION;


GRANT SELECT ON v_$session TO manager WITH GRANT OPTION;


SELECT grantee, privilege, admin_option
FROM dba_sys_privs
WHERE grantee = 'MANAGER'
ORDER BY privilege;

SELECT grantee, granted_role, admin_option
FROM dba_role_privs
WHERE grantee = 'MANAGER';