--creadb1.sql


create database 
	oracle
	logfile group 1 ('e:\min_data\gnbloga1.ora', 'f:\min_data\gnblogb1.ora') size 4M,
		group 2 ('e:\min_data\gnbloga2.ora', 'f:\min_data\gnblogb2.ora') size 4M
	maxlogfiles 8
	maxlogmembers 2
	maxdatafiles 32
	maxinstances 2
	archivelog
	character set us7ascii;

create tablespace user_data	
	datafile 'e:\min_data\gnbdat1.ora' size 40M autoextend on next 40M maxsize unlimited;

create tablespace user_index	
	datafile 'f:\min_data\gnbidx1.ora' size 40M autoextend on next 40M maxsize unlimited;

create tablespace rollback_data	
	datafile 'f:\min_data\gnbrbs1.ora' size 10M autoextend on next 10M maxsize unlimited;

-- new find
alter tablespace rollback_data default storage ( initial 1M next 1M pctincrease 0);

create tablespace temporary_data temporary
	datafile 'f:\min_data\gnbtmp1.ora' size 10m autoextend on next 10M maxsize unlimited;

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



// o/s: copy c:\orant\database\dbs1orcl.ora f:\min_data\gnbsys1.ora

