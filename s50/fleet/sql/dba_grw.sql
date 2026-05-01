
//Steps: to make a database conform to security norms
//1	make entries in the menu for w_df_rights_1, w_menu_up_1, w_user_mnt 
//2	log into database adminitration utility as dba
//3	open this sql file
//4	specify passwords for all dba's in the .... provided (for dba, dbo, sys, mindba) 
//5	replace <pfx> with a suitable hidden prefix in this text
//6	execute this sql (likely to give upto 4 errors), 
//			save in a separate name for information (suggested: dba_<dbname>.sql)
//7	RUN WINDOW w_min_pwd (minhs_1.pbl) to store passwords for mindba, userprfx, 
//			(and other dba's if you wish)
//8 	grant all rights to all min & minsys tables to min_user, 
//			you may use window w_grant_objects (standalone) to help prepare the sql for this

//grant connect to dba identified by ....
//grant connect to dbo identified by ....
//grant connect to sys identified by ....
grant connect to mindba identified by mindba ;
grant resource to mindba;
grant dba to mindba;

grant connect to min_user ;
grant group to min_user ; 
revoke dba from min_user ;

grant connect to min identified by min;
grant resource to min ;
revoke dba from min;

grant connect to minsys identified by minsys;
grant resource to minsys ;
revoke dba from minsys;

grant membership in group min_user to mindba;
grant membership in group min_user to min;
grant membership in group min_user to minsys;

grant all on minsys.min_seq to min_user;
grant all on minsys.min_login_ctrl to min_user;
grant all on minsys.min_const to min_user;

//not needed to drop table mindba.mindba_pwd
//
create table mindba.mindba_pwd
(
	user_type		varchar(10),
	pwd				varchar(128),
	primary key (user_type)
)
;

grant select on mindba.mindba_pwd to public;	
grant connect to minpublic identified by minpublic;

drop table min.min_rights
;
create table min.min_rights
(
	min_uid			varchar(50),
	min_udt			datetime,
	rights_ix		numeric(18,0),			
	user_ix			numeric(18,0),
	menu_ix			numeric(18,0),
	rights			varchar(50),
	primary key (rights_ix)
)
;


insert into		min.menu		values
( 
	17, 
  	3,
  	'~User Rights',
  	null,
  	'w_df_rights_1',
  	null,
  	null
) ;

insert into		min.menu		values
( 
	18, 
  	3,
  	'~User Creation',
  	null,
  	'w_user_mnt',
  	null,
  	null
) ;

insert into		min.menu		values
( 
	19, 
  	3,
  	'~Grant Objects',
  	null,
  	'w_grant_objects',
  	null,
  	null
) ;

commit 	;	


insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
	values (
	1,
	(select user_id from sys.sysuserperms where lower(user_name) = 'min'),
	(select max(menu_ix) from min.menu where lower(parm) = 'w_df_rights_1' or lower(window) = 'w_df_rights_1' ),
	'RIMD');

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
	values (
	2,
	(select user_id from sys.sysuserperms where lower(user_name) = 'min'),
	(select max(menu_ix) from min.menu where lower(parm) = 'w_menu_up_1' or lower(window) = 'w_menu_up_1' ),
	'RIMD');

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
	values (
	3,
	(select user_id from sys.sysuserperms where lower(user_name) = 'min'),
	(select max(menu_ix) from min.menu where lower(parm) = 'w_user_mnt' or lower(window) = 'w_user_mnt' ),
	'RIMD');

commit ;