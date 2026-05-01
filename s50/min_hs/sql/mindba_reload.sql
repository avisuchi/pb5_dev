// To be run after database reloaded
// Connect as DBA 
// TO be tested

grant select on mindba.mindba_pwd to public;	
grant connect to minpublic identified by minpublic;

delete from min.min_rights where rights_ix = 0;
insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
	values (
	0,
	(select user_id from sys.sysuserperms where lower(user_name) = 'min'),
	(select max(menu_ix) from min.menu where lower(parm) = 'w_df_rights_1' or lower(window) = 'w_df_rights_1' ),
	'RIMD');
commit ;