//***********************************************************************************************************
//
//Steps: to make a database conform to security norms
//
//1	make entries in the menu for w_df_rights_1, w_menu_up_1, w_user_mnt ,w_grant_objects
//2	log into database adminitration utility as dba
//2a. 	for replication truncate min_rights
//3	open this sql file mindba.sql
//4	//NOT REQUIRED//  specify passwords for all dba's in the .... provided (for dba, dbo, sys, mindba) 
//		(later we will revoke dba rights from all other users)
//5	replace <pfx> with a suitable hidden prefix in this text
//6	execute this sql (likely to give upto 4 errors), 
//			save in a separate name for information (suggested: dba_<dbname>.sql)
//7	RUN WINDOW from PB w_min_pwd (minhs_1.pbl) to store passwords for mindba, userprfx, 
//			(run window direct, not thru application)
//8 	grant all rights to all min & minsys tables to min_user, 
//			use window w_grant_objects from the menu
//9	Run the application connecting as min, (give password EXCLUDING the prefix)
//10	change password for all users shown by User Maintenance module,
//		this is compulsory, as otherwise
//		a) those users will not be able to log in to our application
//		b) they will be able to log in thru sybase utilities 
// 11. Add in the application manager : pfc_logon
//		string ls_pwd
//		ls_pwd = uf_user_pwd(as_userid, as_password)
//		if ls_pwd = '' then 
//			messagebox('Failed to connect:', 'Password not found') 
//			return -1
//		end if
//
//		SQLCA.of_setuser( as_userid, ls_pwd )
//
//	INSTEAD of the usual call to of_setuser

//****************************************************************************


////NOT REQUIRED//grant connect to dba identified by ....;
////NOT REQUIRED//grant connect to dbo identified by ....;
////NOT REQUIRED//grant connect to sys identified by ....;
grant connect to mindba identified by ....;
grant resource to mindba;
grant dba to mindba;

grant connect to min_user ;
grant group to min_user ;
revoke dba from min_user ;

grant connect to min identified by <pfx>min;
grant resource to min ;
revoke dba from min;

grant connect to minsys identified by <pfx>minsys;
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

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
	values (
	4,
	(select user_id from sys.sysuserperms where lower(user_name) = 'min'),
	(select max(menu_ix) from min.menu where lower(parm) = 'w_grant_objects' or lower(window) = 'w_grant_objects' ),
	'RIMD');

commit ;


// check on dba's & revoke dba rights from all such users who wish to
//	work in the application
select * from sys.sysuserperms where dbaauth = 'Y';
// revoke dba from <xx>;


// to disable user rights checking

1. drop table mindba.mindba_pwd;
2. grant connect to minpublic identified by minpublic;

