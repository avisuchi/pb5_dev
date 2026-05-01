drop table	min.tr_insclm ;
drop table	min.tr_insu_detl	;
drop table	min.tr_insu	;

//Insurance Policy 


create table	min.tr_insu					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	insu_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	agrmnt_ix			numeric(18,0)	not null								,
	asset_amt			numeric(12,2)											,
	notes					varchar(1000)											,
	primary key (insu_ix)														,
	foreign key ins_co_ix (co_ix)				references min.df_co (co_ix)	,		
	foreign key ins_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)			
)
;
grant all on min.tr_insu to min_user		
;	


create table	min.tr_insu_detl					
(	
	insu_detl_ix		numeric(18,0)	not null								,
	insu_ix				numeric(18,0)	not null								,
	agrmnt_detl_ix		numeric(18,0)											,
	slno					numeric(5,0)											,
	insu_slno			numeric(5,0)											,
	insu_no				varchar(50)												,
	ins_to_do			varchar(1)												,
	premium_amt			numeric(12,2)											,
	insco_cust_ix		numeric(18,0)											,
	agent_cust_ix		numeric(18,0)											,
	exp_dt				date														,  
	notes					varchar(500)											,
	primary key (insu_detl_ix)													,		
	foreign key ins_master_fk (insu_ix)	references min.tr_insu (insu_ix)			,
	foreign key ins_insco_ix (insco_cust_ix)	references min.df_cust (cust_ix)	,		
	foreign key ins_agent_ix (agent_cust_ix)	references min.df_cust (cust_ix) 		
)
;
grant all on min.tr_insu_detl to min_user		
;	
create index ins_argmnt_detl_i on min.tr_insu_detl (agrmnt_detl_ix)			
;


create table min.tr_insclm 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50),           
	min_stat 			varchar(50),           
	insclm_ix 			numeric(18,0)	not null	,           
	co_ix 				numeric(18,0)	not null	,           
	insclm_no 			varchar(50),           
	insclm_dt 			date,           
	agrmnt_ix			numeric(18,0)	not null	,
	insu_detl_ix		numeric(18,0)		, 
	agrmnt_detl_ix		numeric(18,0)		, // fresh posting from here
	inex_ix				numeric(18,0)		,
	cust_ix 				numeric(18,0)		,           
	insco_cust_ix 		numeric(18,0)		,           
	agent_cust_ix 		numeric(18,0)		,           
	intmtn_dt 			date,           
	acdnt_dt 			date,           
	survey_dt 			date,           
	paper_dt 			date,           
	claim_amt			numeric(12,2)		,
	notes     			varchar(500),
	primary key (insclm_ix)							,		
	foreign key inc_co_ix (co_ix)					references min.df_co (co_ix)	,		
	foreign key inc_agrmnt_ix (agrmnt_ix)		references min.tr_agrmnt (agrmnt_ix) ,			
	foreign key inc_cust_ix (cust_ix)			references min.df_cust (cust_ix)	,		
	foreign key inc_insco_ix (insco_cust_ix)	references min.df_cust (cust_ix)	,		
	foreign key inc_agent_ix (agent_cust_ix)	references min.df_cust (cust_ix) ,		
	foreign key inc_inex_ix (inex_ix)			references min.df_inex (inex_ix) 		
	
)
;
grant all on min.tr_insclm to min_user		
;	
create index inc_argmnt_detl_i on min.tr_insclm (agrmnt_detl_ix)			
;
create unique index tr_insclm_u1 on min.tr_insclm( insclm_no, co_ix )
;
