--creadb1.sql

create database 
	oracle
	logfile group 1 ('c:\min_data\kaellog1.ora') size 4M,
		group 2 ('c:\min_data\kaellog2.ora') size 4M
	maxlogfiles 8
	maxlogmembers 2
	maxdatafiles 32
	maxinstances 2
	archivelog
	character set us7ascii;

create tablespace user_data	
	datafile 'c:\min_data\kaeldat1.ora' size 40M autoextend on next 40M maxsize unlimited;

create tablespace user_index	
	datafile 'c:\min_data\kaelidx1.ora' size 40M autoextend on next 40M maxsize unlimited;

create tablespace rollback_data	
	datafile 'c:\min_data\kaelrbs1.ora' size 10M autoextend on next 10M maxsize unlimited;

create tablespace temporary_data 
	datafile 'c:\min_data\kaeltmp1.ora' size 10m autoextend on next 10M maxsize unlimited;

create public rollback segment 
	rb_1
	tablespace rollback_data
	storage (initial 1M next 1M minextents 2 maxextents 20);

create public rollback segment 
	rb_2
	tablespace rollback_data
	storage (initial 1M next 1M minextents 2 maxextents 20);

create public rollback segment 
	rb_3
	tablespace rollback_data
	storage (initial 1M next 1M minextents 2 maxextents 20);

create public rollback segment 
	rb_4
	tablespace rollback_data
	storage (initial 1M next 1M minextents 2 maxextents 20);

create public rollback segment 
	rb_sys_2
	tablespace system
	storage (initial 1M next 1M minextents 2 maxextents 20);

alter rollback segment rb_sys_2 online;

shutdown



// o/s: copy c:\orant\database\dbs1orcl.ora c:\min_data\kaelsys1.ora

