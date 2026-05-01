// //  Hire Purchase System For Fleet  // //


//Financer Information

drop table	min.df_financer	;

create table 	min.df_financer		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	financer_ix			numeric(18,0)	not null								,
	financer_cd			varchar(20)												,
	financer_title		varchar(100)											,
	financer_addr		varchar(500)											,
	notes					varchar(500)											,
	primary key (financer_ix)		
);

grant all on min.df_financer to min_user		;	


//Agreement Details

drop table	min.tr_agrmnt	;

create table 	min.tr_agrmnt
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	agrmnt_ix			numeric(18,0)	not null								,
 	agrmnt_no			varchar(20)												,
 	agrmnt_dt			date														,
 	co_ix					numeric(18,0)											,
 	vehicle_ix			numeric(18,0)											,
 	financer_ix			numeric(18,0)											,
 	ac_ix					numeric(18,0)											,
	expired_yn			varchar(1)												,
	expired_dt			date														,
	no_of_instl			numeric(5,0)											,			
	asset_amt			numeric(12,2)											,
	initial_hire		numeric(12,2)											,
	finance_amt			numeric(12,2)											,
	hire_perc			numeric(12,2)											,
	hire_period			numeric(12,2)											,
	hire_chrg			numeric(12,2)											,
	first_insur_chrg	numeric(12,2)											,
	rest_insur_chrg	numeric(12,2)											,	
	stax_amt				numeric(12,2)											,
	tot_outst			numeric(12,2)											,
	notes					varchar(500)											,
	primary key (agrmnt_ix)														,		
	foreign key agh_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key agh_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)	,
	foreign key agh_veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix)	,
	foreign key agh_fin_ix_fk (financer_ix)	references min.df_financer (financer_ix)		
);

grant all on min.tr_agrmnt to min_user		;	


drop table	min.tr_agrmnt_detl	;

create table	min.tr_agrmnt_detl	
(	
	agrmnt_detl_ix		numeric(18,0)	not null								,
	agrmnt_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	instl_no				varchar(20)												,
	instl_due_dt		date														,
	instl_amt			numeric(12,2)											,
	bank_ac_ix			numeric(18,0)											,
	chq_no				varchar(20)												,
	chq_dt				date														,
	chq_amt				numeric(12,2)											,
	notes					varchar(500)											,
	primary key	(agrmnt_detl_ix)												,
	foreign key agd_master_ix_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,	
	foreign key agd_bkac_ix_fk (bank_ac_ix)	references min.df_ac (ac_ix)		
);   

grant all on min.tr_agrmnt_detl to min_user		;	


//Payment Details

drop table	min.tr_pymnt	;

create table 	min.tr_pymnt
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	pymnt_ix				numeric(18,0)	not null								,
 	docno					varchar(20)												,
 	docdt					date														,
 	co_ix					numeric(18,0)											,
 	financer_ix			numeric(18,0)											,
	bank_ac_ix			numeric(18,0)											,
	amt					numeric(12,2)											,
	narration			varchar(2000)											,
 	fa_ix					numeric(18,0)											,
	notes					varchar(500)											,
   fa_post_yn			varchar(1)												,
	primary key (pymnt_ix)														,		
	foreign key pyh_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key pyh_fin_ix_fk (financer_ix)	references min.df_financer (financer_ix)	,		
	foreign key pyh_bkac_ix_fk (bank_ac_ix)	references min.df_ac (ac_ix)	,
);

grant all on min.tr_pymnt to min_user		;	


drop table	min.tr_pymnt_detl	;

create table	min.tr_pymnt_detl	
(	
	pymnt_detl_ix		numeric(18,0)	not null								,
	pymnt_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
 	vehicle_ix			numeric(18,0)											,
	agrmnt_detl_ix		numeric(18,0)											,
	instl_no				varchar(20)												,
	amt					numeric(12,2)											,
	chq_no				varchar(20)												,
	chq_dt				date														,
	receipt_no			varchar(20)												,
	receipt_dt			date														,
 	ac_ix					numeric(18,0)											,
	notes					varchar(500)											,
	primary key	(pymnt_detl_ix)												,
	foreign key pyd_master_ix_fk (pymnt_ix)	references min.tr_pymnt (pymnt_ix)	,	
	foreign key pyd_veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix)	,
	foreign key pyd_agd_ix_fk (agrmnt_detl_ix)	references min.tr_agrmnt_detl (agrmnt_detl_ix)	,	
	foreign key pyd_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)											
);   

grant all on min.tr_pymnt_detl to min_user		;	


//Temporary table

drop table	min.tmp_month_pos	;

create table 	min.tmp_month_pos		
(	
	session_id				numeric(18,0)	not null				,
	co_ix 					numeric(18,0)	not null				,
	financer_ix				numeric(18,0)							,
	agrmnt_ix				numeric(18,0)							,
	agrmnt_detl_ix			numeric(18,0)							,
	instl_due_dt			date										,
	agrmnt_no				varchar(20)								,
	instl_no					varchar(20)								,
	instl_amt				numeric(12,2)							,
	rcpt_dt					date										,
	chq_amt					numeric(12,2)							,
	no_of_days				numeric(6,0)							,
	bal_amt					numeric(12,2)							,
	tot_days					numeric(6,0)							,
	od_intt_1				numeric(12,2)							,
	od_intt_amt_1			numeric(12,2)							,
	od_intt_2				numeric(12,2)							,
	od_intt_amt_2			numeric(12,2)								
);

grant all on min.tmp_month_pos to min_user		;	

