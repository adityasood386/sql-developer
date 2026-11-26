show user;

-- create a user using USERS tablespace
create user c##aditya identified by 12345 --user created in root must use c## as prefix
default tablespace users
temporary tablespace temp
quota unlimited on users;

grant create session, create table, create sequence, create view to c##aditya;

REVOKE create view from c##aditya; 

GRANT CREATE TABLESPACE TO c##aditya;


SELECT sys_context('USERENV', 'CON_NAME') FROM dual;

SHOW PDBS;

SHOW CON_NAME;

ALTER PLUGGABLE DATABASE lallydb OPEN;

--ALTER PLUGGABLE DATABASE your_pdb_name SAVE STATE;

-- predefined accounts by oracle
SELECT username, account_status, oracle_maintained
FROM dba_users
ORDER BY oracle_maintained DESC, username;


