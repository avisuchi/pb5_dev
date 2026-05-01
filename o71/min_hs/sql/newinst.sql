create user min identified by min
/
create user min_log identified by min_log
/
create user min_xfer identified by min_xfer
/
grant dba to min
/
grant create any table to min
/
grant alter any table to min
/
grant update any table to min
/
grant grant any privilege to min
/
grant unlimited tablespace to min
/
grant unlimited tablespace to min_log
/
grant unlimited tablespace to min_xfer
/
alter user min default tablespace user_data
/
alter user min temporary tablespace temporary_data
/
alter user min_log default tablespace user_data
/
alter user min_log temporary tablespace temporary_data
/
alter user min_xfer default tablespace user_data
/
alter user min_xfer temporary tablespace temporary_data
/
grant create sequence to min
/
create user sm identified by sm
/
create user mau identified by mau
/
create role min_dev
/
create role min_user
/
grant connect to min_user
/
grant min_user to min_dev
/
grant min_user to mau
/
grant min_dev to sm, min
/
-- mingfn01
-- df_site_1
-- execute df_site_ins( '<user>', '<status>', <site_ix>, '<site_code>', '<site_title>' )
-- minsys.sql
-- mingfn02
-- insert into min_const values( 1, 'minsys', 'this_site', '8', null, null )
-- commit
-- execute create_seq( 'seq_site' ) 
-- menu.sql
