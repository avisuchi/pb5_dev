
grant connect to mindba identified by mindba;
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
//create table mindba.mindba_pwd
//(
//	user_type		varchar(10),
//	pwd				varchar(128),
//	primary key (user_type)
//)
//;

grant select on mindba.mindba_pwd to public;	
grant connect to minpublic identified by minpublic;

//drop table min.min_rights
//;
//create table min.min_rights
//(
//	min_uid			varchar(50),
//	min_udt			datetime,
//	rights_ix		numeric(18,0),			
//	user_ix			numeric(18,0),
//	menu_ix			numeric(18,0),
//	rights			varchar(50),
//	primary key (rights_ix)
//)
//;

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