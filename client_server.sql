
create user c##aditya1 identified by 12345;
create user c##latika identified by latika123;


ALTER USER c##aditya1 QUOTA 50M ON users;

grant RESOURCE, CONNECT to c##aditya1;


grant create session to c##latika;

GRANT INSERT ANY TABLE TO c##aditya1;

insert into latika values(5);
commit;

select * from latika;



SELECT COUNT(*) FROM v$session WHERE username = 'C##ADITYA1';

-- to see details of connection
SELECT username, sid, serial#, status, machine, osuser, program, logon_time
FROM   v$session
WHERE  username = 'C##ADITYA1';

-- to check sessions per user
SELECT username, COUNT(*) AS sessions
FROM   v$session
WHERE  username IS NOT NULL
GROUP  BY username
ORDER  BY sessions DESC;

-- to kill a session
ALTER SYSTEM KILL SESSION '123,4567' IMMEDIATE;   -- 'sid,serial#'

GRANT DBA to c##aditya1;

CREATE ROLE c##lally_infosys;
GRANT CREATE SESSION TO c##lally_infosys;
GRANT SELECT ANY TABLE TO c##lally_infosys;

GRANT c##lally_infosys to c##latika;

select * from latika;

