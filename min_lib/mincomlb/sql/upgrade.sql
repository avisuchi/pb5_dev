drop table min.ti_upgrade_log
;
create table min.ti_upgrade_log
	(	upgrade_id			varchar( 50 ),  		
		upgrade_dt_s		varchar( 50 ),  
		sql_filename		varchar( 50 ),
		sql_slno				varchar( 4 ),
		sql_text				varchar( 2000 ),
		sql_code				varchar( 10 ),  
		err_msg				varchar( 2000 ));

grant all on min.ti_upgrade_log to min_user;

