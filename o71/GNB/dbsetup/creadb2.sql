--creadb2.sql

startup nomount;
alter database mount;
alter database rename file 'c:\orant\database\dbs1orcl.ora' to 'c:\min_data\gnbsys1.ora';
alter database open;

alter database 
	datafile 'c:\min_data\gnbsys1.ora' autoextend on next 10M maxsize unlimited;

alter rollback segment rb_sys_2 online;

// o/s: del c:\orant\database\dbs1orcl.ora 
// then execute c:\orant\rdbms73\admin\catalog.sql
// then execute c:\orant\rdbms73\admin\catproc.sql







