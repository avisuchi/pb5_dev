

//IRR Posting	

drop table	min.ti_irr_post			;

create table min.ti_irr_post				
(	
	min_uid				varchar(50)		not null default current user	,
	min_mid        	varchar(50)												,
	min_stat       	varchar(50)												,
	irr_post_ix			numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,	
	agrmnt_ix			numeric(18,0)											,	
	prd_fr_dt			date														,	
	prd_to_dt			date														,	
	post_dt				date														,	
	pb_ix					numeric(18,0)											,	
	dr_ac_ix				numeric(18,0)											,	
	cr_ac_ix				numeric(18,0)											,	
	amt					numeric(12,2)											,
	fa_ix					numeric(18,0)											,	
	notes					varchar(500)											,	
	primary key	(irr_post_ix)															
);

grant all on min.ti_irr_post to min_user	;		

