--creadb2.sql

startup nomount;
alter database mount;
alter database rename file 'c:\orawin95\database\dbs1orcl.ora' to 'c:\min_data\kaelsys1.ora';
alter database open;

alter database 
	datafile 'c:\min_data\kaelsys1.ora' autoextend on next 10M maxsize unlimited;

alter rollback segment rb_sys_2 online;

// o/s: del c:\orawin95\database\dbs1orcl.ora 
// then execute c:\orawin95\rdbms73\admin\catalog.sql
// then execute c:\orawin95\rdbms73\admin\catproc.sql







