--creadb3.sql

-- alter database datafile '...\usr1orcl.ora' autoextend on maxsize unlimited;
-- make sure of the above 


create role min_user;
grant create session to min_user;
grant dba to min_user; /* required for d/t problem */

create user min identified by min
	default tablespace user_data
	temporary tablespace temporary_data
	profile default;
grant connect to min;
grant dba to min;
grant min_user to min;
grant unlimited tablespace to min;
alter user min default role all;

