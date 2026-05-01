
//Steps:  to make a database conform to security norms
// Important : First make menu entries for 
//	1.	w_df_rights_1	User Rights Info 		
//	2.	w_user_mnt	User Creation/Maintenance				

grant dba to min_user; // this is required to enable/disable triggers (during data receive), not sure if any other rights will suffice (instead)
create user mindba identified by mindba;
grant connect to mindba;
grant dba to mindba;
grant min_user to mindba;

drop table min.min_rights
;
create table min.min_rights
(
	min_uid			number(18,0) default uid,
	min_udt			date default sysdate,
	rights_ix		number(18,0),			
	user_ix			number(18,0),
	menu_ix			number(18,0),
	rights			varchar2(50),
	primary key (rights_ix)
)
;

grant all on min.min_rights to min_user
;

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
select	1,
			max(user$.user#),	
			max(menu_ix), 
			'RIMD'
	from min.menu,
		  sys.user$
 where lower(parm) = 'w_df_rights_1' or lower(window) = 'w_df_rights_1'
	and lower(user$.name) = 'min';

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
select	2,
			max(user$.user#),	
			max(menu_ix), 
			'RIMD'
	from min.menu,
		  sys.user$
 where lower(parm) = 'w_menu_up_1' or lower(window) = 'w_menu_up_1'
	and lower(user$.name) = 'min';

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
select	3,
			max(user$.user#),	
			max(menu_ix), 
			'RIMD'
	from min.menu,
		  sys.user$
 where lower(parm) = 'w_user_mnt' or lower(window) = 'w_user_mnt'
	and lower(user$.name) = 'min';

commit ;

