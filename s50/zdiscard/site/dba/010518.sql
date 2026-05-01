

alter table	min.tr_fa_detl	
add	
(	
	fa_date				date					,			
	ref_no				varchar(30)			,
	co_ix					numeric(18,0)		,
	pb_ix					numeric(18,0)		,
	acyear_ix			numeric(18,0)		,
	equip_ix				numeric(18,0)		,
	act_ix				numeric(18,0)		
);



//Temporary Table For Trial Balance

drop table min.tmp_trial	;	

create table min.tmp_trial
(	
	session_id			numeric(18,0)	,
	co_ix					numeric(18,0)	,
	ac_ix					numeric(18,0)	,
	net_amt				numeric(12,2)
);

grant all on min.tmp_trial to min_user	;

